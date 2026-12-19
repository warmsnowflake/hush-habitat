import SwiftUI

struct RootHabitatView: View {
    @Bindable var viewModel: HabitatViewModel
    @State private var isChromeHidden: Bool = false

    var body: some View {
        ZStack {
            // 1. Full-Screen Animated Habitat Canvas
            BiomeCanvasView(
                biome: viewModel.currentBiome,
                creatures: viewModel.activeCreatures,
                engineTime: viewModel.engineTime,
                hazeIntensity: viewModel.weatherHazeIntensity,
                isFrozenByPause: viewModel.isTooLoud && viewModel.settings.tooLoudBehavior == .pauseScene
            )
            .contentShape(Rectangle())
            .onTapGesture {
                if viewModel.isListening {
                    withAnimation(.easeInOut(duration: 0.28)) {
                        isChromeHidden.toggle()
                    }
                }
            }

            // 2. Calm Overlay Chrome
            VStack(spacing: 14) {
                if !isChromeHidden || !viewModel.isListening {
                    topNavigationBar
                        .transition(.move(edge: .top).combined(with: .opacity))
                }

                Spacer()

                if !viewModel.isListening {
                    welcomeStartCard
                        .transition(.scale(scale: 0.96).combined(with: .opacity))
                    Spacer()
                } else {
                    statusToastOverlay
                }

                if !isChromeHidden || !viewModel.isListening {
                    bottomSessionBar
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
        }
        .sheet(isPresented: $viewModel.isShowingControlsSheet) {
            ParentControlsSheet(viewModel: viewModel)
        }
        .sheet(isPresented: $viewModel.isShowingCalibrationSheet) {
            CalibrationWizardSheet(viewModel: viewModel)
        }
        .sheet(isPresented: $viewModel.isShowingCollectionSheet) {
            SpottedCollectionSheet(viewModel: viewModel)
        }
        #if os(iOS)
        .onChange(of: viewModel.isListening) { _, active in
            UIApplication.shared.isIdleTimerDisabled = active
        }
        #endif
    }

    // MARK: - Top Biome Bar & Utility Actions

    private var topNavigationBar: some View {
        HStack(spacing: 10) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(BiomeType.allCases) { biome in
                        let isSelected = viewModel.currentBiome == biome
                        Button {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                viewModel.currentBiome = biome
                            }
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: biome.systemIcon)
                                    .font(.subheadline)
                                Text(biome.title)
                                    .font(.subheadline.weight(isSelected ? .semibold : .medium))
                            }
                            .padding(.horizontal, 13)
                            .padding(.vertical, 8)
                            .background(
                                Capsule()
                                    .fill(isSelected ? Color.white.opacity(0.92) : Color.black.opacity(0.32))
                            )
                            .foregroundStyle(isSelected ? Color.black : Color.white)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            Spacer(minLength: 4)

            // Spotted Friends Discovery Book
            Button {
                viewModel.isShowingCollectionSheet = true
            } label: {
                HStack(spacing: 5) {
                    Image(systemName: "pawprint.fill")
                    Text("\(viewModel.spottedSpeciesIDs.count)/\(BiomeCatalog.allSpecies.count)")
                        .font(.caption.monospacedDigit().weight(.semibold))
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Capsule().fill(.ultraThinMaterial))
                .foregroundStyle(.white)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Spotted Friends Collection")

            // Parent Controls
            Button {
                viewModel.isShowingControlsSheet = true
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .font(.body.weight(.semibold))
                    .padding(10)
                    .background(Circle().fill(.ultraThinMaterial))
                    .foregroundStyle(.white)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Quiet Time Settings")
        }
    }

    // MARK: - Center Welcome Card (Before Session Starts)

    private var welcomeStartCard: some View {
        VStack(spacing: 16) {
            Image(systemName: viewModel.currentBiome.systemIcon)
                .font(.system(size: 34, weight: .semibold))
                .foregroundStyle(.white)
                .padding(14)
                .background(Circle().fill(.white.opacity(0.18)))

            VStack(spacing: 6) {
                Text("Shhh… these friends are shy!")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                Text("Keep the room calm for homework, quiet play, or bedtime wind-down and shy creatures will come out and stay.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.88))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: 420)
            }

            // Quick Home Preset Selector
            HStack(spacing: 8) {
                ForEach([HomeVolumePreset.bedtime, .homework, .quietPlay]) { preset in
                    let active = viewModel.settings.volumePreset == preset
                    Button {
                        viewModel.applyPreset(preset)
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: preset.systemIcon)
                                .font(.caption)
                            Text(preset.title)
                                .font(.caption.weight(.semibold))
                        }
                        .padding(.horizontal, 11)
                        .padding(.vertical, 7)
                        .background(
                            Capsule()
                                .fill(active ? Color.white : Color.white.opacity(0.16))
                        )
                        .foregroundStyle(active ? Color.black : Color.white)
                    }
                    .buttonStyle(.plain)
                }
            }

            Button {
                viewModel.toggleSession()
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "mic.fill")
                    Text("Start Quiet Time")
                        .font(.headline)
                }
                .padding(.horizontal, 28)
                .padding(.vertical, 13)
                .background(Capsule().fill(Color.white))
                .foregroundStyle(Color.black)
                .shadow(color: .black.opacity(0.20), radius: 10, y: 4)
            }
            .buttonStyle(.plain)

            Text("Audio is measured moment-by-moment on this device and never recorded or sent anywhere.")
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.75))
                .multilineTextAlignment(.center)
                .frame(maxWidth: 380)
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color.black.opacity(0.46))
                .overlay(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .strokeBorder(Color.white.opacity(0.18), lineWidth: 1)
                )
        )
    }

    // MARK: - Subtle Arrival & Weather Cues

    @ViewBuilder
    private var statusToastOverlay: some View {
        if viewModel.isTooLoud {
            HStack(spacing: 8) {
                Image(systemName: viewModel.settings.tooLoudBehavior == .pauseScene ? "pause.circle.fill" : "wind")
                Text(viewModel.currentBiome.tooLoudStatusMessage)
                    .font(.subheadline.weight(.medium))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Capsule().fill(Color.black.opacity(0.55)))
            .foregroundStyle(.white)
            .transition(.opacity)
        } else if let arrival = viewModel.latestArrivalSpecies {
            HStack(spacing: 8) {
                Circle()
                    .fill(arrival.rarity.badgeColor)
                    .frame(width: 8, height: 8)
                Text("\(arrival.name) came out to visit!")
                    .font(.subheadline.weight(.semibold))
                if arrival.rarity == .rare {
                    Text("RARE")
                        .font(.caption2.weight(.bold))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Capsule().fill(arrival.rarity.badgeColor))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 9)
            .background(Capsule().fill(Color.black.opacity(0.46)))
            .foregroundStyle(.white)
            .transition(.opacity)
        }
    }

    // MARK: - Bottom Bar (No Bouncing Noise Needle!)

    private var bottomSessionBar: some View {
        VStack(spacing: 10) {
            if let banner = viewModel.statusBannerMessage {
                HStack(spacing: 8) {
                    Image(systemName: "info.circle.fill")
                    Text(banner)
                        .font(.caption)
                    Spacer()
                    Button("Dismiss") {
                        viewModel.statusBannerMessage = nil
                    }
                    .font(.caption.weight(.semibold))
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(RoundedRectangle(cornerRadius: 12).fill(Color.black.opacity(0.50)))
                .foregroundStyle(.white)
            }

            if viewModel.isListening && viewModel.useSimulatedMic {
                demoRoomSliderBar
            }

            if viewModel.isListening {
                HStack(spacing: 14) {
                    // Calm Visitor Count + Quiet Progress Ring
                    HStack(spacing: 10) {
                        ZStack {
                            Circle()
                                .stroke(Color.white.opacity(0.24), lineWidth: 3)
                                .frame(width: 24, height: 24)
                            Circle()
                                .trim(from: 0, to: viewModel.nextVisitorProgress)
                                .stroke(Color.white, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                                .rotationEffect(.degrees(-90))
                                .frame(width: 24, height: 24)
                        }
                        Text("\(viewModel.restingCreatureCount) \(viewModel.restingCreatureCount == 1 ? "friend" : "friends") visiting")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 9)
                    .background(Capsule().fill(Color.black.opacity(0.38)))

                    Spacer()

                    Text("Tap scene to hide controls")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.65))
                        .lineLimit(1)

                    Spacer()

                    HStack(spacing: 8) {
                        Button {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                viewModel.resetQuietGame()
                            }
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "arrow.counterclockwise")
                                    .font(.caption.weight(.bold))
                                Text("Reset")
                                    .font(.subheadline.weight(.semibold))
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 9)
                            .background(Capsule().fill(Color.black.opacity(0.42)))
                            .foregroundStyle(.white)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Reset Quiet Game")

                        Button {
                            viewModel.stopSession()
                            isChromeHidden = false
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "stop.fill")
                                    .font(.caption)
                                Text("End")
                                    .font(.subheadline.weight(.semibold))
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 9)
                            .background(Capsule().fill(Color.black.opacity(0.45)))
                            .foregroundStyle(.white)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private var demoRoomSliderBar: some View {
        HStack(spacing: 12) {
            Label("Demo Room Level", systemImage: "waveform")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.white)

            Slider(value: $viewModel.simulatedNormalizedLevel, in: 0.0...1.0)
                .tint(.white)

            Button("Door Knock Spike") {
                viewModel.triggerSimulatedBriefSpike()
            }
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(Capsule().fill(Color.white.opacity(0.22)))
            .foregroundStyle(.white)
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(RoundedRectangle(cornerRadius: 14).fill(Color.black.opacity(0.45)))
    }
}
