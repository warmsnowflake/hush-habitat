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
    case ground      // Lower meadow / savanna grass / seabed / snowdrift
    case midWater    // Mid-height swim / tall giraffe / brachiosaurus / tree branch
    case skyOrCanopy // Upper canopy / soaring bird / pterosaur / Santa's sleigh / deep space
}

// MARK: - Creature Visual Archetype (for custom vector Canvas drawing)

enum CreatureArchetype: String, Codable {
    // 1. Savanna (12)
    case meerkat, zebra, gazelle, ostrich, warthog, guineaFowl
    case giraffe, hippo, flamingo, pangolin
    case elephant, lion

    // 2. Coral Reef (12)
    case clownfish, blueTang, seahorse, starfish, reefCrab, butterflyfish
    case seaTurtle, octopus, pufferfish, lionfish
    case mantaRay, whaleShark

    // 3. Woodland Forest (12)
    case hedgehog, robin, chipmunk, rabbit, forestFrog, lunaMoth
    case redFox, raccoon, fawn, barnOwl
    case moose, blackBear

    // 4. Deep Space (12)
    case shootingStar, spaceProbe, asteroid, crescentMoonlet, spaceCapsule, starCluster
    case ringedPlanet, iceComet, astronaut, spaceStation
    case spiralGalaxy, ringNebula

    // 5. Prehistoric Valley (12)
    case triceratops, stegosaurus, ankylosaurus, parasaurolophus, velociraptor, dawnMammal
    case brachiosaurus, pterosaur, spinosaurus, plesiosaur
    case tyrannosaurus, quetzalcoatlus

    // 6. Mythical Realm (12)
    case unicorn, moonSprite, jackalope, griffin, crystalSalamander, kitsune
    case pegasus, hippocamp, kirin, yetiCub
    case phoenix, starDragon

    // 7. Christmas Village (12)
    case snowman, gingerbread, scarfPenguin, holidayElf, winterCardinal, arcticBunny
    case reindeer, polarBear, nutcracker, snowyOwl
    case redNoseReindeer, santaSleigh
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
    case dustyHarmattan       // Savanna: warm ochre dust cloud
    case murkySilt            // Coral Reef: cloudy teal underwater sediment
    case woodlandFog          // Woodland Forest: rolling silver-moss mist
    case cosmicStatic         // Deep Space: aurora interference & gentle static snow
    case prehistoricMist      // Prehistoric Valley: steamy river mist & volcanic haze
    case enchantedShimmerFog  // Mythical Realm: swirling lavender illusion veil
    case christmasBlizzard    // Christmas Village: blowing winter snow squall
}

// MARK: - Seven Polished Biomes

