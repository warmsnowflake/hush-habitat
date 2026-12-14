import Foundation

// MARK: - Step Events Emitted by the Sustained-Noise State Machine

struct NoiseFilterTickResult: Equatable {
    /// True when the engine decides it is time for a new shy creature to emerge.
    var shouldSpawnCreature: Bool = false
    /// How many currently resting creatures should startle and flee on this tick (0 in Pause mode).
    var creaturesToFleeCount: Int = 0
}

// MARK: - Deterministic Shy Safari Sustained-Noise & Pacing State Machine

/// Implements Shy Safari's signature anti-spike acoustic rules:
/// - Brief spikes (door knock, cough, dropped book) never scare animals away.
/// - Slightly over the goal (~0.05 above threshold) must persist for ~6.0 seconds to trigger `isTooLoud`.
/// - Much louder than the goal (>= 0.30 above threshold) triggers `isTooLoud` in ~1.0 second.
/// - Once the room quiets back below threshold, weather haze clears completely within ~3.0 seconds.
/// - First animal emerges after 14 seconds of quiet; subsequent animals follow `spawnIntervalSeconds`.
/// - In `.runAway` mode, 1 animal flees when `isTooLoud` begins, followed by 1..2 more every 5.0 seconds.
struct NoiseFilterStateMachine: Equatable {
    // Configuration
    static let slightOverageTriggerSeconds: Double = 6.0
    static let loudOverageTriggerSeconds: Double = 1.0
    static let calmClearSeconds: Double = 3.0
    static let idleDecaySeconds: Double = 2.0
    static let runawayRepeatSeconds: Double = 5.0

    // Live State
    private(set) var elapsedSeconds: Double = 0.0
    private(set) var smoothedLevel: Double = 0.0
    /// Sustained overage progress in [0.0 ... 1.0]. Reaches 1.0 to enter `isTooLoud`.
    private(set) var overageAccumulator: Double = 0.0
    private(set) var isTooLoud: Bool = false

    /// Visual biome weather haze opacity in [0.0 ... 1.0].
    var weatherHazeIntensity: Double {
        if isTooLoud {
            return max(0.35, min(1.0, 0.35 + 0.65 * overageAccumulator))
        }
        // Subtle early warning haze starts appearing once accumulator passes 0.35
        guard overageAccumulator > 0.35 else { return 0.0 }
        return ((overageAccumulator - 0.35) / 0.65) * 0.42
    }

    // Quiet Progress & Spawning
    private(set) var hasSpawnedFirstCreature: Bool = false
    private(set) var quietProgressSeconds: Double = 0.0
    private(set) var nextFirstSpawnTargetSeconds: Double = 14.0

    // Runaway Cadence While Too Loud
    private(set) var loudSustainedSeconds: Double = 0.0
    private(set) var runawayWaveIndex: Int = 0

    init(firstSpawnDelaySeconds: Double = 14.0) {
        self.nextFirstSpawnTargetSeconds = max(5.0, firstSpawnDelaySeconds)
    }

    /// Fraction [0.0 ... 1.0] toward the next shy creature arrival.
    func nextVisitorProgress(spawnIntervalSeconds: Double) -> Double {
        let target = hasSpawnedFirstCreature ? max(5.0, spawnIntervalSeconds) : nextFirstSpawnTargetSeconds
        return min(1.0, max(0.0, quietProgressSeconds / target))
    }

    mutating func resetForBiomeSwitch(existingCreatureCount: Int, firstSpawnDelaySeconds: Double = 14.0) {
        quietProgressSeconds = 0.0
        hasSpawnedFirstCreature = existingCreatureCount > 0
        nextFirstSpawnTargetSeconds = max(5.0, firstSpawnDelaySeconds)
        loudSustainedSeconds = 0.0
        runawayWaveIndex = 0
    }

    /// Advances the state machine by `dt` seconds given the latest normalized room level [0.0 ... 1.0].
    mutating func tick(
        dt: Double,
        rawNormalizedLevel: Double,
        threshold: Double,
        behavior: TooLoudBehavior,
        spawnIntervalSeconds: Double,
        activeRestingCreatureCount: Int,
        maxCreaturesInScene: Int = 14
    ) -> NoiseFilterTickResult {
        guard dt > 0 else { return NoiseFilterTickResult() }
        elapsedSeconds += dt

        let clampedInput = min(1.0, max(0.0, rawNormalizedLevel))
        // Asymmetric envelope follower (~180ms attack, ~350ms release)
        let timeConstant = clampedInput > smoothedLevel ? 0.18 : 0.35
        let alpha = 1.0 - exp(-dt / timeConstant)
        smoothedLevel += (clampedInput - smoothedLevel) * alpha

        var result = NoiseFilterTickResult()
        let excess = smoothedLevel - threshold

        if excess > 0 {
            // Interpolate trigger time between 6.0s (barely over) and 1.0s (>= 0.30 over)
            let severity = min(1.0, max(0.0, (excess - 0.02) / 0.28))
            let requiredSeconds = Self.slightOverageTriggerSeconds
                - severity * (Self.slightOverageTriggerSeconds - Self.loudOverageTriggerSeconds)
            overageAccumulator = min(1.0, overageAccumulator + (dt / max(0.8, requiredSeconds)))

            if !isTooLoud && overageAccumulator >= 1.0 {
                isTooLoud = true
                loudSustainedSeconds = 0.0
                runawayWaveIndex = 1
                if behavior == .runAway && activeRestingCreatureCount > 0 {
                    result.creaturesToFleeCount = 1
                }
            } else if isTooLoud {
                loudSustainedSeconds += dt
                if behavior == .runAway && loudSustainedSeconds >= Self.runawayRepeatSeconds {
                    loudSustainedSeconds -= Self.runawayRepeatSeconds
                    runawayWaveIndex += 1
                    // Shy Safari escalates from 1 animal to 2 animals on sustained noise waves
                    let waveCount = min(2, max(1, (runawayWaveIndex + 1) / 2))
                    result.creaturesToFleeCount = min(activeRestingCreatureCount, waveCount)
                }
            }
        } else {
            // Room is at or below the quiet goal!
            let decayWindow = isTooLoud ? Self.calmClearSeconds : Self.idleDecaySeconds
            overageAccumulator = max(0.0, overageAccumulator - (dt / decayWindow))

            if isTooLoud && overageAccumulator <= 0.001 {
                overageAccumulator = 0.0
                isTooLoud = false
                loudSustainedSeconds = 0.0
                runawayWaveIndex = 0
            }
        }

        // Advance quiet progress only while the scene is calm (not in `isTooLoud` haze)
        if !isTooLoud && excess <= 0.02 {
            if activeRestingCreatureCount < maxCreaturesInScene {
                quietProgressSeconds += dt
                let target = hasSpawnedFirstCreature
                    ? max(5.0, spawnIntervalSeconds)
                    : nextFirstSpawnTargetSeconds

                if quietProgressSeconds >= target {
                    quietProgressSeconds = 0.0
                    hasSpawnedFirstCreature = true
                    result.shouldSpawnCreature = true
                }
            }
        } else if isTooLoud && behavior == .runAway {
            // Gently rewind a bit of pending next-animal progress if animals are scattering,
            // whereas `.pauseScene` holds progress completely steady without penalty.
            quietProgressSeconds = max(0.0, quietProgressSeconds - dt * 0.5)
        }

        return result
    }
}
