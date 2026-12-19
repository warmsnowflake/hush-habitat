import Foundation
import CoreGraphics

// MARK: - Active Spawned Creature on Screen

struct ActiveCreature: Identifiable, Equatable {
    let id: UUID
    let species: CreatureSpecies
    /// Normalized horizontal resting position in [0.10 ... 0.90].
    var xNormalized: Double
    /// Normalized vertical resting position in [0.22 ... 0.88] determined by zone.
    var yNormalized: Double
    /// Horizontal facing direction (`true` = faces right).
    var facingRight: Bool
    /// Random phase offset for organic idle bobbing/breathing.
    let animationSeed: Double
    /// Timestamp (engine elapsed seconds) when this creature entered the habitat.
    let spawnedAt: Double
    /// Whether this creature was startled and is currently fleeing / fading out.
    var isFleeing: Bool = false
    /// Timestamp (engine elapsed seconds) when fleeing started.
    var fleeStartedAt: Double? = nil

    /// How long the flee/fade-out animation takes before removal from the scene.
    static let fleeDuration: Double = 2.2

    init(
        id: UUID = UUID(),
        species: CreatureSpecies,
        xNormalized: Double,
        yNormalized: Double,
        facingRight: Bool,
        animationSeed: Double,
        spawnedAt: Double
    ) {
        self.id = id
        self.species = species
        self.xNormalized = xNormalized
        self.yNormalized = yNormalized
        self.facingRight = facingRight
        self.animationSeed = animationSeed
        self.spawnedAt = spawnedAt
    }

    /// Entrance opacity/scale progress in [0.0 ... 1.0].
    func entranceProgress(at now: Double) -> Double {
        min(1.0, max(0.0, (now - spawnedAt) / 0.9))
    }

    /// Flee progress in [0.0 ... 1.0] (`0` = not fleeing, `1` = exited screen / faded into static).
    func fleeProgress(at now: Double) -> Double {
        guard isFleeing, let start = fleeStartedAt else { return 0.0 }
        return min(1.0, max(0.0, (now - start) / Self.fleeDuration))
    }
}
