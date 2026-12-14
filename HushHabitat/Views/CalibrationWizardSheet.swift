import SwiftUI

struct CalibrationWizardSheet: View {
    @Bindable var viewModel: HabitatViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                switch viewModel.calibrationStep {
                case .idle:
                    idleIntroView

                case .measuringSilence(let remaining):
                    phaseProgressView(
                        stepLabel: "Step 1 of 2 • Quiet Room",
                        instruction: "Shhh… let the room stay completely quiet so HushHabitat learns your background hum.",
                        icon: "moon.zzz.fill",
                        secondsRemaining: remaining,
                        tint: .teal
                    )

                case .measuringTalking(let remaining):
                    phaseProgressView(
                        stepLabel: "Step 2 of 2 • Normal Indoor Voice",
                        instruction: "Now chat or count out loud in a normal indoor family conversation voice!",
                        icon: "person.wave.2.fill",
                        secondsRemaining: remaining,
                        tint: .orange
                    )

                case .completed(let silenceDB, let talkingDB):
                    completedView(silenceDB: silenceDB, talkingDB: talkingDB)
                }

                Spacer()
            }
            .padding(28)
            .navigationTitle("Room Calibration")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        viewModel.cancelCalibration()
                        dismiss()
                    }
                }
            }
        }
        #if os(macOS)
        .frame(minWidth: 440, minHeight: 420)
        #endif
    }

    private var idleIntroView: some View {
        VStack(spacing: 18) {
            Image(systemName: "waveform.badge.mic")
                .font(.system(size: 48))
                .foregroundStyle(Color.accentColor)

            Text("Teach HushHabitat Your Room")
                .font(.title3.weight(.bold))

            Text("Every bedroom, living room, and microphone sounds a little different. Five seconds of quiet and five seconds of normal talking tune the app to your home.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 380)

            Button {
                Task { await viewModel.beginTenSecondCalibration() }
            } label: {
                Text("Start 10-Second Calibration")
                    .font(.headline)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)

            if viewModel.settings.calibration.isCalibrated {
                Button("Reset to Default Calibration", role: .destructive) {
                    viewModel.resetCalibrationToDefaults()
                }
                .font(.footnote)
            }
        }
    }

    private func phaseProgressView(
        stepLabel: String,
        instruction: String,
        icon: String,
        secondsRemaining: Double,
        tint: Color
    ) -> some View {
        let progress = 1.0 - max(0.0, min(1.0, secondsRemaining / 5.0))
        return VStack(spacing: 18) {
            Text(stepLabel)
                .font(.caption.weight(.semibold))
                .foregroundStyle(tint)
                .padding(.horizontal, 12)
                .padding(.vertical, 5)
                .background(Capsule().fill(tint.opacity(0.15)))

            ZStack {
                Circle()
                    .stroke(tint.opacity(0.2), lineWidth: 8)
                    .frame(width: 112, height: 112)
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(tint, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .frame(width: 112, height: 112)
                VStack(spacing: 4) {
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundStyle(tint)
                    Text("\(Int(ceil(secondsRemaining)))s")
                        .font(.title3.monospacedDigit().weight(.bold))
                }
            }

            Text(instruction)
                .font(.body)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 360)
        }
    }

    private func completedView(silenceDB: Double, talkingDB: Double) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 48))
                .foregroundStyle(.green)

            Text("Room Calibrated!")
                .font(.title3.weight(.bold))

            Text("Quiet room floor: \(Int(silenceDB)) dB • Normal voice: \(Int(talkingDB)) dB")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)

            Button {
                viewModel.cancelCalibration()
                dismiss()
            } label: {
                Text("Done")
                    .font(.headline)
                    .padding(.horizontal, 28)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.borderedProminent)
        }
    }
}
