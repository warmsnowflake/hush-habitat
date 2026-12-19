import XCTest
@testable import HushHabitat

final class NoiseFilterStateMachineTests: XCTestCase {

    func testBriefLoudSpikeDoesNotScareAnimals() {
        var engine = NoiseFilterStateMachine(firstSpawnDelaySeconds: 12.0)
        let threshold = 0.40

        // 0.45 seconds of a sudden loud door knock / dropped book (0.88 vs 0.40 threshold)
        for _ in 0..<9 {
            let res = engine.tick(
                dt: 0.05,
                rawNormalizedLevel: 0.88,
                threshold: threshold,
                behavior: .runAway,
                spawnIntervalSeconds: 60.0,
                activeRestingCreatureCount: 3
            )
            XCTAssertEqual(res.creaturesToFleeCount, 0)
        }
        XCTAssertFalse(engine.isTooLoud, "A brief <0.5s spike must never trigger Too Loud state.")

        // Room settles back to quiet
        for _ in 0..<40 {
            _ = engine.tick(
                dt: 0.05,
                rawNormalizedLevel: 0.15,
                threshold: threshold,
                behavior: .runAway,
                spawnIntervalSeconds: 60.0,
                activeRestingCreatureCount: 3
            )
        }
        XCTAssertFalse(engine.isTooLoud)
        XCTAssertLessThan(engine.overageAccumulator, 0.05)
    }

    func testSlightOverageTriggersAroundSixSeconds() {
        var engine = NoiseFilterStateMachine(firstSpawnDelaySeconds: 14.0)
        let threshold = 0.40

        // Slightly above threshold (0.43): should NOT trigger at 4.0 seconds
        for _ in 0..<80 {
            _ = engine.tick(
                dt: 0.05,
                rawNormalizedLevel: 0.43,
                threshold: threshold,
                behavior: .runAway,
                spawnIntervalSeconds: 60.0,
                activeRestingCreatureCount: 4
            )
        }
        XCTAssertFalse(engine.isTooLoud, "Slight overage should still be tolerated at 4s.")

        // Continue past ~6.3s total (including envelope ramp-up) -> triggers Too Loud & 1 runaway
        var totalFled = 0
        for _ in 0..<60 {
            let res = engine.tick(
                dt: 0.05,
                rawNormalizedLevel: 0.43,
                threshold: threshold,
                behavior: .runAway,
                spawnIntervalSeconds: 60.0,
                activeRestingCreatureCount: 4 - totalFled
            )
            totalFled += res.creaturesToFleeCount
        }
        XCTAssertTrue(engine.isTooLoud)
        XCTAssertEqual(totalFled, 1)
    }

    func testMuchLouderOverageTriggersInAboutOneSecondAndClearsInThreeSeconds() {
        var engine = NoiseFilterStateMachine(firstSpawnDelaySeconds: 14.0)
        let threshold = 0.35

        // Very loud sustained noise (0.85 vs 0.35 threshold) for 1.35 seconds
        var fledOnTrigger = 0
        for _ in 0..<27 {
            let res = engine.tick(
                dt: 0.05,
                rawNormalizedLevel: 0.85,
                threshold: threshold,
                behavior: .runAway,
                spawnIntervalSeconds: 60.0,
                activeRestingCreatureCount: 3
            )
            fledOnTrigger += res.creaturesToFleeCount
        }
        XCTAssertTrue(engine.isTooLoud, "Sustained loud talking/shouting should trigger within ~1.3s.")
        XCTAssertEqual(fledOnTrigger, 1)

        // Quiet down (0.10) for ~3.4 seconds (envelope decay + 3.0s clear window)
        for _ in 0..<70 {
            _ = engine.tick(
                dt: 0.05,
                rawNormalizedLevel: 0.10,
                threshold: threshold,
                behavior: .runAway,
                spawnIntervalSeconds: 60.0,
                activeRestingCreatureCount: 2
            )
        }
        XCTAssertFalse(engine.isTooLoud, "Scene haze should clear within ~3 seconds once room is calm.")
    }

    func testGentlePauseNeverScaresAnimalsAndPreservesProgress() {
        var engine = NoiseFilterStateMachine(firstSpawnDelaySeconds: 10.0)
        let threshold = 0.38

        // Accumulate 6 seconds of quiet progress first
        for _ in 0..<60 {
            _ = engine.tick(
                dt: 0.1,
                rawNormalizedLevel: 0.18,
                threshold: threshold,
                behavior: .pauseScene,
                spawnIntervalSeconds: 60.0,
                activeRestingCreatureCount: 2
            )
        }
        let savedProgress = engine.quietProgressSeconds
        XCTAssertGreaterThan(savedProgress, 5.5)

        // Sustain loud noise for 8 seconds in `.pauseScene` mode
        for _ in 0..<80 {
            let res = engine.tick(
                dt: 0.1,
                rawNormalizedLevel: 0.85,
                threshold: threshold,
                behavior: .pauseScene,
                spawnIntervalSeconds: 60.0,
                activeRestingCreatureCount: 2
            )
            XCTAssertEqual(res.creaturesToFleeCount, 0, "Gentle Pause must never remove animals.")
        }
        XCTAssertTrue(engine.isTooLoud)
        XCTAssertGreaterThanOrEqual(engine.quietProgressSeconds, savedProgress)
    }

    func testFirstVisitorArrivesQuicklyThenFollowsPaceInterval() {
        var engine = NoiseFilterStateMachine(firstSpawnDelaySeconds: 8.0)
        let threshold = 0.40
        var spawnTimes: [Double] = []

        // Simulate 55 seconds of calm homework time with 40s recurring Lively spawn pace
        for _ in 0..<550 {
            let res = engine.tick(
                dt: 0.1,
                rawNormalizedLevel: 0.16,
                threshold: threshold,
                behavior: .runAway,
                spawnIntervalSeconds: 40.0,
                activeRestingCreatureCount: spawnTimes.count
            )
            if res.shouldSpawnCreature {
                spawnTimes.append(engine.elapsedSeconds)
            }
        }

        XCTAssertEqual(spawnTimes.count, 2)
        XCTAssertEqual(spawnTimes[0], 8.0, accuracy: 0.25)
        XCTAssertEqual(spawnTimes[1], 48.0, accuracy: 0.35)
    }
}
