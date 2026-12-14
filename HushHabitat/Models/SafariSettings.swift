import Foundation

// MARK: - Home & Family Volume Goal Presets

enum HomeVolumePreset: String, Codable, CaseIterable, Identifiable {
    case bedtime = "bedtime"
    case homework = "homework"
    case quietPlay = "quietPlay"
    case custom = "custom"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .bedtime: return "Bedtime Wind-Down"
        case .homework: return "Homework & Reading"
        case .quietPlay: return "Quiet Play"
        case .custom: return "Custom Goal"
        }
    }

    var description: String {
        switch self {
        case .bedtime: return "Library hush & sleepy whispers"
        case .homework: return "Soft whispers & page turning"
        case .quietPlay: return "Calm indoor voices for puzzles or drawing"
        case .custom: return "Fine-tuned to your room"
        }
    }

    var systemIcon: String {
        switch self {
        case .bedtime: return "moon.stars.fill"
        case .homework: return "book.closed.fill"
        case .quietPlay: return "puzzlepiece.extension.fill"
        case .custom: return "slider.horizontal.3"
        }
    }

    /// Default normalized threshold on the calibrated [0.0 ... 1.0] loudness scale.
    var defaultThreshold: Double {
        switch self {
        case .bedtime: return 0.24
        case .homework: return 0.40
        case .quietPlay: return 0.58
        case .custom: return 0.40
        }
    }
}

// MARK: - What Happens When It Stays Too Loud

enum TooLoudBehavior: String, Codable, CaseIterable, Identifiable {
    case runAway = "runAway"
    case pauseScene = "pauseScene"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .runAway: return "Shy Animals Run Away"
        case .pauseScene: return "Gentle Pause"
        }
    }

    var subtitle: String {
        switch self {
        case .runAway: return "One animal leaves, then more every 5s while loud"
        case .pauseScene: return "Animals hold still and wait—nobody runs away"
        }
    }
}

// MARK: - Visitor Arrival Pace (After First 12–18s Visitor)

enum SpawnPace: String, Codable, CaseIterable, Identifiable {
    case quickDemo = "quickDemo"
    case lively = "lively"
    case cozy = "cozy"
    case classic = "classic"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .quickDemo: return "Preview (10s)"
        case .lively: return "Lively (1 min)"
        case .cozy: return "Cozy (2.5 min)"
        case .classic: return "Classic (5 min)"
        }
    }

    var subtitle: String {
        switch self {
        case .quickDemo: return "Quick preview pace to test animal arrivals"
        case .lively: return "Great for 10–15 min bedtime stories or toddlers"
        case .cozy: return "Ideal for 20–30 min homework & quiet play"
        case .classic: return "Original Shy Safari 5-minute steady pace"
        }
    }

    var intervalSeconds: Double {
        switch self {
        case .quickDemo: return 10.0
        case .lively: return 60.0
        case .cozy: return 150.0
        case .classic: return 300.0
        }
    }
}

// MARK: - 10-Second Room Calibration Profile

struct RoomCalibration: Codable, Equatable {
    /// Quiet room baseline in dBFS (measured over 5s of silence).
    var silenceDB: Double = -54.0
    /// Normal indoor conversation level in dBFS (measured over 5s of normal talking).
    var talkingDB: Double = -18.0
    /// Whether the user has completed a custom 10-second calibration.
    var isCalibrated: Bool = false

    static let `default` = RoomCalibration()

    /// Maps a raw microphone dBFS level into a clamped [0.0 ... 1.0] perceptual room loudness.
    /// Normalized 0.0 corresponds to quiet room floor; ~0.72 corresponds to normal talking,
    /// leaving headroom up to 1.0 for loud shouts.
    func normalize(decibelsFS: Double) -> Double {
        let floor = silenceDB - 3.0
        let span = max(18.0, (talkingDB - floor) / 0.72)
        let raw = (decibelsFS - floor) / span
        return min(1.0, max(0.0, raw))
    }
}

// MARK: - Persisted Settings Bundle

struct SafariSettings: Codable, Equatable {
    var selectedBiome: BiomeType = .savanna
    var volumePreset: HomeVolumePreset = .homework
    var volumeThreshold: Double = HomeVolumePreset.homework.defaultThreshold
    var tooLoudBehavior: TooLoudBehavior = .runAway
    var spawnPace: SpawnPace = .lively
    var calibration: RoomCalibration = .default
}
