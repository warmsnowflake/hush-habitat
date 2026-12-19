import SwiftUI

struct ParentControlsSheet: View {
    @Bindable var viewModel: HabitatViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                // 1. Home Activity Volume Goal
                Section {
                    ForEach([HomeVolumePreset.bedtime, .homework, .quietPlay]) { preset in
                        Button {
                            viewModel.applyPreset(preset)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: preset.systemIcon)
                                    .font(.title3)
                                    .frame(width: 28)
                                    .foregroundStyle(Color.accentColor)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(preset.title)
                                        .font(.body.weight(.medium))
                                        .foregroundStyle(.primary)
                                    Text(preset.description)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                if viewModel.settings.volumePreset == preset {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(Color.accentColor)
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Voice Goal Line")
                                .font(.subheadline.weight(.medium))
                            Spacer()
                            Text("\(Int(viewModel.settings.volumeThreshold * 100))%")
                                .font(.caption.monospacedDigit())
                                .foregroundStyle(.secondary)
                        }

                        // Parent-only live calibration & threshold bar (hidden from main screen so loudness isn't a game!)
                        ZStack(alignment: .leading) {
                            GeometryReader { geo in
                                let width = geo.size.width
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(Color.secondary.opacity(0.18))
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(viewModel.smoothedLoudness > viewModel.settings.volumeThreshold ? Color.orange : Color.green)
                                    .frame(width: max(4, width * viewModel.smoothedLoudness))
                                Rectangle()
                                    .fill(Color.primary)
                                    .frame(width: 3, height: geo.size.height + 6)
                                    .offset(x: width * viewModel.settings.volumeThreshold, y: -3)
                            }
                        }
                        .frame(height: 12)

                        Slider(
                            value: Binding(
                                get: { viewModel.settings.volumeThreshold },
                                set: { viewModel.updateCustomThreshold($0) }
                            ),
                            in: 0.10...0.88
                        )
                    }
                    .padding(.vertical, 4)
                } header: {
                    Text("Quiet Goal")
                } footer: {
                    Text("Brief noises like a dropped book or door knock are automatically ignored. The room must stay above the goal for ~6 seconds (or ~1 second if very loud) before weather clouds appear.")
                }

                // 2. When It Gets Too Loud
                Section("When It Gets Too Loud") {
                    ForEach(TooLoudBehavior.allCases) { mode in
                        Button {
                            viewModel.settings.tooLoudBehavior = mode
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(mode.title)
                                        .font(.body.weight(.medium))
                                        .foregroundStyle(.primary)
                                    Text(mode.subtitle)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                if viewModel.settings.tooLoudBehavior == mode {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(Color.accentColor)
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }

                // 3. Visitor Arrival Pace
                Section {
                    Picker("Arrival Pace", selection: $viewModel.settings.spawnPace) {
                        ForEach(SpawnPace.allCases) { pace in
                            Text(pace.title).tag(pace)
                        }
                    }
                    Text(viewModel.settings.spawnPace.subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                } header: {
                    Text("Animal Arrival Pace")
                } footer: {
                    Text("The first shy friend always comes out after 11–17 quiet seconds.")
                }

                // 4. Room Calibration & Simulator Testing
                Section("Microphone & Calibration") {
                    Button {
                        dismiss()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            viewModel.isShowingCalibrationSheet = true
                        }
                    } label: {
                        HStack {
                            Label("10-Second Room Calibration", systemImage: "tuningfork")
                            Spacer()
                            Text(viewModel.settings.calibration.isCalibrated ? "Calibrated" : "Optional")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }

                    Toggle("Use Demo Room Slider", isOn: $viewModel.useSimulatedMic)

                    Button(role: .destructive) {
                        viewModel.resetQuietGame()
                        dismiss()
                    } label: {
                        Label("Reset Quiet Game (Clear All Active Visitors)", systemImage: "arrow.counterclockwise")
                    }

                    Button(role: .destructive) {
                        viewModel.resetSpottedCollection()
                    } label: {
                        Label("Reset Spotted Friends Collection (0/\(BiomeCatalog.allSpecies.count))", systemImage: "trash")
                    }
                }
            }
            .formStyle(.grouped)
            .navigationTitle("Quiet Time Settings")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        #if os(macOS)
        .frame(minWidth: 480, minHeight: 540)
        #endif
    }
}
