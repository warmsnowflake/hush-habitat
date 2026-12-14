import Foundation
import AVFoundation

// MARK: - Microphone Permission State

enum MicrophoneAuthorizationState: Equatable {
    case unknown
    case authorized
    case denied
    case simulatorOrUnavailable
}

// MARK: - Privacy-First Real-Time Microphone Loudness Monitor

/// Measures instant ambient loudness in dBFS on-device using `AVAudioEngine`.
/// Audio buffers are never written to disk, retained in memory, or transmitted over the network.
final class AudioMicrophoneService {
    private var audioEngine: AVAudioEngine?
    private(set) var isRunning: Bool = false
    private(set) var authorizationState: MicrophoneAuthorizationState = .unknown

    /// Callback invoked on a background audio queue with the latest RMS level in dBFS ([-80 ... 0]).
    var onDecibelsMeasured: ((Double) -> Void)?

    // MARK: - Permissions

    func requestPermission() async -> MicrophoneAuthorizationState {
        #if os(iOS)
        if #available(iOS 17.0, *) {
            switch AVAudioApplication.shared.recordPermission {
            case .granted:
                authorizationState = .authorized
                return .authorized
            case .denied:
                authorizationState = .denied
                return .denied
            case .undetermined:
                let granted = await AVAudioApplication.requestRecordPermission()
                authorizationState = granted ? .authorized : .denied
                return authorizationState
            @unknown default:
                authorizationState = .denied
                return .denied
            }
        } else {
            let granted = await withCheckedContinuation { continuation in
                AVAudioSession.sharedInstance().requestRecordPermission { ok in
                    continuation.resume(returning: ok)
                }
            }
            authorizationState = granted ? .authorized : .denied
            return authorizationState
        }
        #elseif os(macOS)
        switch AVCaptureDevice.authorizationStatus(for: .audio) {
        case .authorized:
            authorizationState = .authorized
            return .authorized
        case .denied, .restricted:
            authorizationState = .denied
            return .denied
        case .notDetermined:
            let granted = await AVCaptureDevice.requestAccess(for: .audio)
            authorizationState = granted ? .authorized : .denied
            return authorizationState
        @unknown default:
            authorizationState = .denied
            return .denied
        }
        #else
        authorizationState = .simulatorOrUnavailable
        return .simulatorOrUnavailable
        #endif
    }

    // MARK: - Start / Stop On-Device Metering

    func startMetering() throws {
        guard !isRunning else { return }

        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        try session.setCategory(.playAndRecord, mode: .measurement, options: [.mixWithOthers, .defaultToSpeaker])
        try session.setActive(true, options: .notifyOthersOnDeactivation)
        #endif

        let engine = AVAudioEngine()
        let inputNode = engine.inputNode
        let format = inputNode.outputFormat(forBus: 0)

        guard format.channelCount > 0 && format.sampleRate > 0 else {
            authorizationState = .simulatorOrUnavailable
            throw NSError(
                domain: "HushHabitat.AudioMicrophoneService",
                code: -1,
                userInfo: [NSLocalizedDescriptionKey: "No hardware audio input available. Demo simulation slider enabled."]
            )
        }

        inputNode.installTap(onBus: 0, bufferSize: 1024, format: format) { [weak self] buffer, _ in
            guard let self else { return }
            let db = Self.computeDecibelsFS(from: buffer)
            self.onDecibelsMeasured?(db)
        }

        engine.prepare()
        try engine.start()

        self.audioEngine = engine
        self.isRunning = true
    }

    func stopMetering() {
        guard let engine = audioEngine else {
            isRunning = false
            return
        }
        engine.inputNode.removeTap(onBus: 0)
        engine.stop()
        audioEngine = nil
        isRunning = false

        #if os(iOS)
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
        #endif
    }

    // MARK: - Zero-Allocation Scalar RMS -> dBFS

    private static func computeDecibelsFS(from buffer: AVAudioPCMBuffer) -> Double {
        let frameLength = Int(buffer.frameLength)
        guard frameLength > 0, let channelData = buffer.floatChannelData else {
            return -75.0
        }

        let samples = channelData[0]
        var sumSquares: Float = 0.0
        for i in 0..<frameLength {
            let s = samples[i]
            sumSquares += s * s
        }

        let meanSquare = sumSquares / Float(frameLength)
        let rms = sqrt(max(meanSquare, 1e-10))
        let db = 20.0 * log10(Double(rms))
        return min(0.0, max(-80.0, db))
    }
}