enum BiomeType: String, Codable, CaseIterable, Identifiable {
    case savanna = "savanna"
    case coralReef = "coralReef"
    case woodlandForest = "woodlandForest"
    case deepSpace = "deepSpace"
    case prehistoric = "prehistoric"
    case mythicalRealm = "mythicalRealm"
    case christmasTheme = "christmasTheme"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .savanna: return "Golden Savanna"
        case .coralReef: return "Coral Reef"
        case .woodlandForest: return "Woodland Forest"
        case .deepSpace: return "Deep Space"
        case .prehistoric: return "Prehistoric Valley"
        case .mythicalRealm: return "Mythical Realm"
        case .christmasTheme: return "Christmas Village"
        }
    }

    var subtitle: String {
        switch self {
        case .savanna: return "Zebras, giraffes & sleepy lions at sunset"
        case .coralReef: return "Turtles, clownfish & gentle manta rays"
        case .woodlandForest: return "Foxes, owls & fireflies in a mossy glade"
        case .deepSpace: return "Comets, ringed planets & glowing nebulae"
        case .prehistoric: return "Triceratops, brachiosaurs & gentle dinosaurs"
        case .mythicalRealm: return "Unicorns, pegasus, phoenixes & sleepy dragons"
        case .christmasTheme: return "Reindeer, snowmen & Santa's sleigh under the aurora"
        }
    }

    var systemIcon: String {
        switch self {
        case .savanna: return "sun.haze.fill"
        case .coralReef: return "water.waves"
        case .woodlandForest: return "tree.fill"
        case .deepSpace: return "sparkles"
        case .prehistoric: return "leaf.fill"
        case .mythicalRealm: return "wand.and.stars"
        case .christmasTheme: return "snowflake"
        }
    }

    var weatherStyle: WeatherHazeStyle {
        switch self {
        case .savanna: return .dustyHarmattan
        case .coralReef: return .murkySilt
        case .woodlandForest: return .woodlandFog
        case .deepSpace: return .cosmicStatic
        case .prehistoric: return .prehistoricMist
        case .mythicalRealm: return .enchantedShimmerFog
        case .christmasTheme: return .christmasBlizzard
        }
    }

    var tooLoudStatusMessage: String {
        switch self {
        case .savanna: return "A dusty wind is swirling… shhh so the herd feels safe."
        case .coralReef: return "The reef water turned murky… quiet voices clear the waves."
        case .woodlandForest: return "Mist rolled through the trees… whisper softly to clear the glade."
        case .deepSpace: return "Cosmic static is clouding the telescope… calm the room to clear the sky."
        case .prehistoric: return "Steamy river mist rolled over the valley… quiet down so the dinosaurs stay."
        case .mythicalRealm: return "Enchanted lavender fog veiled the realm… whisper softly so magic returns."
        case .christmasTheme: return "A snowy flurry blew across the village… keep cozy and calm to clear the sky."
        }
    }

    var skyTopColor: Color {
        switch self {
        case .savanna: return Color(hex: 0xF59F4C)
        case .coralReef: return Color(hex: 0x1CA8C9)
        case .woodlandForest: return Color(hex: 0x355C4B)
        case .deepSpace: return Color(hex: 0x0B0E26)
        case .prehistoric: return Color(hex: 0x3E7B70)
        case .mythicalRealm: return Color(hex: 0x362266)
        case .christmasTheme: return Color(hex: 0x0D2240)
        }
    }

    var skyBottomColor: Color {
        switch self {
        case .savanna: return Color(hex: 0xFCE0A6)
        case .coralReef: return Color(hex: 0x093B5A)
        case .woodlandForest: return Color(hex: 0x88A97C)
        case .deepSpace: return Color(hex: 0x1D1947)
        case .prehistoric: return Color(hex: 0xE8C787)
        case .mythicalRealm: return Color(hex: 0xD488B8)
        case .christmasTheme: return Color(hex: 0x265578)
        }
    }

    var groundColor: Color {
        switch self {
        case .savanna: return Color(hex: 0xC8963E)
        case .coralReef: return Color(hex: 0xD2B07C)
        case .woodlandForest: return Color(hex: 0x2C4A34)
        case .deepSpace: return Color(hex: 0x151336)
        case .prehistoric: return Color(hex: 0x4B6B3B)
        case .mythicalRealm: return Color(hex: 0x315955)
        case .christmasTheme: return Color(hex: 0xE6F1FA)
        }
    }

    var species: [CreatureSpecies] {
        BiomeCatalog.species(for: self)
    }
}

// MARK: - Complete 84-Creature Catalog (12 per Biome across 7 Biomes)

enum BiomeCatalog {
    static let allSpecies: [CreatureSpecies] =
        savannaSpecies + reefSpecies + forestSpecies + spaceSpecies +
        prehistoricSpecies + mythicalSpecies + christmasSpecies

