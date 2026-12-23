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
    case ground      // Lower meadow / savanna grass / seabed / snowdrift / city lawn
    case midWater    // Mid-height swim / tall giraffe / brachiosaurus / robot / tree branch
    case skyOrCanopy // Upper canopy / soaring bird / broomstick / Charizard / Supa Copter
}

// MARK: - Creature Visual Archetype (156 Distinct Archetypes across 13 Biomes)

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

    // 8. Halloween Hollow (12)
    case jackOLantern, friendlyGhost, blackCat, fruitBat, candyCorn, wizardToad
    case scarecrow, mummyPup, witchOwl, friendlySkeleton
    case pumpkinSteed, moonWitch

    // 9. Thanksgiving Harvest (12)
    case acornSquirrel, harvestGourd, orchardHedgehog, pheasant, barnMouse, woodchuck
    case turkey, autumnFox, harvestStag, pumpkinPie
    case cornucopia, paradeTurkey

    // 10. Pokémon Meadow (12)
    case pikachu, eevee, bulbasaur, charmander, squirtle, jigglypuff
    case snorlax, gengar, togepi, lapras
    case charizard, mew

    // 11. Dog Man Patrol (12)
    case dogManHero, lilPetey, eightyHD, chief, zuzu, reporter
    case petey, barkKnight, catKid, lightningDude
    case flippy, supaCopter

    // 12. Moana Lagoon (12)
    case moanaHero, puaPig, heiheiRooster, simeaSister, kakamora, motunuiTurtle
    case mauiDemigod, oceanWave, voyagerCanoe, tamatoaCrab
    case spiritManta, teFiti

    // 13. Cat Kid Comic Club (12)
    case mollyTadpole, naomiFrog, melvinFrog, poppyFrog, starlaFrog, kipFrog
    case catKidPresident, flippyDad, monsterCheese, frogzilla
    case fluffyCloud, mechaMolly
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
    case spookyCobwebFog      // Halloween Hollow: eerie green-violet cauldron mist
    case autumnGust           // Thanksgiving Harvest: blustery amber wind & swirling leaves
    case tallGrassRustle      // Pokémon Meadow: crackling electric static & rustling leaves
    case comicChaosCloud      // Dog Man Patrol: swirling cartoon dust clouds
    case tropicalSquall       // Moana Lagoon: blowing ocean sea-spray squall
    case paperAirplaneStorm   // Cat Kid Comic Club: swirling comic pages & paper airplanes
}

// MARK: - Thirteen Polished Biomes

enum BiomeType: String, Codable, CaseIterable, Identifiable {
    case savanna = "savanna"
    case coralReef = "coralReef"
    case woodlandForest = "woodlandForest"
    case deepSpace = "deepSpace"
    case prehistoric = "prehistoric"
    case mythicalRealm = "mythicalRealm"
    case christmasTheme = "christmasTheme"
    case halloween = "halloween"
    case thanksgiving = "thanksgiving"
    case pokemon = "pokemon"
    case dogMan = "dogMan"
    case moana = "moana"
    case catKidClub = "catKidClub"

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
        case .halloween: return "Halloween Hollow"
        case .thanksgiving: return "Thanksgiving Harvest"
        case .pokemon: return "Pokémon Meadow"
        case .dogMan: return "Dog Man Patrol"
        case .moana: return "Moana Lagoon"
        case .catKidClub: return "Cat Kid Comic Club"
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
        case .halloween: return "Friendly ghosts, pumpkins & witch cats by moonlight"
        case .thanksgiving: return "Turkeys, pumpkins, acorns & falling autumn leaves"
        case .pokemon: return "Pikachu, Eevee, Snorlax & shy pocket monsters"
        case .dogMan: return "Dog Man, Li'l Petey, 80-HD & the Supa Buddies"
        case .moana: return "Moana, Maui, Pua, Heihei & spirit manta rays"
        case .catKidClub: return "Cat Kid, Molly, Flippy & baby frogs making comics"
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
        case .halloween: return "moon.stars.fill"
        case .thanksgiving: return "carrot.fill"
        case .pokemon: return "bolt.circle.fill"
        case .dogMan: return "shield.lefthalf.filled"
        case .moana: return "sailboat.fill"
        case .catKidClub: return "paintbrush.pointed.fill"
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
        case .halloween: return .spookyCobwebFog
        case .thanksgiving: return .autumnGust
        case .pokemon: return .tallGrassRustle
        case .dogMan: return .comicChaosCloud
        case .moana: return .tropicalSquall
        case .catKidClub: return .paperAirplaneStorm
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
        case .halloween: return "Spooky cauldron mist crept into the hollow… whisper softly so friendly ghosts stay!"
        case .thanksgiving: return "A blustery autumn gust swirled the leaves… calm voices keep the harvest cozy."
        case .pokemon: return "The tall grass is rustling too loudly… stay quiet like a trainer so Pokémon appear!"
        case .dogMan: return "A loud comic ruckus stirred up dust… keep the city calm for Dog Man & Li'l Petey!"
        case .moana: return "An ocean squall splashed across the lagoon… calm the breeze so Moana & Pua return!"
        case .catKidClub: return "Comic pages are flying everywhere… whisper softly so Cat Kid & the baby frogs can draw!"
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
        case .halloween: return Color(hex: 0x1E1236)
        case .thanksgiving: return Color(hex: 0xC4652D)
        case .pokemon: return Color(hex: 0x348CE8)
        case .dogMan: return Color(hex: 0x2876F0)
        case .moana: return Color(hex: 0x0E84B8)
        case .catKidClub: return Color(hex: 0x4BA8E8)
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
        case .halloween: return Color(hex: 0x7A3E68)
        case .thanksgiving: return Color(hex: 0xF7D488)
        case .pokemon: return Color(hex: 0xBDE8FA)
        case .dogMan: return Color(hex: 0x8ED2FF)
        case .moana: return Color(hex: 0x8CF0E8)
        case .catKidClub: return Color(hex: 0xFFF3C4)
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
        case .halloween: return Color(hex: 0x262136)
        case .thanksgiving: return Color(hex: 0x7D552E)
        case .pokemon: return Color(hex: 0x56B559)
        case .dogMan: return Color(hex: 0x56A649)
        case .moana: return Color(hex: 0xEAD096)
        case .catKidClub: return Color(hex: 0x66B554)
        }
    }

    var species: [CreatureSpecies] {
        BiomeCatalog.species(for: self)
    }
}

