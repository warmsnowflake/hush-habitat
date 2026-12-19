import SwiftUI
import Observation

// MARK: - 10-Second Guided Calibration Step

enum CalibrationWizardStep: Equatable {
    case idle
    case measuringSilence(secondsRemaining: Double)
    case measuringTalking(secondsRemaining: Double)
    case completed(silenceDB: Double, talkingDB: Double)
}

// MARK: - Main Habitat Session Coordinator

@MainActor
@Observable
final class HabitatViewModel {
    // Persistent User Preferences & Collection
    var settings: SafariSettings {
        didSet { persistSettings() }
    }
    var spottedSpeciesIDs: Set<String> {
        didSet { persistSpottedSpecies() }
    }

    // Session Runtime State
    private(set) var isListening: Bool = false
    var useSimulatedMic: Bool = false
    var simulatedNormalizedLevel: Double = 0.16
    private(set) var latestRawDecibelsFS: Double = -56.0
    private(set) var micAuthState: MicrophoneAuthorizationState = .unknown
    var statusBannerMessage: String? = nil

    // Per-Biome Active Herds (switching biomes preserves visitors in each habitat during a session)
    private var creaturesByBiome: [BiomeType: [ActiveCreature]] = [:]
    private(set) var filterMachine = NoiseFilterStateMachine(firstSpawnDelaySeconds: 14.0)

    // Recently arrived highlight toast (subtle, calm fade)
    private(set) var latestArrivalSpecies: CreatureSpecies? = nil
    private var latestArrivalClearTime: Double = 0.0

    // 10-Second Calibration Wizard State
    private(set) var calibrationStep: CalibrationWizardStep = .idle
    private var calibrationSilenceSamples: [Double] = []
    private var calibrationTalkingSamples: [Double] = []

    // UI Sheet Flags
    var isShowingControlsSheet: Bool = false
    var isShowingCalibrationSheet: Bool = false
    var isShowingCollectionSheet: Bool = false

    // Services & Timer
    private let micService = AudioMicrophoneService()
    private var tickTimer: Timer?
    private var lastTickDate: Date?

    // UserDefaults Keys
    private static let settingsKey = "HushHabitat.SafariSettings.v1"
    private static let spottedKey = "HushHabitat.SpottedSpecies.v1"

    // MARK: - Initialization

    init() {
        if let data = UserDefaults.standard.data(forKey: Self.settingsKey),
           let decoded = try? JSONDecoder().decode(SafariSettings.self, from: data) {
            self.settings = decoded
        } else {
            self.settings = SafariSettings()
        }

        if let savedIDs = UserDefaults.standard.stringArray(forKey: Self.spottedKey) {
            self.spottedSpeciesIDs = Set(savedIDs)
        } else {
            self.spottedSpeciesIDs = []
        }

        micService.onDecibelsMeasured = { [weak self] db in
            Task { @MainActor [weak self] in
                self?.latestRawDecibelsFS = db
            }
        }
    }

    // MARK: - Computed Scene Helpers

    var currentBiome: BiomeType {
        get { settings.selectedBiome }
        set {
            guard settings.selectedBiome != newValue else { return }
            settings.selectedBiome = newValue
            let restingCount = activeCreatures.filter { !$0.isFleeing }.count
            filterMachine.resetForBiomeSwitch(
                existingCreatureCount: restingCount,
                firstSpawnDelaySeconds: Double.random(in: 11.0...17.0)
            )
            latestArrivalSpecies = nil
        }
    }

    var activeCreatures: [ActiveCreature] {
        creaturesByBiome[settings.selectedBiome] ?? []
    }

    var restingCreatureCount: Int {
        activeCreatures.filter { !$0.isFleeing }.count
    }

    var smoothedLoudness: Double {
        filterMachine.smoothedLevel
    }

    var weatherHazeIntensity: Double {
        filterMachine.weatherHazeIntensity
    }

    var isTooLoud: Bool {
        filterMachine.isTooLoud
    }