    static func species(for biome: BiomeType) -> [CreatureSpecies] {
        switch biome {
        case .savanna: return savannaSpecies
        case .coralReef: return reefSpecies
        case .woodlandForest: return forestSpecies
        case .deepSpace: return spaceSpecies
        case .prehistoric: return prehistoricSpecies
        case .mythicalRealm: return mythicalSpecies
        case .christmasTheme: return christmasSpecies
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

    // 5. Prehistoric Valley (12)
    static let prehistoricSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "pre_triceratops", name: "Triceratops", biome: .prehistoric, rarity: .common, zone: .ground, archetype: .triceratops, scale: 1.08, primaryHex: 0x7D9B6A, secondaryHex: 0xC4B482, accentHex: 0xFAF3E0, cozyFact: "Gentle plant-eating Triceratops traveled in peaceful family herds through fern meadows."),
        CreatureSpecies(id: "pre_stegosaurus", name: "Stegosaurus", biome: .prehistoric, rarity: .common, zone: .ground, archetype: .stegosaurus, scale: 1.06, primaryHex: 0x6A8E7F, secondaryHex: 0xD98A4E, accentHex: 0xF2D399, cozyFact: "Stegosaurus warmed up in the morning sun using the tall diamond plates along its back."),
        CreatureSpecies(id: "pre_ankylosaurus", name: "Ankylosaurus", biome: .prehistoric, rarity: .common, zone: .ground, archetype: .ankylosaurus, scale: 0.98, primaryHex: 0x8A7D68, secondaryHex: 0x5E5343, accentHex: 0xD6C7AE, cozyFact: "Armored like a living pinecone, shy Ankylosaurus munched quietly on low soft ferns."),
        CreatureSpecies(id: "pre_parasaur", name: "Parasaurolophus", biome: .prehistoric, rarity: .common, zone: .ground, archetype: .parasaurolophus, scale: 1.04, primaryHex: 0x7BA38E, secondaryHex: 0xE09F5A, accentHex: 0xF5E6C8, cozyFact: "Its long curved head crest worked like a wooden flute to hum low, soothing calls to its herd."),
        CreatureSpecies(id: "pre_raptor", name: "Feathered Raptor", biome: .prehistoric, rarity: .common, zone: .ground, archetype: .velociraptor, scale: 0.84, primaryHex: 0xB87A4B, secondaryHex: 0xF0D8B8, accentHex: 0x473325, cozyFact: "Real Velociraptors were about the size of a cozy turkey and covered in soft warm feathers."),
        CreatureSpecies(id: "pre_mammal", name: "Dawn Burrower", biome: .prehistoric, rarity: .common, zone: .ground, archetype: .dawnMammal, scale: 0.72, primaryHex: 0x8C6B52, secondaryHex: 0xDEC7B0, accentHex: 0x2E221A, cozyFact: "Tiny whiskered mammals snoozed in snug underground burrows while giant dinosaurs walked overhead."),
        CreatureSpecies(id: "pre_brachio", name: "Brachiosaurus", biome: .prehistoric, rarity: .uncommon, zone: .midWater, archetype: .brachiosaurus, scale: 1.34, primaryHex: 0x7FA68A, secondaryHex: 0xB7CCA8, accentHex: 0x4E6E58, cozyFact: "Towering Brachiosaurus browsed calmly from the very highest treetops without ever rushing."),
        CreatureSpecies(id: "pre_pterosaur", name: "Crested Pteranodon", biome: .prehistoric, rarity: .uncommon, zone: .skyOrCanopy, archetype: .pterosaur, scale: 1.04, primaryHex: 0xC9845B, secondaryHex: 0xF2D4AE, accentHex: 0x5C3A28, cozyFact: "Pteranodons rode warm rising breezes over ancient lagoons almost without flapping a wing."),
        CreatureSpecies(id: "pre_spinosaurus", name: "River Spinosaurus", biome: .prehistoric, rarity: .uncommon, zone: .ground, archetype: .spinosaurus, scale: 1.18, primaryHex: 0x5C857E, secondaryHex: 0xD67A54, accentHex: 0xEBD4B7, cozyFact: "Spinosaurus loved quiet riverbanks, wading smoothly through calm water like a giant heron."),
        CreatureSpecies(id: "pre_plesiosaur", name: "Lagoon Plesiosaur", biome: .prehistoric, rarity: .uncommon, zone: .ground, archetype: .plesiosaur, scale: 1.06, primaryHex: 0x4D8496, secondaryHex: 0xA9D6E5, accentHex: 0x264754, cozyFact: "With four broad flippers, Plesiosaurs glided through warm shallow seas like underwater sea turtles."),
        CreatureSpecies(id: "pre_trex", name: "Sleepy Tyrannosaurus", biome: .prehistoric, rarity: .rare, zone: .ground, archetype: .tyrannosaurus, scale: 1.30, primaryHex: 0x7D6A54, secondaryHex: 0xB89F7D, accentHex: 0x3D3226, cozyFact: "Even the mighty T. rex needed long, peaceful afternoon naps in the warm Cretaceous sun."),
        CreatureSpecies(id: "pre_quetzal", name: "Giant Quetzalcoatlus", biome: .prehistoric, rarity: .rare, zone: .skyOrCanopy, archetype: .quetzalcoatlus, scale: 1.32, primaryHex: 0x8F759E, secondaryHex: 0xF0C987, accentHex: 0xFAF0DC, cozyFact: "As tall as a giraffe on the ground, Quetzalcoatlus soared silently across prehistoric sunset skies.")
    ]