// MARK: - Complete 156-Creature Catalog (12 per Biome across 13 Biomes)

enum BiomeCatalog {
    static let allSpecies: [CreatureSpecies] =
        savannaSpecies + reefSpecies + forestSpecies + spaceSpecies +
        prehistoricSpecies + mythicalSpecies + christmasSpecies +
        halloweenSpecies + thanksgivingSpecies + pokemonSpecies +
        dogManSpecies + moanaSpecies + catKidClubSpecies

    static func species(for biome: BiomeType) -> [CreatureSpecies] {
        switch biome {
        case .savanna: return savannaSpecies
        case .coralReef: return reefSpecies
        case .woodlandForest: return forestSpecies
        case .deepSpace: return spaceSpecies
        case .prehistoric: return prehistoricSpecies
        case .mythicalRealm: return mythicalSpecies
        case .christmasTheme: return christmasSpecies
        case .halloween: return halloweenSpecies
        case .thanksgiving: return thanksgivingSpecies
        case .pokemon: return pokemonSpecies
        case .dogMan: return dogManSpecies
        case .moana: return moanaSpecies
        case .catKidClub: return catKidClubSpecies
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

    // 8. Halloween Hollow (12)
    static let halloweenSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "hal_pumpkin", name: "Smiling Jack-o'-Lantern", biome: .halloween, rarity: .common, zone: .ground, archetype: .jackOLantern, scale: 0.88, primaryHex: 0xF27924, secondaryHex: 0xFFF394, accentHex: 0x3D7A3A, cozyFact: "Friendly jack-o'-lanterns glow warmest on crisp October nights when trick-or-treaters whisper."),
        CreatureSpecies(id: "hal_ghost", name: "Shy Sheet Ghost", biome: .halloween, rarity: .common, zone: .midWater, archetype: .friendlyGhost, scale: 0.90, primaryHex: 0xF5F8FF, secondaryHex: 0xD6E4FF, accentHex: 0x22202E, cozyFact: "This bashful little ghost floats silently out from behind tombstones whenever the room is calm."),
        CreatureSpecies(id: "hal_cat", name: "Witch's Midnight Cat", biome: .halloween, rarity: .common, zone: .ground, archetype: .blackCat, scale: 0.88, primaryHex: 0x23202E, secondaryHex: 0x7E4BC4, accentHex: 0x7CF29C, cozyFact: "Wearing a tiny crooked witch hat, midnight cats purr softly by the hearth after moonlight strolls."),
        CreatureSpecies(id: "hal_bat", name: "Velvet Fruit Bat", biome: .halloween, rarity: .common, zone: .skyOrCanopy, archetype: .fruitBat, scale: 0.82, primaryHex: 0x4E3869, secondaryHex: 0x7B59A3, accentHex: 0xFFD966, cozyFact: "Little fruit bats wrap their wings around themselves like cozy umbrellas when taking daytime naps."),
        CreatureSpecies(id: "hal_candycorn", name: "Candy Corn Sprite", biome: .halloween, rarity: .common, zone: .ground, archetype: .candyCorn, scale: 0.76, primaryHex: 0xFF8826, secondaryHex: 0xFFD93B, accentHex: 0xFFFFFF, cozyFact: "Sweet candy corn sprites hop quietly out of treat bowls when nobody is making a racket."),
        CreatureSpecies(id: "hal_toad", name: "Wizard Toad", biome: .halloween, rarity: .common, zone: .ground, archetype: .wizardToad, scale: 0.78, primaryHex: 0x5BA358, secondaryHex: 0x6B42B8, accentHex: 0xF5D442, cozyFact: "Perched beside warm bubbling cauldrons, wizard toads blink slowly and practice silent spells."),
        CreatureSpecies(id: "hal_scarecrow", name: "Patchwork Scarecrow", biome: .halloween, rarity: .uncommon, zone: .ground, archetype: .scarecrow, scale: 1.08, primaryHex: 0xD99E5B, secondaryHex: 0x52739E, accentHex: 0x7A4B2A, cozyFact: "Stuffed with sweet autumn hay, this friendly scarecrow loves peaceful moonlit pumpkin patches."),
        CreatureSpecies(id: "hal_mummypup", name: "Cozy Mummy Pup", biome: .halloween, rarity: .uncommon, zone: .ground, archetype: .mummyPup, scale: 0.90, primaryHex: 0xF2EAD9, secondaryHex: 0xC9BEA8, accentHex: 0xE05A47, cozyFact: "Wrapped in soft linen ribbons, this playful puppy wags its tail whenever the hollow stays quiet."),
        CreatureSpecies(id: "hal_owl", name: "Spellbook Owlet", biome: .halloween, rarity: .uncommon, zone: .skyOrCanopy, archetype: .witchOwl, scale: 0.94, primaryHex: 0x8F6D54, secondaryHex: 0x6E3FA3, accentHex: 0xF5C84C, cozyFact: "Spellbook owlets snooze atop dusty library shelves and glide without a single feather rustle."),
        CreatureSpecies(id: "hal_skeleton", name: "Bowtie Skeleton", biome: .halloween, rarity: .uncommon, zone: .ground, archetype: .friendlySkeleton, scale: 1.02, primaryHex: 0xFAF7F0, secondaryHex: 0xD8D2C5, accentHex: 0xE04848, cozyFact: "Polite and dapper in his red bowtie, he tiptoes carefully so his bones never rattle or clack."),
        CreatureSpecies(id: "hal_rider", name: "Lantern Pumpkin Steed", biome: .halloween, rarity: .rare, zone: .ground, archetype: .pumpkinSteed, scale: 1.24, primaryHex: 0x322C47, secondaryHex: 0xF58025, accentHex: 0xFFF08A, cozyFact: "Holding a glowing pumpkin lantern high, this shy midnight steed only trots through hushed hollows."),
        CreatureSpecies(id: "hal_witch", name: "Moonlight Broom Glider", biome: .halloween, rarity: .rare, zone: .skyOrCanopy, archetype: .moonWitch, scale: 1.28, primaryHex: 0x5E3894, secondaryHex: 0xC99846, accentHex: 0xFFE885, cozyFact: "High across the harvest moon, a friendly witch and her kitten soar silently through starry skies.")
    ]

