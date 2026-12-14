import SwiftUI

// MARK: - Rarity Tier

enum CreatureRarity: String, Codable, CaseIterable, Identifiable {
    case common = "Common"
    case uncommon = "Uncommon"
    case rare = "Rare"

    var id: String { rawValue }

    /// Relative selection weight when spawning a new creature.
    var spawnWeight: Double {
        switch self {
        case .common: return 62.0
        case .uncommon: return 28.0
        case .rare: return 10.0
        }
    }

    var badgeColor: Color {
        switch self {
        case .common: return Color(red: 0.36, green: 0.67, blue: 0.49)
        case .uncommon: return Color(red: 0.28, green: 0.58, blue: 0.88)
        case .rare: return Color(red: 0.88, green: 0.60, blue: 0.18)
        }
    }
}

// MARK: - Creature Placement Zone

enum HabitatZone: String, Codable {
    case ground      // Lower meadow / savanna grass / seabed
    case midWater    // Mid-height swim / tall giraffe / tree branch
    case skyOrCanopy // Upper canopy / soaring bird / deep space orbit
}

// MARK: - Creature Visual Archetype (for custom vector Canvas drawing)

enum CreatureArchetype: String, Codable {
    // Savanna
    case meerkat, zebra, gazelle, ostrich, warthog, guineaFowl
    case giraffe, hippo, flamingo, pangolin
    case elephant, lion

    // Coral Reef
    case clownfish, blueTang, seahorse, starfish, reefCrab, butterflyfish
    case seaTurtle, octopus, pufferfish, lionfish
    case mantaRay, whaleShark

    // Woodland Forest
    case hedgehog, robin, chipmunk, rabbit, forestFrog, lunaMoth
    case redFox, raccoon, fawn, barnOwl
    case moose, blackBear

    // Deep Space
    case shootingStar, spaceProbe, asteroid, crescentMoonlet, spaceCapsule, starCluster
    case ringedPlanet, iceComet, astronaut, spaceStation
    case spiralGalaxy, ringNebula
}

// MARK: - Creature Species Definition

struct CreatureSpecies: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let biome: BiomeType
    let rarity: CreatureRarity
    let zone: HabitatZone
    let archetype: CreatureArchetype
    let scale: CGFloat
    let primaryHex: UInt32
    let secondaryHex: UInt32
    let accentHex: UInt32
    let cozyFact: String

    var primaryColor: Color { Color(hex: primaryHex) }
    var secondaryColor: Color { Color(hex: secondaryHex) }
    var accentColor: Color { Color(hex: accentHex) }
}

// MARK: - Weather Haze Style

enum WeatherHazeStyle: String, Codable {
    case dustyHarmattan   // Savanna: warm ochre dust cloud
    case murkySilt        // Coral Reef: cloudy teal underwater sediment
    case woodlandFog      // Woodland Forest: rolling silver-moss mist
    case cosmicStatic     // Deep Space: aurora interference & gentle static snow
}

// MARK: - Four Polished Biomes

enum BiomeType: String, Codable, CaseIterable, Identifiable {
    case savanna = "savanna"
    case coralReef = "coralReef"
    case woodlandForest = "woodlandForest"
    case deepSpace = "deepSpace"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .savanna: return "Golden Savanna"
        case .coralReef: return "Coral Reef"
        case .woodlandForest: return "Woodland Forest"
        case .deepSpace: return "Deep Space"
        }
    }

    var subtitle: String {
        switch self {
        case .savanna: return "Zebras, giraffes & sleepy lions at sunset"
        case .coralReef: return "Turtles, clownfish & gentle manta rays"
        case .woodlandForest: return "Foxes, owls & fireflies in a mossy glade"
        case .deepSpace: return "Comets, ringed planets & glowing nebulae"
        }
    }

    var systemIcon: String {
        switch self {
        case .savanna: return "sun.haze.fill"
        case .coralReef: return "water.waves"
        case .woodlandForest: return "tree.fill"
        case .deepSpace: return "sparkles"
        }
    }

    var weatherStyle: WeatherHazeStyle {
        switch self {
        case .savanna: return .dustyHarmattan
        case .coralReef: return .murkySilt
        case .woodlandForest: return .woodlandFog
        case .deepSpace: return .cosmicStatic
        }
    }

    var tooLoudStatusMessage: String {
        switch self {
        case .savanna: return "A dusty wind is swirling… shhh so the herd feels safe."
        case .coralReef: return "The reef water turned murky… quiet voices clear the waves."
        case .woodlandForest: return "Mist rolled through the trees… whisper softly to clear the glade."
        case .deepSpace: return "Cosmic static is clouding the telescope… calm the room to clear the sky."
        }
    }

    var skyTopColor: Color {
        switch self {
        case .savanna: return Color(hex: 0xF59F4C)
        case .coralReef: return Color(hex: 0x1CA8C9)
        case .woodlandForest: return Color(hex: 0x355C4B)
        case .deepSpace: return Color(hex: 0x0B0E26)
        }
    }

    var skyBottomColor: Color {
        switch self {
        case .savanna: return Color(hex: 0xFCE0A6)
        case .coralReef: return Color(hex: 0x093B5A)
        case .woodlandForest: return Color(hex: 0x88A97C)
        case .deepSpace: return Color(hex: 0x1D1947)
        }
    }

    var groundColor: Color {
        switch self {
        case .savanna: return Color(hex: 0xC8963E)
        case .coralReef: return Color(hex: 0xD2B07C)
        case .woodlandForest: return Color(hex: 0x2C4A34)
        case .deepSpace: return Color(hex: 0x151336)
        }
    }

    var species: [CreatureSpecies] {
        BiomeCatalog.species(for: self)
    }
}