    // 6. Mythical Realm (12)
    static let mythicalSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "myt_unicorn", name: "Starlight Unicorn", biome: .mythicalRealm, rarity: .common, zone: .ground, archetype: .unicorn, scale: 1.06, primaryHex: 0xFAF7FF, secondaryHex: 0xD9B3FF, accentHex: 0xFFD970, cozyFact: "Legend says shy unicorns only step into clearings where voices are gentle and kind."),
        CreatureSpecies(id: "myt_sprite", name: "Lantern Moon Sprite", biome: .mythicalRealm, rarity: .common, zone: .skyOrCanopy, archetype: .moonSprite, scale: 0.76, primaryHex: 0xFFEAA6, secondaryHex: 0xA8F0FF, accentHex: 0xFFFFFF, cozyFact: "Tiny moon sprites drift from flower to flower lighting soft bedtime lanterns at dusk."),
        CreatureSpecies(id: "myt_jackalope", name: "Antlered Jackalope", biome: .mythicalRealm, rarity: .common, zone: .ground, archetype: .jackalope, scale: 0.84, primaryHex: 0xC4A48C, secondaryHex: 0xFAF3EB, accentHex: 0xE6C27A, cozyFact: "Shy campfire folklore tells of gentle jackalopes snoozing beneath sagebrush under starry skies."),
        CreatureSpecies(id: "myt_griffin", name: "Fledgling Griffin", biome: .mythicalRealm, rarity: .common, zone: .ground, archetype: .griffin, scale: 0.98, primaryHex: 0xD99B4E, secondaryHex: 0xFAF0DC, accentHex: 0x8C5828, cozyFact: "Half lion and half eagle, young griffins preen their golden feathers before curling up to nap."),
        CreatureSpecies(id: "myt_salamander", name: "Crystal Salamander", biome: .mythicalRealm, rarity: .common, zone: .ground, archetype: .crystalSalamander, scale: 0.80, primaryHex: 0x62D9C8, secondaryHex: 0xC499FF, accentHex: 0xFFF5BA, cozyFact: "The gems along a crystal salamander's back glow softly in rhythm with quiet breathing."),
        CreatureSpecies(id: "myt_kitsune", name: "Cloud Kitsune", biome: .mythicalRealm, rarity: .common, zone: .ground, archetype: .kitsune, scale: 0.96, primaryHex: 0xF7EDE2, secondaryHex: 0xFF9678, accentHex: 0xFFE28A, cozyFact: "Wise multi-tailed kitsune foxes curl all their fluffy tails around themselves like a cloud pillow."),
        CreatureSpecies(id: "myt_pegasus", name: "Winged Pegasus", biome: .mythicalRealm, rarity: .uncommon, zone: .skyOrCanopy, archetype: .pegasus, scale: 1.16, primaryHex: 0xF2F6FF, secondaryHex: 0xB8D4FF, accentHex: 0xFFE394, cozyFact: "Pegasus glides silently from cloud bank to cloud bank high above twilight valleys."),
        CreatureSpecies(id: "myt_hippocamp", name: "Pearl Hippocamp", biome: .mythicalRealm, rarity: .uncommon, zone: .ground, archetype: .hippocamp, scale: 1.04, primaryHex: 0x6ECAD9, secondaryHex: 0xD9F7FF, accentHex: 0xF7B3DA, cozyFact: "With a horse's mane and a shimmering mermaid tail, hippocamps rest in mirror-still lagoons."),
        CreatureSpecies(id: "myt_kirin", name: "Moonlight Kirin", biome: .mythicalRealm, rarity: .uncommon, zone: .midWater, archetype: .kirin, scale: 1.14, primaryHex: 0x9AD9C9, secondaryHex: 0xFFE08C, accentHex: 0xFAF7FF, cozyFact: "Gentle Kirin walk so lightly they don't bend a single blade of grass beneath their hooves."),
        CreatureSpecies(id: "myt_yeti", name: "Fluffy Yeti Cub", biome: .mythicalRealm, rarity: .uncommon, zone: .ground, archetype: .yetiCub, scale: 1.02, primaryHex: 0xF2F7FA, secondaryHex: 0x8CC2E6, accentHex: 0x304254, cozyFact: "Shy mountain yeti cubs love quiet snowy evenings and hum soft windy lullabies."),
        CreatureSpecies(id: "myt_phoenix", name: "Radiant Phoenix", biome: .mythicalRealm, rarity: .rare, zone: .skyOrCanopy, archetype: .phoenix, scale: 1.26, primaryHex: 0xFF7B3D, secondaryHex: 0xFFD452, accentHex: 0xFFF7D6, cozyFact: "A phoenix's warm golden tail feathers shimmer quietly like cozy hearth embers."),
        CreatureSpecies(id: "myt_dragon", name: "Slumbering Star Dragon", biome: .mythicalRealm, rarity: .rare, zone: .midWater, archetype: .starDragon, scale: 1.34, primaryHex: 0x6E5CC2, secondaryHex: 0xB59EFF, accentHex: 0xFFE38F, cozyFact: "Friendly star dragons curl around glowing moonstones and breathe tiny sparkles while they dream.")
    ]

    // 7. Christmas Village (12)
    static let christmasSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "xms_snowman", name: "Jolly Snowman", biome: .christmasTheme, rarity: .common, zone: .ground, archetype: .snowman, scale: 0.96, primaryHex: 0xFFFFFF, secondaryHex: 0xE04848, accentHex: 0xF28C28, cozyFact: "With a carrot nose and a snug knit scarf, this snowman waves whenever the snow falls softly."),
        CreatureSpecies(id: "xms_gingerbread", name: "Gingerbread Friend", biome: .christmasTheme, rarity: .common, zone: .ground, archetype: .gingerbread, scale: 0.80, primaryHex: 0xBA7338, secondaryHex: 0xFFFDF9, accentHex: 0xE04F4F, cozyFact: "Fresh from a warm holiday kitchen, shy gingerbread friends tiptoe out when the house is peaceful."),
        CreatureSpecies(id: "xms_penguin", name: "Scarf Penguin", biome: .christmasTheme, rarity: .common, zone: .ground, archetype: .scarfPenguin, scale: 0.82, primaryHex: 0x262E3D, secondaryHex: 0xF7FAFC, accentHex: 0xE04848, cozyFact: "Huddled in cozy winter scarves, little penguins waddle quietly across squeaky fresh snow."),
        CreatureSpecies(id: "xms_elf", name: "Lantern Workshop Elf", biome: .christmasTheme, rarity: .common, zone: .ground, archetype: .holidayElf, scale: 0.84, primaryHex: 0x2E8B57, secondaryHex: 0xF7D7BA, accentHex: 0xE04848, cozyFact: "Toyshop elves tiptoe softly in curled felt shoes so their tiny jingle bells barely chime."),
        CreatureSpecies(id: "xms_cardinal", name: "Winter Cardinal", biome: .christmasTheme, rarity: .common, zone: .skyOrCanopy, archetype: .winterCardinal, scale: 0.74, primaryHex: 0xD9383A, secondaryHex: 0x8C1D20, accentHex: 0xF5A623, cozyFact: "Bright red cardinals fluff up their feathers like warm down jackets on snowy December afternoons."),
        CreatureSpecies(id: "xms_bunny", name: "Snowdrift Bunny", biome: .christmasTheme, rarity: .common, zone: .ground, archetype: .arcticBunny, scale: 0.82, primaryHex: 0xF7FBFF, secondaryHex: 0xF2C2CB, accentHex: 0x2B303A, cozyFact: "In winter, snowshoe bunnies wear pure white coats that match fresh holiday snowdrifts."),
        CreatureSpecies(id: "xms_reindeer", name: "Jingle Reindeer", biome: .christmasTheme, rarity: .uncommon, zone: .ground, archetype: .reindeer, scale: 1.10, primaryHex: 0x9C6B49, secondaryHex: 0xE8D2B5, accentHex: 0xD94141, cozyFact: "Reindeer hooves have soft spongy pads that help them walk quietly across crisp Arctic snow."),
        CreatureSpecies(id: "xms_polarbear", name: "Cozy Polar Bear", biome: .christmasTheme, rarity: .uncommon, zone: .ground, archetype: .polarBear, scale: 1.18, primaryHex: 0xF5F8FC, secondaryHex: 0x3B8C66, accentHex: 0xE04848, cozyFact: "Wrapped in a festive green-and-red scarf, this gentle polar bear loves peaceful winter nights."),
        CreatureSpecies(id: "xms_nutcracker", name: "Wooden Nutcracker", biome: .christmasTheme, rarity: .uncommon, zone: .ground, archetype: .nutcracker, scale: 1.00, primaryHex: 0xC93838, secondaryHex: 0x24344D, accentHex: 0xF2C94C, cozyFact: "Classic wooden nutcrackers stand quiet guard beside twinkling holiday trees on Christmas Eve."),
        CreatureSpecies(id: "xms_snowyowl", name: "Aurora Snowy Owl", biome: .christmasTheme, rarity: .uncommon, zone: .skyOrCanopy, archetype: .snowyOwl, scale: 0.96, primaryHex: 0xFAFDFE, secondaryHex: 0x8A99AD, accentHex: 0xF2C12E, cozyFact: "Snowy owls glide silently beneath northern lights on soft white-feathered wings."),
        CreatureSpecies(id: "xms_rudolph", name: "Red-Nosed Reindeer", biome: .christmasTheme, rarity: .rare, zone: .ground, archetype: .redNoseReindeer, scale: 1.16, primaryHex: 0xA8744F, secondaryHex: 0xF5DEC2, accentHex: 0xFF3B3B, cozyFact: "His warm glowing nose lights a gentle path through misty winter skies when everyone is tucked in."),
        CreatureSpecies(id: "xms_sleigh", name: "Santa's Starlight Sleigh", biome: .christmasTheme, rarity: .rare, zone: .skyOrCanopy, archetype: .santaSleigh, scale: 1.34, primaryHex: 0xC92A2A, secondaryHex: 0xF2C94C, accentHex: 0xFAF7F2, cozyFact: "You only spot the starlight sleigh gliding overhead when the whole house is hushed and peaceful!")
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