    // 9. Thanksgiving Harvest (12)
    static let thanksgivingSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "thx_squirrel", name: "Acorn Squirrel", biome: .thanksgiving, rarity: .common, zone: .ground, archetype: .acornSquirrel, scale: 0.80, primaryHex: 0xB86F39, secondaryHex: 0x7A4621, accentHex: 0xF2D4AD, cozyFact: "Busy autumn squirrels tuck hundreds of shiny oak acorns away for cozy November snacks."),
        CreatureSpecies(id: "thx_gourd", name: "Heirloom Pumpkin Duo", biome: .thanksgiving, rarity: .common, zone: .ground, archetype: .harvestGourd, scale: 0.84, primaryHex: 0xE87A2E, secondaryHex: 0xF5DEC0, accentHex: 0x4A7838, cozyFact: "Ripened on crisp autumn vines, harvest pumpkins bask peacefully in golden afternoon sunshine."),
        CreatureSpecies(id: "thx_hedgehog", name: "Orchard Apple Hedgehog", biome: .thanksgiving, rarity: .common, zone: .ground, archetype: .orchardHedgehog, scale: 0.78, primaryHex: 0x876246, secondaryHex: 0xE3C6A4, accentHex: 0xD9383A, cozyFact: "This little orchard visitor trots home through crunchy leaves carrying a sweet red apple."),
        CreatureSpecies(id: "thx_pheasant", name: "Golden Ring Pheasant", biome: .thanksgiving, rarity: .common, zone: .ground, archetype: .pheasant, scale: 0.94, primaryHex: 0xC96D32, secondaryHex: 0x386B58, accentHex: 0xF5D061, cozyFact: "Copper-feathered pheasants step quietly between golden wheat sheaves at sunset."),
        CreatureSpecies(id: "thx_mouse", name: "Harvest Wheat Mouse", biome: .thanksgiving, rarity: .common, zone: .ground, archetype: .barnMouse, scale: 0.72, primaryHex: 0xA68E7B, secondaryHex: 0xF5D378, accentHex: 0xF2B8C0, cozyFact: "Snug inside the red barn loft, tiny field mice weave warm nests from sweet golden straw."),
        CreatureSpecies(id: "thx_woodchuck", name: "Meadow Woodchuck", biome: .thanksgiving, rarity: .common, zone: .ground, archetype: .woodchuck, scale: 0.86, primaryHex: 0x7D583B, secondaryHex: 0xC49A76, accentHex: 0x2B1E14, cozyFact: "Plump autumn woodchucks peek calmly beside hay bales before settling in for long winter snoozes."),
        CreatureSpecies(id: "thx_turkey", name: "Plumed Tom Turkey", biome: .thanksgiving, rarity: .uncommon, zone: .ground, archetype: .turkey, scale: 1.12, primaryHex: 0x6E4730, secondaryHex: 0xD96B27, accentHex: 0xE03E3E, cozyFact: "When relaxed and proud, wild turkeys fan out bronze and amber tail feathers like a sunset wheel."),
        CreatureSpecies(id: "thx_fox", name: "Cranberry Russet Fox", biome: .thanksgiving, rarity: .uncommon, zone: .ground, archetype: .autumnFox, scale: 0.98, primaryHex: 0xC95227, secondaryHex: 0xFAF0E4, accentHex: 0x2E221D, cozyFact: "His russet coat matches falling maple leaves so closely he blends right into the quiet orchard."),
        CreatureSpecies(id: "thx_stag", name: "Orchard Harvest Buck", biome: .thanksgiving, rarity: .uncommon, zone: .midWater, archetype: .harvestStag, scale: 1.16, primaryHex: 0xA87648, secondaryHex: 0xE6CCA8, accentHex: 0xFAF2E6, cozyFact: "At twilight, shy orchard deer tiptoe out to nibble fallen sweet cider apples."),
        CreatureSpecies(id: "thx_pie", name: "Warm Pumpkin Pie", biome: .thanksgiving, rarity: .uncommon, zone: .ground, archetype: .pumpkinPie, scale: 0.84, primaryHex: 0xD46B28, secondaryHex: 0xE8C28E, accentHex: 0xFFFFFF, cozyFact: "Topped with a cloud of whipped cream and cinnamon, nothing says cozy family quiet time like pie!"),
        CreatureSpecies(id: "thx_cornucopia", name: "Golden Cornucopia", biome: .thanksgiving, rarity: .rare, zone: .ground, archetype: .cornucopia, scale: 1.22, primaryHex: 0xC9964C, secondaryHex: 0xE8752A, accentHex: 0xD9383A, cozyFact: "The woven horn of plenty overflows with autumn gratitude, ruby apples, and golden gourds."),
        CreatureSpecies(id: "thx_parade", name: "Grand Parade Gobbler", biome: .thanksgiving, rarity: .rare, zone: .ground, archetype: .paradeTurkey, scale: 1.28, primaryHex: 0x7A4928, secondaryHex: 0xF5B335, accentHex: 0x2B2830, cozyFact: "Tipping his festive buckle hat, the Grand Gobbler only struts out for the calmest Thanksgiving crews!")
    ]

    // 10. Pokémon Meadow (12)
    static let pokemonSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "pkm_pikachu", name: "Pikachu", biome: .pokemon, rarity: .common, zone: .ground, archetype: .pikachu, scale: 0.88, primaryHex: 0xFAD637, secondaryHex: 0x242220, accentHex: 0xE84848, cozyFact: "Pikachu stores gentle static in its rosy cheeks and naps peacefully in sunny forest clearings."),
        CreatureSpecies(id: "pkm_eevee", name: "Eevee", biome: .pokemon, rarity: .common, zone: .ground, archetype: .eevee, scale: 0.86, primaryHex: 0xBA7E48, secondaryHex: 0xF7EAD2, accentHex: 0x3B281A, cozyFact: "Fluffy-ruffed Eevee loves calm trainers and curls its cream-tipped tail around its paws to snooze."),
        CreatureSpecies(id: "pkm_bulbasaur", name: "Bulbasaur", biome: .pokemon, rarity: .common, zone: .ground, archetype: .bulbasaur, scale: 0.88, primaryHex: 0x62C4B0, secondaryHex: 0x4EA35A, accentHex: 0xD94854, cozyFact: "Soaking up quiet afternoon sunbeams makes the green plant bulb on Bulbasaur's back grow."),
        CreatureSpecies(id: "pkm_charmander", name: "Charmander", biome: .pokemon, rarity: .common, zone: .ground, archetype: .charmander, scale: 0.88, primaryHex: 0xF28033, secondaryHex: 0xFCE6B8, accentHex: 0xFFD43B, cozyFact: "When Charmander feels peaceful and safe, the little warm flame on its tail flickers like a candle."),
        CreatureSpecies(id: "pkm_squirtle", name: "Squirtle", biome: .pokemon, rarity: .common, zone: .ground, archetype: .squirtle, scale: 0.86, primaryHex: 0x6BC4E8, secondaryHex: 0xA86E44, accentHex: 0xFCE8B8, cozyFact: "Shy Squirtle tucks into its smooth shell whenever it gets noisy and peeks out when calm returns."),
        CreatureSpecies(id: "pkm_jigglypuff", name: "Jigglypuff", biome: .pokemon, rarity: .common, zone: .ground, archetype: .jigglypuff, scale: 0.82, primaryHex: 0xF7B2D2, secondaryHex: 0x4AA8B8, accentHex: 0xFFFFFF, cozyFact: "Jigglypuff hums the sweetest, sleepiest bedtime lullabies when everyone settles down quietly."),
        CreatureSpecies(id: "pkm_snorlax", name: "Snorlax", biome: .pokemon, rarity: .uncommon, zone: .ground, archetype: .snorlax, scale: 1.24, primaryHex: 0x35697A, secondaryHex: 0xF5EAD4, accentHex: 0x242428, cozyFact: "The ultimate quiet-time champion—Snorlax happily snoozes through sunny afternoons on full tummies."),
        CreatureSpecies(id: "pkm_gengar", name: "Gengar", biome: .pokemon, rarity: .uncommon, zone: .ground, archetype: .gengar, scale: 1.00, primaryHex: 0x6D529E, secondaryHex: 0xFFFFFF, accentHex: 0xE03E52, cozyFact: "Playful Gengar hides inside cool room shadows and pops out with a friendly grin when it's hushed."),
        CreatureSpecies(id: "pkm_togepi", name: "Togepi", biome: .pokemon, rarity: .uncommon, zone: .ground, archetype: .togepi, scale: 0.76, primaryHex: 0xFAF6E8, secondaryHex: 0xF5E0A6, accentHex: 0xE04B4B, cozyFact: "Togepi stores peaceful happiness inside its patterned shell to share with kind, gentle families."),
        CreatureSpecies(id: "pkm_lapras", name: "Lapras", biome: .pokemon, rarity: .uncommon, zone: .midWater, archetype: .lapras, scale: 1.14, primaryHex: 0x57A8D9, secondaryHex: 0x8F949E, accentHex: 0xFAF2D9, cozyFact: "Gentle Lapras glides smoothly across calm meadow ponds humming tranquil evening melodies."),
        CreatureSpecies(id: "pkm_charizard", name: "Charizard", biome: .pokemon, rarity: .rare, zone: .skyOrCanopy, archetype: .charizard, scale: 1.32, primaryHex: 0xF07D30, secondaryHex: 0x2E8C8A, accentHex: 0xFFD94A, cozyFact: "Soaring high above quiet meadows, noble Charizard circles peacefully on warm golden updrafts."),
        CreatureSpecies(id: "pkm_mew", name: "Mythical Mew", biome: .pokemon, rarity: .rare, zone: .skyOrCanopy, archetype: .mew, scale: 0.96, primaryHex: 0xF7B8D8, secondaryHex: 0x7CC4F5, accentHex: 0xFFFFFF, cozyFact: "Ultra-shy Mew only reveals itself floating in rosy bubbles to trainers with the calmest hearts!")
    ]

    // 11. Dog Man Patrol (12)
    static let dogManSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "dgm_dogman", name: "Dog Man", biome: .dogMan, rarity: .common, zone: .ground, archetype: .dogManHero, scale: 1.04, primaryHex: 0xD99B52, secondaryHex: 0x2B72C7, accentHex: 0xFFD43B, cozyFact: "Part dog, part policeman, and all hero—Dog Man patrols quietly with his stitched collar and police badge!"),
        CreatureSpecies(id: "dgm_lilpetey", name: "Li'l Petey", biome: .dogMan, rarity: .common, zone: .ground, archetype: .lilPetey, scale: 0.78, primaryHex: 0xF79433, secondaryHex: 0x1A1615, accentHex: 0xF598A8, cozyFact: "Kindhearted Li'l Petey loves drawing comic books, writing haikus, and cheering on quiet readers!"),
        CreatureSpecies(id: "dgm_80hd", name: "80-HD", biome: .dogMan, rarity: .common, zone: .ground, archetype: .eightyHD, scale: 1.08, primaryHex: 0xF5F7FA, secondaryHex: 0xF28029, accentHex: 0xBFEFFF, cozyFact: "Flip-flop-wearing, sphere-bodied robot buddy 80-HD communicates through gentle drawings and creativity."),
        CreatureSpecies(id: "dgm_chief", name: "Chief", biome: .dogMan, rarity: .common, zone: .ground, archetype: .chief, scale: 0.98, primaryHex: 0x2B72C7, secondaryHex: 0x7A4B31, accentHex: 0xFFD43B, cozyFact: "Nothing makes Chief happier than a peaceful, quiet precinct where nobody is chewing on his office sofa!"),
        CreatureSpecies(id: "dgm_zuzu", name: "Zuzu", biome: .dogMan, rarity: .common, zone: .ground, archetype: .zuzu, scale: 0.80, primaryHex: 0xC8CED8, secondaryHex: 0xF4F6FA, accentHex: 0x1A1615, cozyFact: "Sarah Hatoff's fluffy gray poodle Zuzu trots softly across the park lawn whenever the neighborhood is calm."),
        CreatureSpecies(id: "dgm_sarah", name: "Sarah Hatoff", biome: .dogMan, rarity: .common, zone: .ground, archetype: .reporter, scale: 0.96, primaryHex: 0xE85338, secondaryHex: 0xFAD8C0, accentHex: 0x9E3B24, cozyFact: "With her trusty lavender purse and mic, Sarah Hatoff reports live in a whisper during quiet reading hour!"),
        CreatureSpecies(id: "dgm_petey", name: "Petey the Cat", biome: .dogMan, rarity: .uncommon, zone: .ground, archetype: .petey, scale: 1.08, primaryHex: 0xF28524, secondaryHex: 0x1A1615, accentHex: 0xFFFFFF, cozyFact: "Tall ginger tabby Petey—flat-tipped tail and all—secretly loves quiet time building inventions with Li'l Petey."),
        CreatureSpecies(id: "dgm_barkknight", name: "The Bark Knight", biome: .dogMan, rarity: .uncommon, zone: .ground, archetype: .barkKnight, scale: 1.10, primaryHex: 0xD99B52, secondaryHex: 0x1D3F8A, accentHex: 0x2898A8, cozyFact: "In his dark-blue bat cape and teal dog-bone suit, the Bark Knight keeps silent watch over Supa City!"),
        CreatureSpecies(id: "dgm_catkid", name: "Cat Kid", biome: .dogMan, rarity: .uncommon, zone: .ground, archetype: .catKid, scale: 0.84, primaryHex: 0xF79433, secondaryHex: 0xE03131, accentHex: 0x1A1615, cozyFact: "With his red cape, domino mask, and steel claws, Cat Kid leads the Comic Club during quiet drawing time!"),
        CreatureSpecies(id: "dgm_lightning", name: "Lightning Dude (80-HD)", biome: .dogMan, rarity: .uncommon, zone: .midWater, archetype: .lightningDude, scale: 1.14, primaryHex: 0xF5F7FA, secondaryHex: 0xF28029, accentHex: 0xE03131, cozyFact: "Wearing Li'l Petey's handmade Flip-O-Rama paper mask, Lightning Dude hovers silently over calm rooms."),
        CreatureSpecies(id: "dgm_flippy", name: "Flippy the Bionic Fish", biome: .dogMan, rarity: .rare, zone: .skyOrCanopy, archetype: .flippy, scale: 1.04, primaryHex: 0x9E6BC9, secondaryHex: 0xB8C6D4, accentHex: 0x5EC8E8, cozyFact: "Thanks to Li'l Petey's kind comics, cybernetic Flippy uses his floating mind-powers for peaceful good deeds!"),
        CreatureSpecies(id: "dgm_copter", name: "Supa Doghouse Copter", biome: .dogMan, rarity: .rare, zone: .skyOrCanopy, archetype: .supaCopter, scale: 1.32, primaryHex: 0xC97D3E, secondaryHex: 0xE03A3A, accentHex: 0xFFD43B, cozyFact: "Whirring in whisper-quiet stealth mode overhead—only the calmest Supa Buddies spot the flying Dogmobile!")
    ]

    // 12. Moana Lagoon (12)
    static let moanaSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "moa_moana", name: "Moana", biome: .moana, rarity: .common, zone: .ground, archetype: .moanaHero, scale: 1.04, primaryHex: 0xD94832, secondaryHex: 0x9C5E3C, accentHex: 0xF2DFB6, cozyFact: "With the glowing Heart of Te Fiti and her carved wayfinder oar, Moana listens quietly to the ocean breeze."),
        CreatureSpecies(id: "moa_pua", name: "Pua", biome: .moana, rarity: .common, zone: .ground, archetype: .puaPig, scale: 0.80, primaryHex: 0xF6F4F2, secondaryHex: 0x585860, accentHex: 0xF4A6B0, cozyFact: "Moana's loyal spotted piglet Pua loves cozy naps on warm Motunui sand far from crashing waves."),
        CreatureSpecies(id: "moa_heihei", name: "Heihei", biome: .moana, rarity: .common, zone: .ground, archetype: .heiheiRooster, scale: 0.80, primaryHex: 0x168572, secondaryHex: 0xE6482E, accentHex: 0xF5C332, cozyFact: "Wide-eyed rooster Heihei wanders calmly onto the beach whenever nobody startles him!"),
        CreatureSpecies(id: "moa_simea", name: "Simea", biome: .moana, rarity: .common, zone: .ground, archetype: .simeaSister, scale: 0.78, primaryHex: 0xE86F88, secondaryHex: 0x9C5E3C, accentHex: 0xF5E6C4, cozyFact: "Moana's bubbly little sister Simea waves barefoot from the shore with her shell anklet."),
        CreatureSpecies(id: "moa_kakamora", name: "Kakamora Pirate", biome: .moana, rarity: .common, zone: .ground, archetype: .kakamora, scale: 0.76, primaryHex: 0x7C4D2B, secondaryHex: 0xEAD8B8, accentHex: 0xD94832, cozyFact: "Armored in a painted coconut shell, this pint-sized Kakamora tiptoes peacefully when the sea is calm."),
        CreatureSpecies(id: "moa_turtle", name: "Baby Sea Turtle", biome: .moana, rarity: .common, zone: .ground, archetype: .motunuiTurtle, scale: 0.76, primaryHex: 0x5BA86B, secondaryHex: 0x6E4E32, accentHex: 0xA8E090, cozyFact: "Shaded beneath a green palm frond just like toddler Moana held, this tiny turtle paddles gently to sea."),
        CreatureSpecies(id: "moa_maui", name: "Maui", biome: .moana, rarity: .uncommon, zone: .ground, archetype: .mauiDemigod, scale: 1.22, primaryHex: 0x9A5B3A, secondaryHex: 0x3B7A3E, accentHex: 0xF5EDD6, cozyFact: "Resting his giant magical fishhook on his shoulder, Maui and Mini Maui enjoy a peaceful island breeze—you're welcome!"),
        CreatureSpecies(id: "moa_ocean", name: "The Ocean Spirit", biome: .moana, rarity: .uncommon, zone: .midWater, archetype: .oceanWave, scale: 1.06, primaryHex: 0x23B5D8, secondaryHex: 0xA8F5FF, accentHex: 0x4CF59B, cozyFact: "Rising as a friendly cresting wave, the sentient Ocean gently cradles the glowing green Heart of Te Fiti."),
        CreatureSpecies(id: "moa_canoe", name: "Voyaging Outrigger Canoe", biome: .moana, rarity: .uncommon, zone: .midWater, archetype: .voyagerCanoe, scale: 1.22, primaryHex: 0x8C552F, secondaryHex: 0xEFE0BE, accentHex: 0xC83E2B, cozyFact: "Its woven tan crab-claw sail carries the red spiral emblem of Motunui smoothly across glass-calm waters."),
        CreatureSpecies(id: "moa_tamatoa", name: "Tamatoa", biome: .moana, rarity: .uncommon, zone: .ground, archetype: .tamatoaCrab, scale: 1.24, primaryHex: 0x7B3FA0, secondaryHex: 0xFFD43B, accentHex: 0xE06B3A, cozyFact: "Piled high with glittering gold treasure, giant coconut crab Tamatoa sparkles quietly in the sun—so shiny!"),
        CreatureSpecies(id: "moa_talaray", name: "Spirit Manta Ray", biome: .moana, rarity: .rare, zone: .midWater, archetype: .spiritManta, scale: 1.30, primaryHex: 0x12B8D4, secondaryHex: 0x8CF9FF, accentHex: 0x0B4368, cozyFact: "Gramma Tala's glowing turquoise manta ray glides silently through calm waters trailing starry light."),
        CreatureSpecies(id: "moa_tefiti", name: "Te Fiti", biome: .moana, rarity: .rare, zone: .skyOrCanopy, archetype: .teFiti, scale: 1.32, primaryHex: 0x2FA855, secondaryHex: 0x72ED88, accentHex: 0xFF7AA8, cozyFact: "Crowned with pink island hibiscus blossoms, serene mother island Te Fiti blooms when harmony fills the room!")
    ]

    // 13. Cat Kid Comic Club (12)
    static let catKidClubSpecies: [CreatureSpecies] = [
        CreatureSpecies(id: "ckc_molly", name: "Molly the Tadpole", biome: .catKidClub, rarity: .common, zone: .midWater, archetype: .mollyTadpole, scale: 0.84, primaryHex: 0x9EE07E, secondaryHex: 0xC8F4B2, accentHex: 0xA86EE8, cozyFact: "Comic Club Vice President Molly floats a pencil with her gentle psychokinetic tadpole mind-powers!"),
        CreatureSpecies(id: "ckc_naomi", name: "Naomi", biome: .catKidClub, rarity: .common, zone: .ground, archetype: .naomiFrog, scale: 0.80, primaryHex: 0xF7D838, secondaryHex: 0xE04878, accentHex: 0xFFFFFF, cozyFact: "Ambitious yellow baby frog Naomi directs her newest comic script whenever the studio stays peaceful."),
        CreatureSpecies(id: "ckc_melvin", name: "Melvin the Frog", biome: .catKidClub, rarity: .common, zone: .ground, archetype: .melvinFrog, scale: 0.80, primaryHex: 0xF28D35, secondaryHex: 0x32C5E8, accentHex: 0xB85418, cozyFact: "Wearing his dapper cyan bowtie, freckled orange frog Melvin raises his hand politely instead of shouting!"),
        CreatureSpecies(id: "ckc_poppy", name: "Poppy", biome: .catKidClub, rarity: .common, zone: .ground, archetype: .poppyFrog, scale: 0.80, primaryHex: 0x56B4E9, secondaryHex: 0x2B76A8, accentHex: 0xFFFFFF, cozyFact: "Sweet blue freckled frog Poppy shares happy Skelopup comics that remind everyone to be themselves."),
        CreatureSpecies(id: "ckc_starla", name: "Starla", biome: .catKidClub, rarity: .common, zone: .ground, archetype: .starlaFrog, scale: 0.80, primaryHex: 0xA575E8, secondaryHex: 0x6B3FA8, accentHex: 0xF28524, cozyFact: "Left-handed purple frog Starla collects colorful autumn leaves for peaceful nature photo-comics with Summer."),
        CreatureSpecies(id: "ckc_kip", name: "Kip", biome: .catKidClub, rarity: .common, zone: .ground, archetype: .kipFrog, scale: 0.80, primaryHex: 0xE84A42, secondaryHex: 0x9E241E, accentHex: 0x5EC8E8, cozyFact: "Computer-wizard red frog Kip codes and letters digital comics quietly by Flippy's pond."),
        CreatureSpecies(id: "ckc_president", name: "Cat Kid (Club President)", biome: .catKidClub, rarity: .uncommon, zone: .ground, archetype: .catKidPresident, scale: 0.90, primaryHex: 0xF79433, secondaryHex: 0xE03131, accentHex: 0xFFD43B, cozyFact: "Holding his oversized #2 pencil, Club President Cat Kid inspires twenty-one baby frogs during quiet drawing time!"),
        CreatureSpecies(id: "ckc_flippydad", name: "Flippy (Comic Club Dad)", biome: .catKidClub, rarity: .uncommon, zone: .midWater, archetype: .flippyDad, scale: 1.04, primaryHex: 0x9E6BC9, secondaryHex: 0xB8C6D4, accentHex: 0xF7C242, cozyFact: "Adoptive frog dad Flippy brings out a warm plate of Muenster cheese sandwiches when the class works calmly."),
        CreatureSpecies(id: "ckc_cheese", name: "Monster Cheese Sandwich", biome: .catKidClub, rarity: .uncommon, zone: .ground, archetype: .monsterCheese, scale: 0.96, primaryHex: 0xD9933D, secondaryHex: 0xFFA024, accentHex: 0xFFF04D, cozyFact: "Straight out of Naomi's hit comic—eight orange cheese-spider legs, two big yellow eyes, and a goofy grin!"),
        CreatureSpecies(id: "ckc_frogzilla", name: "Frogzilla", biome: .catKidClub, rarity: .uncommon, zone: .ground, archetype: .frogzilla, scale: 1.12, primaryHex: 0x48A84C, secondaryHex: 0xC89B54, accentHex: 0xA8E68E, cozyFact: "Curly and Gilbert's cardboard-spiked kaiju Frogzilla tiptoes carefully around tiny shoebox skyscrapers!"),
        CreatureSpecies(id: "ckc_cloud", name: "Cute Fluffy Cloud", biome: .catKidClub, rarity: .rare, zone: .skyOrCanopy, archetype: .fluffyCloud, scale: 1.08, primaryHex: 0xFFFFFF, secondaryHex: 0xFFB3C6, accentHex: 0x62D4F5, cozyFact: "From Poppy's beloved comic, this rosy-cheeked fluffy cloud drifts across quiet skies trailing pastel rainbows!"),
        CreatureSpecies(id: "ckc_mechamolly", name: "Mecha Molly", biome: .catKidClub, rarity: .rare, zone: .skyOrCanopy, archetype: .mechaMolly, scale: 1.18, primaryHex: 0xF28C28, secondaryHex: 0xB8C6D4, accentHex: 0x9EE07E, cozyFact: "Piloting her repurposed orange robo-suit from its bubble dome, Mecha Molly hovers silently over calm comic creators!")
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