    var nextVisitorProgress: Double {
        filterMachine.nextVisitorProgress(spawnIntervalSeconds: settings.spawnPace.intervalSeconds)
    }

    var engineTime: Double {
        filterMachine.elapsedSeconds
    }

    // MARK: - Session Lifecycle

    func toggleSession() {
        if isListening {
            stopSession()
        } else {
            Task { await startSession() }
        }
    }

    func startSession() async {
        guard !isListening else { return }

        if !useSimulatedMic {
            let auth = await micService.requestPermission()
            micAuthState = auth

            if auth == .authorized {
                do {
                    try micService.startMetering()
                    statusBannerMessage = nil
                } catch {
                    useSimulatedMic = true
                    micAuthState = .simulatorOrUnavailable
                    statusBannerMessage = "Microphone unavailable on this device—using Demo Room Slider."
                }
            } else {
                useSimulatedMic = true
                statusBannerMessage = "Microphone permission off—using Demo Room Slider so you can still explore."
            }
        }

        // Always start a fresh quiet game with zero leftover visitors from prior runs
        resetQuietGame()

        isListening = true
        startLoopTimer()
    }

    func stopSession() {
        isListening = false
        micService.stopMetering()
        // Clear active run visitors so animals never persist across separate runs
        resetQuietGame()
        if case .idle = calibrationStep {
            stopLoopTimer()
        }
    }

    /// Resets the active quiet game (clears all visiting creatures across all biomes and restarts the quiet timer).
    func resetQuietGame() {
        creaturesByBiome.removeAll()
        filterMachine = NoiseFilterStateMachine(
            firstSpawnDelaySeconds: Double.random(in: 11.0...17.0)
        )
        latestArrivalSpecies = nil
    }

    func clearCurrentHabitat() {
        creaturesByBiome[settings.selectedBiome] = []
        filterMachine.resetForBiomeSwitch(
            existingCreatureCount: 0,
            firstSpawnDelaySeconds: Double.random(in: 11.0...17.0)
        )
        latestArrivalSpecies = nil
    }

    /// Clears the persistent Spotted Friends Field Guide collection back to 0.
    func resetSpottedCollection() {
        spottedSpeciesIDs.removeAll()
    }

    // MARK: - Preset & Threshold Helpers

    func applyPreset(_ preset: HomeVolumePreset) {
        settings.volumePreset = preset
        if preset != .custom {
            settings.volumeThreshold = preset.defaultThreshold
        }
    }

    func updateCustomThreshold(_ value: Double) {
        settings.volumeThreshold = min(0.88, max(0.10, value))
        settings.volumePreset = .custom
    }