// MARK: - Complete 48-Creature Catalog (12 per Biome)

enum BiomeCatalog {
    static let allSpecies: [CreatureSpecies] = savannaSpecies + reefSpecies + forestSpecies + spaceSpecies

    static func species(for biome: BiomeType) -> [CreatureSpecies] {
        switch biome {
        case .savanna: return savannaSpecies
        case .coralReef: return reefSpecies
        case .woodlandForest: return forestSpecies
        case .deepSpace: return spaceSpecies
        }
    }

    // 1. Golden Savanna (12)
    static let savannaSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "sav_meerkat", name: "Meerkat", biome: .savanna, rarity: .common, zone: .ground, archetype: .meerkat, scale: 0.78, primaryHex: 0xC89862, secondaryHex: 0xF2DEC2, accentHex: 0x3B2B1E, cozyFact: "Meerkats take turns standing tall on tiptoe to keep watch while their family naps."),
        CreatureSpecies(id: "sav_zebra", name: "Plains Zebra", biome: .savanna, rarity: .common, zone: .ground, archetype: .zebra, scale: 1.0, primaryHex: 0xF7F5F0, secondaryHex: 0x2A292E, accentHex: 0x56535C, cozyFact: "Every zebra's stripe pattern is one-of-a-kind, just like a human fingerprint."),
        CreatureSpecies(id: "sav_gazelle", name: "Thomson's Gazelle", biome: .savanna, rarity: .common, zone: .ground, archetype: .gazelle, scale: 0.92, primaryHex: 0xD99B52, secondaryHex: 0xFAF0DF, accentHex: 0x3C2A1A, cozyFact: "Happy gazelles do high, bouncy leaps straight into the air called pronking."),
        CreatureSpecies(id: "sav_ostrich", name: "Ostrich", biome: .savanna, rarity: .common, zone: .ground, archetype: .ostrich, scale: 1.08, primaryHex: 0x343238, secondaryHex: 0xF3B7A4, accentHex: 0xFAF6EE, cozyFact: "Ostriches can sprint faster than horses even though they never fly."),
        CreatureSpecies(id: "sav_warthog", name: "Warthog", biome: .savanna, rarity: .common, zone: .ground, archetype: .warthog, scale: 0.86, primaryHex: 0x7A6354, secondaryHex: 0x524036, accentHex: 0xF4EDE2, cozyFact: "When trotting home at dusk, warthogs hold their tufted tails straight up like little antennas."),
        CreatureSpecies(id: "sav_guineafowl", name: "Guinea Fowl", biome: .savanna, rarity: .common, zone: .ground, archetype: .guineaFowl, scale: 0.72, primaryHex: 0x2F3640, secondaryHex: 0xEFF3F8, accentHex: 0x57A8E8, cozyFact: "Their dark feathers are sprinkled with tiny white polka dots that look like starry skies."),
        CreatureSpecies(id: "sav_giraffe", name: "Reticulated Giraffe", biome: .savanna, rarity: .uncommon, zone: .midWater, archetype: .giraffe, scale: 1.28, primaryHex: 0xE5A94E, secondaryHex: 0x9C5525, accentHex: 0xFFF3D9, cozyFact: "Giraffes often sleep standing up in quick cozy catnaps just five minutes long."),
        CreatureSpecies(id: "sav_hippo", name: "River Hippo", biome: .savanna, rarity: .uncommon, zone: .ground, archetype: .hippo, scale: 1.12, primaryHex: 0x7C7387, secondaryHex: 0xA89AB3, accentHex: 0x3E3647, cozyFact: "Hippos rest in cool watering holes with just their ears, eyes, and nostrils peeking out."),
        CreatureSpecies(id: "sav_flamingo", name: "Greater Flamingo", biome: .savanna, rarity: .uncommon, zone: .ground, archetype: .flamingo, scale: 1.0, primaryHex: 0xF78DA7, secondaryHex: 0xFCAFC2, accentHex: 0x2A262B, cozyFact: "Flamingos tuck one leg up into their warm feathers to stay cozy while they snooze."),
        CreatureSpecies(id: "sav_pangolin", name: "Savanna Pangolin", biome: .savanna, rarity: .uncommon, zone: .ground, archetype: .pangolin, scale: 0.82, primaryHex: 0x9F7652, secondaryHex: 0xC49A71, accentHex: 0x3D2A1B, cozyFact: "Shy pangolins curl into a smooth, pinecone-shaped ball whenever they want peace and quiet."),
        CreatureSpecies(id: "sav_elephant", name: "African Elephant", biome: .savanna, rarity: .rare, zone: .ground, archetype: .elephant, scale: 1.32, primaryHex: 0x878B94, secondaryHex: 0xA9AEBA, accentHex: 0xFAF6EE, cozyFact: "Elephants rumble low lullabies through the ground that other elephants feel with their feet."),
        CreatureSpecies(id: "sav_lion", name: "Sleepy Maned Lion", biome: .savanna, rarity: .rare, zone: .ground, archetype: .lion, scale: 1.15, primaryHex: 0xDFA247, secondaryHex: 0x8F4D1E, accentHex: 0xF9E3B6, cozyFact: "Lions love quiet time more than almost anyone—they snooze in the shade up to 20 hours a day.")
    ]

    // 2. Coral Reef (12)
    static let reefSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "reef_clownfish", name: "Clownfish", biome: .coralReef, rarity: .common, zone: .midWater, archetype: .clownfish, scale: 0.78, primaryHex: 0xF57229, secondaryHex: 0xFFFFFF, accentHex: 0x222226, cozyFact: "Clownfish tuck themselves into soft sea anemones like a cozy blanket every night."),
        CreatureSpecies(id: "reef_bluetang", name: "Blue Tang", biome: .coralReef, rarity: .common, zone: .midWater, archetype: .blueTang, scale: 0.82, primaryHex: 0x2677E5, secondaryHex: 0x1A2236, accentHex: 0xFAD337, cozyFact: "At bedtime, blue tangs slip into tiny coral crevices so currents won't drift them away."),
        CreatureSpecies(id: "reef_seahorse", name: "Golden Seahorse", biome: .coralReef, rarity: .common, zone: .midWater, archetype: .seahorse, scale: 0.80, primaryHex: 0xF3BE46, secondaryHex: 0xFCE29A, accentHex: 0x805614, cozyFact: "Seahorses hold onto sea grass with their curly tails—and sometimes hold tails with each other."),
        CreatureSpecies(id: "reef_starfish", name: "Coral Starfish", biome: .coralReef, rarity: .common, zone: .ground, archetype: .starfish, scale: 0.76, primaryHex: 0xF06A6A, secondaryHex: 0xFCA89D, accentHex: 0xFFF3E6, cozyFact: "Starfish glide silently across the sandy sea floor on hundreds of tiny suction-cup feet."),
        CreatureSpecies(id: "reef_crab", name: "Pebble Crab", biome: .coralReef, rarity: .common, zone: .ground, archetype: .reefCrab, scale: 0.76, primaryHex: 0xE65C43, secondaryHex: 0xF7997E, accentHex: 0x241B19, cozyFact: "Shy reef crabs tiptoe sideways between shells whenever the water is calm and clear."),
        CreatureSpecies(id: "reef_butterfly", name: "Butterflyfish", biome: .coralReef, rarity: .common, zone: .midWater, archetype: .butterflyfish, scale: 0.84, primaryHex: 0xFCE055, secondaryHex: 0xFFFFFF, accentHex: 0x252830, cozyFact: "Pairs of butterflyfish flutter slowly side-by-side around coral gardens all afternoon."),
        CreatureSpecies(id: "reef_turtle", name: "Green Sea Turtle", biome: .coralReef, rarity: .uncommon, zone: .skyOrCanopy, archetype: .seaTurtle, scale: 1.12, primaryHex: 0x559E6C, secondaryHex: 0x3E6B48, accentHex: 0xC8E0A8, cozyFact: "Sea turtles wedge under smooth coral ledges to take peaceful underwater naps for hours."),
        CreatureSpecies(id: "reef_octopus", name: "Daydream Octopus", biome: .coralReef, rarity: .uncommon, zone: .ground, archetype: .octopus, scale: 0.98, primaryHex: 0xC2649A, secondaryHex: 0xE89CC8, accentHex: 0x361E2E, cozyFact: "Sleeping octopuses gently shimmer and shift colors while they dream in their dens."),
        CreatureSpecies(id: "reef_puffer", name: "Spotted Pufferfish", biome: .coralReef, rarity: .uncommon, zone: .midWater, archetype: .pufferfish, scale: 0.88, primaryHex: 0xE6C67C, secondaryHex: 0xFFF5D9, accentHex: 0x59482B, cozyFact: "Some little pufferfish sculpt neat, lacy circles in the soft sand using only their fins."),
        CreatureSpecies(id: "reef_lionfish", name: "Feathered Lionfish", biome: .coralReef, rarity: .uncommon, zone: .midWater, archetype: .lionfish, scale: 0.96, primaryHex: 0xC94738, secondaryHex: 0xFAF0E6, accentHex: 0x591B16, cozyFact: "With ribbon-like fins spread wide, lionfish hover almost motionless in quiet lagoon corners."),
        CreatureSpecies(id: "reef_mantaray", name: "Giant Manta Ray", biome: .coralReef, rarity: .rare, zone: .skyOrCanopy, archetype: .mantaRay, scale: 1.30, primaryHex: 0x2E3F59, secondaryHex: 0xEBF3FA, accentHex: 0x7BA4CC, cozyFact: "Manta rays soar effortlessly through sunlit water like silent underwater kites."),
        CreatureSpecies(id: "reef_whaleshark", name: "Gentle Whale Shark", biome: .coralReef, rarity: .rare, zone: .skyOrCanopy, archetype: .whaleShark, scale: 1.38, primaryHex: 0x355C7D, secondaryHex: 0xDCEEF7, accentHex: 0x8CBCD9, cozyFact: "Despite being the biggest fish in the ocean, whale sharks are gentle giants decorated with constellation spots.")
    ]

    // 3. Woodland Forest (12)
    static let forestSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "for_hedgehog", name: "Mossy Hedgehog", biome: .woodlandForest, rarity: .common, zone: .ground, archetype: .hedgehog, scale: 0.76, primaryHex: 0x7A5C45, secondaryHex: 0xDFC4A6, accentHex: 0x2B2019, cozyFact: "Hedgehogs build snug nests out of dry oak leaves and moss for quiet afternoon snoozes."),
        CreatureSpecies(id: "for_robin", name: "Redbreast Robin", biome: .woodlandForest, rarity: .common, zone: .skyOrCanopy, archetype: .robin, scale: 0.74, primaryHex: 0x786355, secondaryHex: 0xE3623B, accentHex: 0xF7EFE6, cozyFact: "Robins often perch silently on low branches at twilight, listening to the rustle of leaves."),
        CreatureSpecies(id: "for_chipmunk", name: "Striped Chipmunk", biome: .woodlandForest, rarity: .common, zone: .ground, archetype: .chipmunk, scale: 0.74, primaryHex: 0xBA7741, secondaryHex: 0xF7E4CC, accentHex: 0x3D2616, cozyFact: "A chipmunk's cozy underground burrow has separate tidy rooms for sleeping and storing acorns."),
        CreatureSpecies(id: "for_rabbit", name: "Cottontail Rabbit", biome: .woodlandForest, rarity: .common, zone: .ground, archetype: .rabbit, scale: 0.84, primaryHex: 0xB59E88, secondaryHex: 0xF7F3EE, accentHex: 0xE8B4B8, cozyFact: "Rabbits twitch their noses softly when relaxed and thump a hind foot only if startled."),
        CreatureSpecies(id: "for_frog", name: "Fern Tree Frog", biome: .woodlandForest, rarity: .common, zone: .ground, archetype: .forestFrog, scale: 0.70, primaryHex: 0x62B559, secondaryHex: 0xC6E89C, accentHex: 0x243B22, cozyFact: "Tiny woodland frogs curl up underneath cool fern fronds with their toes tucked neatly under their chins."),
        CreatureSpecies(id: "for_lunamoth", name: "Luna Moth", biome: .woodlandForest, rarity: .common, zone: .skyOrCanopy, archetype: .lunaMoth, scale: 0.78, primaryHex: 0xB7E8B0, secondaryHex: 0xE5FAD9, accentHex: 0x8F5B7A, cozyFact: "Pale green luna moths drift silently like floating leaves when dusk settles over the trees."),
        CreatureSpecies(id: "for_fox", name: "Red Fox", biome: .woodlandForest, rarity: .uncommon, zone: .ground, archetype: .redFox, scale: 0.98, primaryHex: 0xD9652B, secondaryHex: 0xFAF3EB, accentHex: 0x292220, cozyFact: "When curling up to sleep, a red fox wraps its fluffy white-tipped tail right over its nose like a scarf."),
        CreatureSpecies(id: "for_raccoon", name: "Bandit Raccoon", biome: .woodlandForest, rarity: .uncommon, zone: .ground, archetype: .raccoon, scale: 0.92, primaryHex: 0x7A7B82, secondaryHex: 0xDFE1E8, accentHex: 0x26262B, cozyFact: "Curious raccoons feel smooth river pebbles with their nimble paws before snoozing in hollow logs."),
        CreatureSpecies(id: "for_fawn", name: "Spotted Fawn", biome: .woodlandForest, rarity: .uncommon, zone: .ground, archetype: .fawn, scale: 1.04, primaryHex: 0xC98B53, secondaryHex: 0xFCF4E8, accentHex: 0x3D291A, cozyFact: "A fawn's white spots blend into dappled sunlight on the forest floor while it rests quietly."),
        CreatureSpecies(id: "for_owl", name: "Heart-Faced Barn Owl", biome: .woodlandForest, rarity: .uncommon, zone: .skyOrCanopy, archetype: .barnOwl, scale: 0.96, primaryHex: 0xDEC097, secondaryHex: 0xFFFDF7, accentHex: 0x453425, cozyFact: "Owl feathers have velvety fringed edges that let them glide without making even a whisper of sound."),
        CreatureSpecies(id: "for_moose", name: "Woodland Moose", biome: .woodlandForest, rarity: .rare, zone: .midWater, archetype: .moose, scale: 1.30, primaryHex: 0x5E4231, secondaryHex: 0xBA9B78, accentHex: 0x2B1D14, cozyFact: "Despite their huge velvety antlers, moose step so softly through mossy woods you barely hear a twig snap."),
        CreatureSpecies(id: "for_bear", name: "Sleepy Black Bear", biome: .woodlandForest, rarity: .rare, zone: .ground, archetype: .blackBear, scale: 1.24, primaryHex: 0x2D2B30, secondaryHex: 0x9C7A5B, accentHex: 0x17161A, cozyFact: "Black bears pad quietly along pine-needle trails before curling up in deep winter dens.")
    ]

    // 4. Deep Space (12)
    static let spaceSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "spc_meteor", name: "Wishing Star", biome: .deepSpace, rarity: .common, zone: .skyOrCanopy, archetype: .shootingStar, scale: 0.80, primaryHex: 0xFFE699, secondaryHex: 0x8CD3FF, accentHex: 0xFFFFFF, cozyFact: "Most shooting stars are tiny grains of ancient stardust no bigger than a grain of sand."),
        CreatureSpecies(id: "spc_probe", name: "Voyager Probe", biome: .deepSpace, rarity: .common, zone: .midWater, archetype: .spaceProbe, scale: 0.84, primaryHex: 0xD8DFE8, secondaryHex: 0xE6B84C, accentHex: 0x57A8F2, cozyFact: "Deep space probes carry golden records of Earth's ocean waves and lullabies out among the stars."),
        CreatureSpecies(id: "spc_asteroid", name: "Tumbling Asteroid", biome: .deepSpace, rarity: .common, zone: .ground, archetype: .asteroid, scale: 0.78, primaryHex: 0x8A8396, secondaryHex: 0x5B5566, accentHex: 0xB8B0C4, cozyFact: "Quiet asteroids drift silently for billions of years in the calm between Mars and Jupiter."),
        CreatureSpecies(id: "spc_moonlet", name: "Sleepy Moonlet", biome: .deepSpace, rarity: .common, zone: .midWater, archetype: .crescentMoonlet, scale: 0.86, primaryHex: 0xF5E7C4, secondaryHex: 0xC9B993, accentHex: 0xFFF8E6, cozyFact: "With no wind or rain in space, footprints on a quiet moon stay untouched for millions of years."),
        CreatureSpecies(id: "spc_capsule", name: "Starlight Capsule", biome: .deepSpace, rarity: .common, zone: .ground, archetype: .spaceCapsule, scale: 0.82, primaryHex: 0xEDF2F7, secondaryHex: 0xE06C4C, accentHex: 0x6EC4F5, cozyFact: "Inside an orbiting capsule, astronauts zip themselves into floating sleeping bags so they don't drift."),
        CreatureSpecies(id: "spc_cluster", name: "Pleiades Cluster", biome: .deepSpace, rarity: .common, zone: .skyOrCanopy, archetype: .starCluster, scale: 0.90, primaryHex: 0x99D6FF, secondaryHex: 0xE6F5FF, accentHex: 0xFFFFFF, cozyFact: "Young sibling stars in the Seven Sisters cluster glow with a soft blue-white shimmer."),
        CreatureSpecies(id: "spc_saturn", name: "Ringed Giant", biome: .deepSpace, rarity: .uncommon, zone: .midWater, archetype: .ringedPlanet, scale: 1.15, primaryHex: 0xE8C27A, secondaryHex: 0xC99855, accentHex: 0xF5E4C3, cozyFact: "A ringed planet's glittering rings are made of billions of drifting snowballs and ice crystals."),
        CreatureSpecies(id: "spc_comet", name: "Halley's Ice Comet", biome: .deepSpace, rarity: .uncommon, zone: .skyOrCanopy, archetype: .iceComet, scale: 1.08, primaryHex: 0x7CE0FF, secondaryHex: 0xD9F7FF, accentHex: 0xFFFFFF, cozyFact: "A comet's twin glowing tails always stream gently away from the sun like silk ribbons."),
        CreatureSpecies(id: "spc_astronaut", name: "Drifting Spacewalker", biome: .deepSpace, rarity: .uncommon, zone: .midWater, archetype: .astronaut, scale: 0.96, primaryHex: 0xF5F7FA, secondaryHex: 0xF2A93B, accentHex: 0x4E8DF5, cozyFact: "Outside in open space, there is complete, peaceful silence—not a single sound wave can travel."),
        CreatureSpecies(id: "spc_station", name: "Orbital Observatory", biome: .deepSpace, rarity: .uncommon, zone: .ground, archetype: .spaceStation, scale: 1.14, primaryHex: 0xDCE3ED, secondaryHex: 0x3D6BB3, accentHex: 0xF2B84B, cozyFact: "Orbiting high above Earth, space stations glide silently past sixteen sunrises and sunsets every day."),
        CreatureSpecies(id: "spc_galaxy", name: "Spiral Galaxy", biome: .deepSpace, rarity: .rare, zone: .skyOrCanopy, archetype: .spiralGalaxy, scale: 1.28, primaryHex: 0xC699FF, secondaryHex: 0x7CC8FF, accentHex: 0xFFF2CC, cozyFact: "A single spiral galaxy cradles hundreds of billions of quiet star systems whirling slowly together."),
        CreatureSpecies(id: "spc_nebula", name: "Glowing Ring Nebula", biome: .deepSpace, rarity: .rare, zone: .skyOrCanopy, archetype: .ringNebula, scale: 1.26, primaryHex: 0x5CE1E6, secondaryHex: 0xFF85B3, accentHex: 0xFFF7D6, cozyFact: "Nebulae are giant pastel star-nurseries where brand-new suns and planets gently form.")
    ]
}

// MARK: - Hex Color Helper

extension Color {
    init(hex: UInt32, opacity: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: opacity)
    }
}
