import SwiftUI

struct SpottedCollectionSheet: View {
    @Bindable var viewModel: HabitatViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var filterBiome: BiomeType = .savanna

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(BiomeType.allCases) { biome in
                            let isSelected = filterBiome == biome
                            let count = biome.species.filter { viewModel.spottedSpeciesIDs.contains($0.id) }.count
                            Button {
                                filterBiome = biome
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: biome.systemIcon)
                                        .font(.caption)
                                    Text("\(biome.title) (\(count)/\(biome.species.count))")
                                        .font(.caption.weight(.semibold))
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .background(
                                    Capsule()
                                        .fill(isSelected ? Color.accentColor : Color.secondary.opacity(0.15))
                                )
                                .foregroundStyle(isSelected ? Color.white : Color.primary)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }

                List {
                    let biomeSpecies = filterBiome.species
                    let spottedInBiome = biomeSpecies.filter { viewModel.spottedSpeciesIDs.contains($0.id) }.count

                    Section {
                        ForEach(biomeSpecies) { species in
                            let isSpotted = viewModel.spottedSpeciesIDs.contains(species.id)
                            HStack(alignment: .top, spacing: 12) {
                                Circle()
                                    .fill(isSpotted ? species.primaryColor : Color.secondary.opacity(0.22))
                                    .frame(width: 38, height: 38)
                                    .overlay(
                                        Image(systemName: isSpotted ? "pawprint.fill" : "questionmark")
                                            .font(.caption.weight(.bold))
                                            .foregroundStyle(isSpotted ? .white : .secondary)
                                    )

                                VStack(alignment: .leading, spacing: 4) {
                                    HStack(spacing: 8) {
                                        Text(isSpotted ? species.name : "Shy Mystery Friend")
                                            .font(.subheadline.weight(.semibold))
                                            .foregroundStyle(isSpotted ? .primary : .secondary)

                                        Text(species.rarity.rawValue.uppercased())
                                            .font(.system(size: 10, weight: .bold))
                                            .padding(.horizontal, 6)
                                            .padding(.vertical, 2)
                                            .background(Capsule().fill(species.rarity.badgeColor.opacity(0.18)))
                                            .foregroundStyle(species.rarity.badgeColor)
                                    }

                                    Text(isSpotted ? species.cozyFact : "Stay calm and quiet in \(filterBiome.title) to spot this visitor.")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(.vertical, 3)
                        }
                    } header: {
                        Text("\(spottedInBiome) of \(biomeSpecies.count) spotted in \(filterBiome.title)")
                    }
                }
            }
            .navigationTitle("Spotted Friends")
            .toolbar {
                if !viewModel.spottedSpeciesIDs.isEmpty {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Reset", role: .destructive) {
                            viewModel.resetSpottedCollection()
                        }
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .onAppear {
                filterBiome = viewModel.currentBiome
            }
        }
        #if os(macOS)
        .frame(minWidth: 520, minHeight: 580)
        #endif
    }
}