    /// Simulates a sudden 0.45s loud spike (dropped book / door knock) to verify it won't scare animals.
    func triggerSimulatedBriefSpike() {
        useSimulatedMic = true
        let previous = simulatedNormalizedLevel
        simulatedNormalizedLevel = min(0.95, settings.volumeThreshold + 0.38)
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 450_000_000)
            if self.simulatedNormalizedLevel > self.settings.volumeThreshold {
                self.simulatedNormalizedLevel = previous
            }
        }
    }

    // MARK: - 10-Second Guided Room Calibration (5s Silence + 5s Normal Talking)

    func beginTenSecondCalibration() async {
        if !micService.isRunning && !useSimulatedMic {
            let auth = await micService.requestPermission()
            micAuthState = auth
            if auth == .authorized {
                try? micService.startMetering()
            } else {
                useSimulatedMic = true
            }
        }

        calibrationSilenceSamples = []
        calibrationTalkingSamples = []
        calibrationStep = .measuringSilence(secondsRemaining: 5.0)
        startLoopTimer()
    }

    func cancelCalibration() {
        calibrationStep = .idle
        if !isListening {
            micService.stopMetering()
            stopLoopTimer()
        }
    }

    func resetCalibrationToDefaults() {
        settings.calibration = .default
        calibrationStep = .idle
    }

    // MARK: - Main 30 Hz Frame Loop

    private func startLoopTimer() {
        guard tickTimer == nil else { return }
        lastTickDate = Date()
        tickTimer = Timer.scheduledTimer(withTimeInterval: 1.0 / 30.0, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                self?.handleFrameTick()
            }
        }
    }

    private func stopLoopTimer() {
        tickTimer?.invalidate()
        tickTimer = nil
        lastTickDate = nil
    }

    private func currentInputDecibels() -> Double {
        if useSimulatedMic || !micService.isRunning {
            // Map simulated [0...1] slider back to realistic dBFS for calibration compatibility
            return -60.0 + simulatedNormalizedLevel * 54.0
        }
        return latestRawDecibelsFS
    }

    private func handleFrameTick() {
        let now = Date()
        let dt = min(0.2, max(0.005, now.timeIntervalSince(lastTickDate ?? now)))
        lastTickDate = now

        // 1. Update 10-second calibration wizard if active
        updateCalibrationIfNeeded(dt: dt)

        // 2. If session is active, advance sustained-noise state machine & habitat creatures
        guard isListening else { return }

        let rawNormalized: Double
        if useSimulatedMic || !micService.isRunning {
            // Add tiny organic room-air flutter so the meter feels natural
            let flutter = sin(filterMachine.elapsedSeconds * 3.7) * 0.012
            rawNormalized = min(1.0, max(0.0, simulatedNormalizedLevel + flutter))
        } else {
            rawNormalized = settings.calibration.normalize(decibelsFS: latestRawDecibelsFS)
        }

        let biome = settings.selectedBiome
        var creatures = creaturesByBiome[biome] ?? []
        let restingCount = creatures.filter { !$0.isFleeing }.count

        let tickResult = filterMachine.tick(
            dt: dt,
            rawNormalizedLevel: rawNormalized,
            threshold: settings.volumeThreshold,
            behavior: settings.tooLoudBehavior,
            spawnIntervalSeconds: settings.spawnPace.intervalSeconds,
            activeRestingCreatureCount: restingCount
        )

        if tickResult.shouldSpawnCreature {
            if let spawned = spawnNewCreature(in: biome, existing: creatures, at: filterMachine.elapsedSeconds) {
                creatures.append(spawned)
                spottedSpeciesIDs.insert(spawned.species.id)
                latestArrivalSpecies = spawned.species
                latestArrivalClearTime = filterMachine.elapsedSeconds + 5.5
            }
        }

        if tickResult.creaturesToFleeCount > 0 {
            var remainingToFlee = tickResult.creaturesToFleeCount
            // Startle the most recently arrived resting creatures first
            for idx in creatures.indices.reversed() where !creatures[idx].isFleeing && remainingToFlee > 0 {
                creatures[idx].isFleeing = true
                creatures[idx].fleeStartedAt = filterMachine.elapsedSeconds
                // Face toward nearest screen edge to scurry away naturally
                creatures[idx].facingRight = creatures[idx].xNormalized >= 0.5
                remainingToFlee -= 1
            }
        }

        // Remove creatures whose flee/fade-out animation has completed
        let currentEngineTime = filterMachine.elapsedSeconds
        creatures.removeAll { creature in
            creature.isFleeing && creature.fleeProgress(at: currentEngineTime) >= 1.0
        }

        creaturesByBiome[biome] = creatures

        if latestArrivalSpecies != nil && currentEngineTime >= latestArrivalClearTime {
            latestArrivalSpecies = nil
        }
    }

    private func updateCalibrationIfNeeded(dt: Double) {
        switch calibrationStep {
        case .idle, .completed:
            break
        case .measuringSilence(let remaining):
            calibrationSilenceSamples.append(currentInputDecibels())
            let next = remaining - dt
            if next <= 0 {
                calibrationStep = .measuringTalking(secondsRemaining: 5.0)
            } else {
                calibrationStep = .measuringSilence(secondsRemaining: next)
            }
        case .measuringTalking(let remaining):
            calibrationTalkingSamples.append(currentInputDecibels())
            let next = remaining - dt
            if next <= 0 {
                let silenceAvg = averageDecibels(calibrationSilenceSamples, fallback: -54.0)
                let rawTalkAvg = averageDecibels(calibrationTalkingSamples, fallback: -18.0)
                let safeTalkAvg = max(silenceAvg + 15.0, rawTalkAvg)

                settings.calibration = RoomCalibration(
                    silenceDB: silenceAvg,
                    talkingDB: safeTalkAvg,
                    isCalibrated: true
                )
                calibrationStep = .completed(silenceDB: silenceAvg, talkingDB: safeTalkAvg)
                if !isListening {
                    micService.stopMetering()
                    stopLoopTimer()
                }
            } else {
                calibrationStep = .measuringTalking(secondsRemaining: next)
            }
        }
    }

    private func averageDecibels(_ samples: [Double], fallback: Double) -> Double {
        guard !samples.isEmpty else { return fallback }
        let sorted = samples.sorted()
        // Trim top/bottom 10% outliers (e.g., accidental cough during silence calibration)
        let trim = sorted.count / 10
        let slice = sorted.dropFirst(trim).dropLast(trim)
        guard !slice.isEmpty else { return sorted[sorted.count / 2] }
        return slice.reduce(0.0, +) / Double(slice.count)
    }

    // MARK: - Weighted Creature Spawning & Non-Overlapping Placement

    private func spawnNewCreature(
        in biome: BiomeType,
        existing: [ActiveCreature],
        at timestamp: Double
    ) -> ActiveCreature? {
        let pool = biome.species
        guard !pool.isEmpty else { return nil }

        // Slightly favor species not currently standing on screen so kids see rich variety
        let activeIDs = Set(existing.filter { !$0.isFleeing }.map(\.species.id))
        let weightedPool: [(CreatureSpecies, Double)] = pool.map { sp in
            let freshnessMultiplier = activeIDs.contains(sp.id) ? 0.35 : 1.0
            return (sp, sp.rarity.spawnWeight * freshnessMultiplier)
        }

        let totalWeight = weightedPool.reduce(0.0) { $0 + $1.1 }
        var ticket = Double.random(in: 0..<max(0.001, totalWeight))
        var chosen = pool[0]
        for (sp, w) in weightedPool {
            ticket -= w
            if ticket <= 0 {
                chosen = sp
                break
            }
        }

        let yRange: ClosedRange<Double>
        switch chosen.zone {
        case .skyOrCanopy:
            yRange = (biome == .deepSpace) ? (0.20...0.45) : (0.20...0.38)
        case .midWater:
            yRange = (biome == .coralReef || biome == .deepSpace) ? (0.38...0.66) : (0.50...0.68)
        case .ground:
            yRange = (biome == .deepSpace) ? (0.62...0.82) : (0.66...0.85)
        }

        // Pick candidate (x, y) furthest from existing neighbors to prevent visual overlap
        var bestX = Double.random(in: 0.14...0.86)
        var bestY = Double.random(in: yRange)
        var bestMinDist = -1.0

        for _ in 0..<14 {
            let cx = Double.random(in: 0.14...0.86)
            let cy = Double.random(in: yRange)
            let minDist = existing.map { hypot($0.xNormalized - cx, ($0.yNormalized - cy) * 1.3) }.min() ?? 1.0
            if minDist > bestMinDist {
                bestMinDist = minDist
                bestX = cx
                bestY = cy
            }
        }

        return ActiveCreature(
            species: chosen,
            xNormalized: bestX,
            yNormalized: bestY,
            facingRight: Bool.random(),
            animationSeed: Double.random(in: 0...(Double.pi * 2.0)),
            spawnedAt: timestamp
        )
    }

    // MARK: - Local Persistence

    private func persistSettings() {
        if let encoded = try? JSONEncoder().encode(settings) {
            UserDefaults.standard.set(encoded, forKey: Self.settingsKey)
        }
    }

    private func persistSpottedSpecies() {
        UserDefaults.standard.set(Array(spottedSpeciesIDs), forKey: Self.spottedKey)
    }
}
