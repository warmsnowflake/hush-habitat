// ============================================================================
// HushHabitat — Full-Screen Installable iPhone, iPad & Mac Web App (PWA)
// Mirrors the native SwiftUI audio engine, 11 biomes, and 132 shy visitors 1:1.
// ============================================================================

const STORAGE_SETTINGS_KEY = 'HushHabitat.PWA.Settings.v1';
const STORAGE_SPOTTED_KEY = 'HushHabitat.PWA.Spotted.v1';

const BIOMES = {
  savanna: {
    id: 'savanna',
    title: 'Golden Savanna',
    icon: '🌅',
    skyTop: '#F59F4C',
    skyBottom: '#FCE0A6',
    ground: '#C8963E',
    weatherStyle: 'dustyHarmattan',
    tooLoudMsg: 'A dusty wind is swirling… shhh so the herd feels safe.'
  },
  coralReef: {
    id: 'coralReef',
    title: 'Coral Reef',
    icon: '🐠',
    skyTop: '#1CA8C9',
    skyBottom: '#093B5A',
    ground: '#D2B07C',
    weatherStyle: 'murkySilt',
    tooLoudMsg: 'The reef water turned murky… quiet voices clear the waves.'
  },
  woodlandForest: {
    id: 'woodlandForest',
    title: 'Woodland Forest',
    icon: '🌲',
    skyTop: '#355C4B',
    skyBottom: '#88A97C',
    ground: '#2C4A34',
    weatherStyle: 'woodlandFog',
    tooLoudMsg: 'Mist rolled through the trees… whisper softly to clear the glade.'
  },
  deepSpace: {
    id: 'deepSpace',
    title: 'Deep Space',
    icon: '✨',
    skyTop: '#0B0E26',
    skyBottom: '#1D1947',
    ground: '#151336',
    weatherStyle: 'cosmicStatic',
    tooLoudMsg: 'Cosmic static is clouding the telescope… calm the room to clear the sky.'
  },
  prehistoric: {
    id: 'prehistoric',
    title: 'Prehistoric Valley',
    icon: '🦖',
    skyTop: '#3E7B70',
    skyBottom: '#E8C787',
    ground: '#4B6B3B',
    weatherStyle: 'prehistoricMist',
    tooLoudMsg: 'Steamy river mist rolled over the valley… quiet down so the dinosaurs stay.'
  },
  mythicalRealm: {
    id: 'mythicalRealm',
    title: 'Mythical Realm',
    icon: '🦄',
    skyTop: '#362266',
    skyBottom: '#D488B8',
    ground: '#315955',
    weatherStyle: 'enchantedShimmerFog',
    tooLoudMsg: 'Enchanted lavender fog veiled the realm… whisper softly so magic returns.'
  },
  christmasTheme: {
    id: 'christmasTheme',
    title: 'Christmas Village',
    icon: '🎄',
    skyTop: '#0D2240',
    skyBottom: '#265578',
    ground: '#E6F1FA',
    weatherStyle: 'christmasBlizzard',
    tooLoudMsg: 'A snowy flurry blew across the village… keep cozy and calm to clear the sky.'
  },
  halloween: {
    id: 'halloween',
    title: 'Halloween Hollow',
    icon: '🎃',
    skyTop: '#1E1236',
    skyBottom: '#7A3E68',
    ground: '#262136',
    weatherStyle: 'spookyCobwebFog',
    tooLoudMsg: 'Spooky cauldron mist crept into the hollow… whisper softly so friendly ghosts stay!'
  },
  thanksgiving: {
    id: 'thanksgiving',
    title: 'Thanksgiving Harvest',
    icon: '🦃',
    skyTop: '#C4652D',
    skyBottom: '#F7D488',
    ground: '#7D552E',
    weatherStyle: 'autumnGust',
    tooLoudMsg: 'A blustery autumn gust swirled the leaves… calm voices keep the harvest cozy.'
  },
  pokemon: {
    id: 'pokemon',
    title: 'Pokémon Meadow',
    icon: '⚡',
    skyTop: '#348CE8',
    skyBottom: '#BDE8FA',
    ground: '#56B559',
    weatherStyle: 'tallGrassRustle',
    tooLoudMsg: 'The tall grass is rustling too loudly… stay quiet like a trainer so Pokémon appear!'
  },
  dogMan: {
    id: 'dogMan',
    title: 'Dog Man Patrol',
    icon: '🐾',
    skyTop: '#2876F0',
    skyBottom: '#8ED2FF',
    ground: '#56A649',
    weatherStyle: 'comicChaosCloud',
    tooLoudMsg: "A loud comic ruckus stirred up dust… keep the city calm for Dog Man & Li'l Petey!"
  },
  moana: {
    id: 'moana',
    title: 'Moana Lagoon',
    icon: '🌺',
    skyTop: '#0E84B8',
    skyBottom: '#8CF0E8',
    ground: '#EAD096',
    weatherStyle: 'tropicalSquall',
    tooLoudMsg: 'An ocean squall splashed across the lagoon… calm the breeze so Moana & Pua return!'
  },
  catKidClub: {
    id: 'catKidClub',
    title: 'Cat Kid Comic Club',
    icon: '🎨',
    skyTop: '#4BA8E8',
    skyBottom: '#FFF3C4',
    ground: '#66B554',
    weatherStyle: 'paperAirplaneStorm',
    tooLoudMsg: 'Comic pages are flying everywhere… whisper softly so Cat Kid & the baby frogs can draw!'
  }
};

const SPECIES = [
  // 1. Golden Savanna (12)
  { id: 'sav_meerkat', biome: 'savanna', name: 'Meerkat', rarity: 'Common', zone: 'ground', arch: 'meerkat', scale: 0.80, p: '#C89862', s: '#F2DEC2', a: '#3B2B1E', fact: 'Meerkats take turns standing tall on tiptoe to keep watch while their family naps.' },
  { id: 'sav_zebra', biome: 'savanna', name: 'Plains Zebra', rarity: 'Common', zone: 'ground', arch: 'zebra', scale: 1.00, p: '#F7F5F0', s: '#2A292E', a: '#56535C', fact: 'Every zebra stripe pattern is one-of-a-kind, just like a human fingerprint.' },
  { id: 'sav_gazelle', biome: 'savanna', name: "Thomson's Gazelle", rarity: 'Common', zone: 'ground', arch: 'quadruped', scale: 0.92, p: '#D99B52', s: '#FAF0DF', a: '#3C2A1A', fact: 'Happy gazelles do high, bouncy leaps straight into the air called pronking.' },
  { id: 'sav_ostrich', biome: 'savanna', name: 'Ostrich', rarity: 'Common', zone: 'ground', arch: 'tallBird', scale: 1.08, p: '#343238', s: '#F3B7A4', a: '#FAF6EE', fact: 'Ostriches can sprint faster than horses even though they never fly.' },
  { id: 'sav_warthog', biome: 'savanna', name: 'Warthog', rarity: 'Common', zone: 'ground', arch: 'quadruped', scale: 0.86, p: '#7A6354', s: '#524036', a: '#F4EDE2', fact: 'When trotting home at dusk, warthogs hold their tufted tails straight up like little antennas.' },
  { id: 'sav_guineafowl', biome: 'savanna', name: 'Guinea Fowl', rarity: 'Common', zone: 'ground', arch: 'roundBird', scale: 0.74, p: '#2F3640', s: '#EFF3F8', a: '#57A8E8', fact: 'Their dark feathers are sprinkled with white polka dots that look like starry skies.' },
  { id: 'sav_giraffe', biome: 'savanna', name: 'Reticulated Giraffe', rarity: 'Uncommon', zone: 'mid', arch: 'giraffe', scale: 1.26, p: '#E5A94E', s: '#9C5525', a: '#FFF3D9', fact: 'Giraffes often sleep standing up in quick cozy catnaps just five minutes long.' },
  { id: 'sav_hippo', biome: 'savanna', name: 'River Hippo', rarity: 'Uncommon', zone: 'ground', arch: 'quadruped', scale: 1.12, p: '#7C7387', s: '#A89AB3', a: '#3E3647', fact: 'Hippos rest in cool watering holes with just their ears, eyes, and nostrils peeking out.' },
  { id: 'sav_flamingo', biome: 'savanna', name: 'Greater Flamingo', rarity: 'Uncommon', zone: 'ground', arch: 'tallBird', scale: 1.00, p: '#F78DA7', s: '#FCAFC2', a: '#2A262B', fact: 'Flamingos tuck one leg up into their warm feathers to stay cozy while they snooze.' },
  { id: 'sav_pangolin', biome: 'savanna', name: 'Savanna Pangolin', rarity: 'Uncommon', zone: 'ground', arch: 'quadruped', scale: 0.82, p: '#9F7652', s: '#C49A71', a: '#3D2A1B', fact: 'Shy pangolins curl into a smooth pinecone-shaped ball whenever they want peace and quiet.' },
  { id: 'sav_elephant', biome: 'savanna', name: 'African Elephant', rarity: 'Rare', zone: 'ground', arch: 'elephant', scale: 1.32, p: '#878B94', s: '#A9AEBA', a: '#FAF6EE', fact: 'Elephants rumble low lullabies through the ground that other elephants feel with their feet.' },
  { id: 'sav_lion', biome: 'savanna', name: 'Sleepy Maned Lion', rarity: 'Rare', zone: 'ground', arch: 'lion', scale: 1.15, p: '#DFA247', s: '#8F4D1E', a: '#F9E3B6', fact: 'Lions love quiet time more than almost anyone—they snooze in the shade up to 20 hours a day.' },

  // 2. Coral Reef (12)
  { id: 'reef_clownfish', biome: 'coralReef', name: 'Clownfish', rarity: 'Common', zone: 'mid', arch: 'stripedFish', scale: 0.80, p: '#F57229', s: '#FFFFFF', a: '#222226', fact: 'Clownfish tuck themselves into soft sea anemones like a cozy blanket every night.' },
  { id: 'reef_bluetang', biome: 'coralReef', name: 'Blue Tang', rarity: 'Common', zone: 'mid', arch: 'fish', scale: 0.84, p: '#2677E5', s: '#1A2236', a: '#FAD337', fact: 'At bedtime, blue tangs slip into tiny coral crevices so currents will not drift them away.' },
  { id: 'reef_seahorse', biome: 'coralReef', name: 'Golden Seahorse', rarity: 'Common', zone: 'mid', arch: 'seahorse', scale: 0.82, p: '#F3BE46', s: '#FCE29A', a: '#805614', fact: 'Seahorses hold onto sea grass with their curly tails—and sometimes hold tails with each other.' },
  { id: 'reef_starfish', biome: 'coralReef', name: 'Coral Starfish', rarity: 'Common', zone: 'ground', arch: 'starfish', scale: 0.78, p: '#F06A6A', s: '#FCA89D', a: '#FFF3E6', fact: 'Starfish glide silently across the sandy sea floor on hundreds of tiny suction-cup feet.' },
  { id: 'reef_crab', biome: 'coralReef', name: 'Pebble Crab', rarity: 'Common', zone: 'ground', arch: 'crab', scale: 0.78, p: '#E65C43', s: '#F7997E', a: '#241B19', fact: 'Shy reef crabs tiptoe sideways between shells whenever the water is calm and clear.' },
  { id: 'reef_butterfly', biome: 'coralReef', name: 'Butterflyfish', rarity: 'Common', zone: 'mid', arch: 'fish', scale: 0.86, p: '#FCE055', s: '#FFFFFF', a: '#252830', fact: 'Pairs of butterflyfish flutter slowly side-by-side around coral gardens all afternoon.' },
  { id: 'reef_turtle', biome: 'coralReef', name: 'Green Sea Turtle', rarity: 'Uncommon', zone: 'sky', arch: 'turtle', scale: 1.12, p: '#559E6C', s: '#3E6B48', a: '#C8E0A8', fact: 'Sea turtles wedge under smooth coral ledges to take peaceful underwater naps for hours.' },
  { id: 'reef_octopus', biome: 'coralReef', name: 'Daydream Octopus', rarity: 'Uncommon', zone: 'ground', arch: 'octopus', scale: 0.98, p: '#C2649A', s: '#E89CC8', a: '#361E2E', fact: 'Sleeping octopuses gently shimmer and shift colors while they dream in their dens.' },
  { id: 'reef_puffer', biome: 'coralReef', name: 'Spotted Pufferfish', rarity: 'Uncommon', zone: 'mid', arch: 'fish', scale: 0.88, p: '#E6C67C', s: '#FFF5D9', a: '#59482B', fact: 'Some little pufferfish sculpt neat, lacy circles in the soft sand using only their fins.' },
  { id: 'reef_lionfish', biome: 'coralReef', name: 'Feathered Lionfish', rarity: 'Uncommon', zone: 'mid', arch: 'stripedFish', scale: 0.96, p: '#C94738', s: '#FAF0E6', a: '#591B16', fact: 'With ribbon-like fins spread wide, lionfish hover almost motionless in quiet lagoon corners.' },
  { id: 'reef_mantaray', biome: 'coralReef', name: 'Giant Manta Ray', rarity: 'Rare', zone: 'sky', arch: 'manta', scale: 1.30, p: '#2E3F59', s: '#EBF3FA', a: '#7BA4CC', fact: 'Manta rays soar effortlessly through sunlit water like silent underwater kites.' },
  { id: 'reef_whaleshark', biome: 'coralReef', name: 'Gentle Whale Shark', rarity: 'Rare', zone: 'sky', arch: 'whaleShark', scale: 1.36, p: '#355C7D', s: '#DCEEF7', a: '#8CBCD9', fact: 'Despite being the biggest fish in the ocean, whale sharks are gentle giants with constellation spots.' },

  // 3. Woodland Forest (12)
  { id: 'for_hedgehog', biome: 'woodlandForest', name: 'Mossy Hedgehog', rarity: 'Common', zone: 'ground', arch: 'roundCritter', scale: 0.78, p: '#7A5C45', s: '#DFC4A6', a: '#2B2019', fact: 'Hedgehogs build snug nests out of dry oak leaves and moss for quiet afternoon snoozes.' },
  { id: 'for_robin', biome: 'woodlandForest', name: 'Redbreast Robin', rarity: 'Common', zone: 'sky', arch: 'roundBird', scale: 0.76, p: '#786355', s: '#E3623B', a: '#F7EFE6', fact: 'Robins often perch silently on low branches at twilight, listening to the rustle of leaves.' },
  { id: 'for_chipmunk', biome: 'woodlandForest', name: 'Striped Chipmunk', rarity: 'Common', zone: 'ground', arch: 'foxLike', scale: 0.76, p: '#BA7741', s: '#F7E4CC', a: '#3D2616', fact: 'A chipmunk burrow has separate tidy rooms for sleeping and storing acorns.' },
  { id: 'for_rabbit', biome: 'woodlandForest', name: 'Cottontail Rabbit', rarity: 'Common', zone: 'ground', arch: 'rabbit', scale: 0.86, p: '#B59E88', s: '#F7F3EE', a: '#E8B4B8', fact: 'Rabbits twitch their noses softly when relaxed and thump a hind foot only if startled.' },
  { id: 'for_frog', biome: 'woodlandForest', name: 'Fern Tree Frog', rarity: 'Common', zone: 'ground', arch: 'roundCritter', scale: 0.72, p: '#62B559', s: '#C6E89C', a: '#243B22', fact: 'Tiny woodland frogs curl underneath cool fern fronds with their toes tucked neatly.' },
  { id: 'for_lunamoth', biome: 'woodlandForest', name: 'Luna Moth', rarity: 'Common', zone: 'sky', arch: 'moth', scale: 0.80, p: '#B7E8B0', s: '#E5FAD9', a: '#8F5B7A', fact: 'Pale green luna moths drift silently like floating leaves when dusk settles over the trees.' },
  { id: 'for_fox', biome: 'woodlandForest', name: 'Red Fox', rarity: 'Uncommon', zone: 'ground', arch: 'foxLike', scale: 0.98, p: '#D9652B', s: '#FAF3EB', a: '#292220', fact: 'When curling up to sleep, a red fox wraps its fluffy white-tipped tail over its nose like a scarf.' },
  { id: 'for_raccoon', biome: 'woodlandForest', name: 'Bandit Raccoon', rarity: 'Uncommon', zone: 'ground', arch: 'foxLike', scale: 0.92, p: '#7A7B82', s: '#DFE1E8', a: '#26262B', fact: 'Curious raccoons feel smooth river pebbles with nimble paws before snoozing in hollow logs.' },
  { id: 'for_fawn', biome: 'woodlandForest', name: 'Spotted Fawn', rarity: 'Uncommon', zone: 'ground', arch: 'deer', scale: 1.04, p: '#C98B53', s: '#FCF4E8', a: '#3D291A', fact: 'A fawn’s white spots blend into dappled sunlight on the forest floor while it rests quietly.' },
  { id: 'for_owl', biome: 'woodlandForest', name: 'Heart-Faced Barn Owl', rarity: 'Uncommon', zone: 'sky', arch: 'roundBird', scale: 0.96, p: '#DEC097', s: '#FFFDF7', a: '#453425', fact: 'Owl feathers have velvety fringed edges that let them glide without making even a whisper.' },
  { id: 'for_moose', biome: 'woodlandForest', name: 'Woodland Moose', rarity: 'Rare', zone: 'mid', arch: 'moose', scale: 1.28, p: '#5E4231', s: '#BA9B78', a: '#2B1D14', fact: 'Despite huge velvety antlers, moose step so softly through mossy woods you barely hear a twig.' },
  { id: 'for_bear', biome: 'woodlandForest', name: 'Sleepy Black Bear', rarity: 'Rare', zone: 'ground', arch: 'bear', scale: 1.24, p: '#2D2B30', s: '#9C7A5B', a: '#17161A', fact: 'Black bears pad quietly along pine-needle trails before curling up in deep winter dens.' },

  // 4. Deep Space (12)
  { id: 'spc_meteor', biome: 'deepSpace', name: 'Wishing Star', rarity: 'Common', zone: 'sky', arch: 'comet', scale: 0.80, p: '#FFE699', s: '#8CD3FF', a: '#FFFFFF', fact: 'Most shooting stars are tiny grains of ancient stardust no bigger than a grain of sand.' },
  { id: 'spc_probe', biome: 'deepSpace', name: 'Voyager Probe', rarity: 'Common', zone: 'mid', arch: 'station', scale: 0.86, p: '#D8DFE8', s: '#E6B84C', a: '#57A8F2', fact: 'Deep space probes carry golden records of ocean waves and lullabies out among the stars.' },
  { id: 'spc_asteroid', biome: 'deepSpace', name: 'Tumbling Asteroid', rarity: 'Common', zone: 'ground', arch: 'orb', scale: 0.78, p: '#8A8396', s: '#5B5566', a: '#B8B0C4', fact: 'Quiet asteroids drift silently for billions of years in the calm between Mars and Jupiter.' },
  { id: 'spc_moonlet', biome: 'deepSpace', name: 'Sleepy Moonlet', rarity: 'Common', zone: 'mid', arch: 'orb', scale: 0.86, p: '#F5E7C4', s: '#C9B993', a: '#FFF8E6', fact: 'With no wind or rain in space, footprints on a quiet moon stay untouched for millions of years.' },
  { id: 'spc_capsule', biome: 'deepSpace', name: 'Starlight Capsule', rarity: 'Common', zone: 'ground', arch: 'station', scale: 0.84, p: '#EDF2F7', s: '#E06C4C', a: '#6EC4F5', fact: 'Inside an orbiting capsule, astronauts zip into floating sleeping bags so they do not drift.' },
  { id: 'spc_cluster', biome: 'deepSpace', name: 'Pleiades Cluster', rarity: 'Common', zone: 'sky', arch: 'cluster', scale: 0.90, p: '#99D6FF', s: '#E6F5FF', a: '#FFFFFF', fact: 'Young sibling stars in the Seven Sisters cluster glow with a soft blue-white shimmer.' },
  { id: 'spc_saturn', biome: 'deepSpace', name: 'Ringed Giant', rarity: 'Uncommon', zone: 'mid', arch: 'ringedPlanet', scale: 1.16, p: '#E8C27A', s: '#C99855', a: '#F5E4C3', fact: 'A ringed planet’s glittering rings are made of billions of drifting snowballs and ice crystals.' },
  { id: 'spc_comet', biome: 'deepSpace', name: "Halley's Ice Comet", rarity: 'Uncommon', zone: 'sky', arch: 'comet', scale: 1.08, p: '#7CE0FF', s: '#D9F7FF', a: '#FFFFFF', fact: 'A comet’s twin glowing tails always stream gently away from the sun like silk ribbons.' },
  { id: 'spc_astronaut', biome: 'deepSpace', name: 'Drifting Spacewalker', rarity: 'Uncommon', zone: 'mid', arch: 'astronaut', scale: 0.96, p: '#F5F7FA', s: '#F2A93B', a: '#4E8DF5', fact: 'Outside in open space, there is complete silence—not a single sound wave can travel.' },
  { id: 'spc_station', biome: 'deepSpace', name: 'Orbital Observatory', rarity: 'Uncommon', zone: 'ground', arch: 'station', scale: 1.14, p: '#DCE3ED', s: '#3D6BB3', a: '#F2B84B', fact: 'Orbiting high above Earth, space stations glide silently past sixteen sunrises every day.' },
  { id: 'spc_galaxy', biome: 'deepSpace', name: 'Spiral Galaxy', rarity: 'Rare', zone: 'sky', arch: 'galaxy', scale: 1.28, p: '#C699FF', s: '#7CC8FF', a: '#FFF2CC', fact: 'A single spiral galaxy cradles hundreds of billions of quiet star systems whirling together.' },
  { id: 'spc_nebula', biome: 'deepSpace', name: 'Glowing Ring Nebula', rarity: 'Rare', zone: 'sky', arch: 'galaxy', scale: 1.26, p: '#5CE1E6', s: '#FF85B3', a: '#FFF7D6', fact: 'Nebulae are giant pastel star-nurseries where brand-new suns and planets gently form.' },

  // 5. Prehistoric Valley (12)
  { id: 'pre_triceratops', biome: 'prehistoric', name: 'Triceratops', rarity: 'Common', zone: 'ground', arch: 'triceratops', scale: 1.08, p: '#7D9B6A', s: '#C4B482', a: '#FAF3E0', fact: 'Gentle plant-eating Triceratops traveled in peaceful family herds through fern meadows.' },
  { id: 'pre_stegosaurus', biome: 'prehistoric', name: 'Stegosaurus', rarity: 'Common', zone: 'ground', arch: 'stegosaurus', scale: 1.06, p: '#6A8E7F', s: '#D98A4E', a: '#F2D399', fact: 'Stegosaurus warmed up in the morning sun using the tall diamond plates along its back.' },
  { id: 'pre_ankylosaurus', biome: 'prehistoric', name: 'Ankylosaurus', rarity: 'Common', zone: 'ground', arch: 'ankylosaurus', scale: 0.98, p: '#8A7D68', s: '#5E5343', a: '#D6C7AE', fact: 'Armored like a living pinecone, shy Ankylosaurus munched quietly on low soft ferns.' },
  { id: 'pre_parasaur', biome: 'prehistoric', name: 'Parasaurolophus', rarity: 'Common', zone: 'ground', arch: 'parasaur', scale: 1.04, p: '#7BA38E', s: '#E09F5A', a: '#F5E6C8', fact: 'Its long curved head crest worked like a wooden flute to hum soothing calls to its herd.' },
  { id: 'pre_raptor', biome: 'prehistoric', name: 'Feathered Raptor', rarity: 'Common', zone: 'ground', arch: 'bipedDino', scale: 0.84, p: '#B87A4B', s: '#F0D8B8', a: '#473325', fact: 'Real Velociraptors were about the size of a cozy turkey and covered in warm feathers.' },
  { id: 'pre_mammal', biome: 'prehistoric', name: 'Dawn Burrower', rarity: 'Common', zone: 'ground', arch: 'quadruped', scale: 0.72, p: '#8C6B52', s: '#DEC7B0', a: '#2E221A', fact: 'Tiny whiskered mammals snoozed in snug burrows while giant dinosaurs walked overhead.' },
  { id: 'pre_brachio', biome: 'prehistoric', name: 'Brachiosaurus', rarity: 'Uncommon', zone: 'mid', arch: 'brachiosaurus', scale: 1.34, p: '#7FA68A', s: '#B7CCA8', a: '#4E6E58', fact: 'Towering Brachiosaurus browsed calmly from the very highest treetops without ever rushing.' },
  { id: 'pre_pterosaur', biome: 'prehistoric', name: 'Crested Pteranodon', rarity: 'Uncommon', zone: 'sky', arch: 'pterosaur', scale: 1.04, p: '#C9845B', s: '#F2D4AE', a: '#5C3A28', fact: 'Pteranodons rode warm rising breezes over ancient lagoons almost without flapping a wing.' },
  { id: 'pre_spinosaurus', biome: 'prehistoric', name: 'River Spinosaurus', rarity: 'Uncommon', zone: 'ground', arch: 'spinosaurus', scale: 1.18, p: '#5C857E', s: '#D67A54', a: '#EBD4B7', fact: 'Spinosaurus loved quiet riverbanks, wading smoothly through calm water like a giant heron.' },
  { id: 'pre_plesiosaur', biome: 'prehistoric', name: 'Lagoon Plesiosaur', rarity: 'Uncommon', zone: 'ground', arch: 'plesiosaur', scale: 1.06, p: '#4D8496', s: '#A9D6E5', a: '#264754', fact: 'With four broad flippers, Plesiosaurs glided through shallow seas like underwater sea turtles.' },
  { id: 'pre_trex', biome: 'prehistoric', name: 'Sleepy Tyrannosaurus', rarity: 'Rare', zone: 'ground', arch: 'trex', scale: 1.30, p: '#7D6A54', s: '#B89F7D', a: '#3D3226', fact: 'Even the mighty T. rex needed long, peaceful afternoon naps in the warm Cretaceous sun.' },
  { id: 'pre_quetzal', biome: 'prehistoric', name: 'Giant Quetzalcoatlus', rarity: 'Rare', zone: 'sky', arch: 'pterosaur', scale: 1.32, p: '#8F759E', s: '#F0C987', a: '#FAF0DC', fact: 'As tall as a giraffe on the ground, Quetzalcoatlus soared silently across prehistoric skies.' },

  // 6. Mythical Realm (12)
  { id: 'myt_unicorn', biome: 'mythicalRealm', name: 'Starlight Unicorn', rarity: 'Common', zone: 'ground', arch: 'unicorn', scale: 1.06, p: '#FAF7FF', s: '#D9B3FF', a: '#FFD970', fact: 'Legend says shy unicorns only step into clearings where voices are gentle and kind.' },
  { id: 'myt_sprite', biome: 'mythicalRealm', name: 'Lantern Moon Sprite', rarity: 'Common', zone: 'sky', arch: 'moonSprite', scale: 0.76, p: '#FFEAA6', s: '#A8F0FF', a: '#FFFFFF', fact: 'Tiny moon sprites drift from flower to flower lighting soft bedtime lanterns at dusk.' },
  { id: 'myt_jackalope', biome: 'mythicalRealm', name: 'Antlered Jackalope', rarity: 'Common', zone: 'ground', arch: 'jackalope', scale: 0.84, p: '#C4A48C', s: '#FAF3EB', a: '#E6C27A', fact: 'Shy campfire folklore tells of gentle jackalopes snoozing beneath sagebrush under starry skies.' },
  { id: 'myt_griffin', biome: 'mythicalRealm', name: 'Fledgling Griffin', rarity: 'Common', zone: 'ground', arch: 'griffin', scale: 0.98, p: '#D99B4E', s: '#FAF0DC', a: '#8C5828', fact: 'Half lion and half eagle, young griffins preen their golden feathers before curling up to nap.' },
  { id: 'myt_salamander', biome: 'mythicalRealm', name: 'Crystal Salamander', rarity: 'Common', zone: 'ground', arch: 'stegosaurus', scale: 0.80, p: '#62D9C8', s: '#C499FF', a: '#FFF5BA', fact: 'The gems along a crystal salamander’s back glow softly in rhythm with quiet breathing.' },
  { id: 'myt_kitsune', biome: 'mythicalRealm', name: 'Cloud Kitsune', rarity: 'Common', zone: 'ground', arch: 'kitsune', scale: 0.96, p: '#F7EDE2', s: '#FF9678', a: '#FFE28A', fact: 'Wise multi-tailed kitsune foxes curl all their fluffy tails around themselves like a cloud pillow.' },
  { id: 'myt_pegasus', biome: 'mythicalRealm', name: 'Winged Pegasus', rarity: 'Uncommon', zone: 'sky', arch: 'pegasus', scale: 1.16, p: '#F2F6FF', s: '#B8D4FF', a: '#FFE394', fact: 'Pegasus glides silently from cloud bank to cloud bank high above twilight valleys.' },
  { id: 'myt_hippocamp', biome: 'mythicalRealm', name: 'Pearl Hippocamp', rarity: 'Uncommon', zone: 'ground', arch: 'hippocamp', scale: 1.04, p: '#6ECAD9', s: '#D9F7FF', a: '#F7B3DA', fact: 'With a horse’s mane and a shimmering mermaid tail, hippocamps rest in mirror-still lagoons.' },
  { id: 'myt_kirin', biome: 'mythicalRealm', name: 'Moonlight Kirin', rarity: 'Uncommon', zone: 'mid', arch: 'reindeer', scale: 1.14, p: '#9AD9C9', s: '#FFE08C', a: '#FAF7FF', fact: 'Gentle Kirin walk so lightly they do not bend a single blade of grass beneath their hooves.' },
  { id: 'myt_yeti', biome: 'mythicalRealm', name: 'Fluffy Yeti Cub', rarity: 'Uncommon', zone: 'ground', arch: 'roundCritter', scale: 1.02, p: '#F2F7FA', s: '#8CC2E6', a: '#304254', fact: 'Shy mountain yeti cubs love quiet snowy evenings and hum soft windy lullabies.' },
  { id: 'myt_phoenix', biome: 'mythicalRealm', name: 'Radiant Phoenix', rarity: 'Rare', zone: 'sky', arch: 'phoenix', scale: 1.26, p: '#FF7B3D', s: '#FFD452', a: '#FFF7D6', fact: 'A phoenix’s warm golden tail feathers shimmer quietly like cozy hearth embers.' },
  { id: 'myt_dragon', biome: 'mythicalRealm', name: 'Slumbering Star Dragon', rarity: 'Rare', zone: 'mid', arch: 'dragon', scale: 1.34, p: '#6E5CC2', s: '#B59EFF', a: '#FFE38F', fact: 'Friendly star dragons curl around glowing moonstones and breathe tiny sparkles while they dream.' },

  // 7. Christmas Village (12)
  { id: 'xms_snowman', biome: 'christmasTheme', name: 'Jolly Snowman', rarity: 'Common', zone: 'ground', arch: 'snowman', scale: 0.96, p: '#FFFFFF', s: '#E04848', a: '#F28C28', fact: 'With a carrot nose and a snug knit scarf, this snowman waves whenever the snow falls softly.' },
  { id: 'xms_gingerbread', biome: 'christmasTheme', name: 'Gingerbread Friend', rarity: 'Common', zone: 'ground', arch: 'gingerbread', scale: 0.80, p: '#BA7338', s: '#FFFDF9', a: '#E04F4F', fact: 'Fresh from a warm holiday kitchen, shy gingerbread friends tiptoe out when the house is peaceful.' },
  { id: 'xms_penguin', biome: 'christmasTheme', name: 'Scarf Penguin', rarity: 'Common', zone: 'ground', arch: 'penguin', scale: 0.82, p: '#262E3D', s: '#F7FAFC', a: '#E04848', fact: 'Huddled in cozy winter scarves, little penguins waddle quietly across squeaky fresh snow.' },
  { id: 'xms_elf', biome: 'christmasTheme', name: 'Lantern Workshop Elf', rarity: 'Common', zone: 'ground', arch: 'elf', scale: 0.84, p: '#2E8B57', s: '#F7D7BA', a: '#E04848', fact: 'Toyshop elves tiptoe softly in curled felt shoes so their tiny jingle bells barely chime.' },
  { id: 'xms_cardinal', biome: 'christmasTheme', name: 'Winter Cardinal', rarity: 'Common', zone: 'sky', arch: 'cardinal', scale: 0.74, p: '#D9383A', s: '#8C1D20', a: '#F5A623', fact: 'Bright red cardinals fluff up their feathers like warm down jackets on snowy December afternoons.' },
  { id: 'xms_bunny', biome: 'christmasTheme', name: 'Snowdrift Bunny', rarity: 'Common', zone: 'ground', arch: 'rabbit', scale: 0.82, p: '#F7FBFF', s: '#F2C2CB', a: '#F2C2CB', fact: 'In winter, snowshoe bunnies wear pure white coats that match fresh holiday snowdrifts.' },
  { id: 'xms_reindeer', biome: 'christmasTheme', name: 'Jingle Reindeer', rarity: 'Uncommon', zone: 'ground', arch: 'reindeer', scale: 1.10, p: '#9C6B49', s: '#E8D2B5', a: '#D94141', fact: 'Reindeer hooves have soft spongy pads that help them walk quietly across crisp Arctic snow.' },
  { id: 'xms_polarbear', biome: 'christmasTheme', name: 'Cozy Polar Bear', rarity: 'Uncommon', zone: 'ground', arch: 'polarBear', scale: 1.18, p: '#F5F8FC', s: '#3B8C66', a: '#E04848', fact: 'Wrapped in a festive green-and-red scarf, this gentle polar bear loves peaceful winter nights.' },
  { id: 'xms_nutcracker', biome: 'christmasTheme', name: 'Wooden Nutcracker', rarity: 'Uncommon', zone: 'ground', arch: 'nutcracker', scale: 1.00, p: '#C93838', s: '#24344D', a: '#F2C94C', fact: 'Classic wooden nutcrackers stand quiet guard beside twinkling holiday trees on Christmas Eve.' },
  { id: 'xms_snowyowl', biome: 'christmasTheme', name: 'Aurora Snowy Owl', rarity: 'Uncommon', zone: 'sky', arch: 'roundBird', scale: 0.96, p: '#FAFDFE', s: '#8A99AD', a: '#F2C12E', fact: 'Snowy owls glide silently beneath northern lights on soft white-feathered wings.' },
  { id: 'xms_rudolph', biome: 'christmasTheme', name: 'Red-Nosed Reindeer', rarity: 'Rare', zone: 'ground', arch: 'redNoseReindeer', scale: 1.16, p: '#A8744F', s: '#F5DEC2', a: '#FF3B3B', fact: 'His warm glowing nose lights a gentle path through misty winter skies when everyone is tucked in.' },
  { id: 'xms_sleigh', biome: 'christmasTheme', name: "Santa's Starlight Sleigh", rarity: 'Rare', zone: 'sky', arch: 'sleigh', scale: 1.34, p: '#C92A2A', s: '#F2C94C', a: '#FAF7F2', fact: 'You only spot the starlight sleigh gliding overhead when the whole house is hushed and peaceful!' },

  // 8. Halloween Hollow (12)
  { id: 'hal_pumpkin', biome: 'halloween', name: "Smiling Jack-o'-Lantern", rarity: 'Common', zone: 'ground', arch: 'jackOLantern', scale: 0.88, p: '#F27924', s: '#FFF394', a: '#3D7A3A', fact: "Friendly jack-o'-lanterns glow warmest on crisp October nights when trick-or-treaters whisper." },
  { id: 'hal_ghost', biome: 'halloween', name: 'Shy Sheet Ghost', rarity: 'Common', zone: 'mid', arch: 'ghost', scale: 0.90, p: '#F5F8FF', s: '#D6E4FF', a: '#22202E', fact: 'This bashful little ghost floats silently out from behind tombstones whenever the room is calm.' },
  { id: 'hal_cat', biome: 'halloween', name: "Witch's Midnight Cat", rarity: 'Common', zone: 'ground', arch: 'blackCat', scale: 0.88, p: '#23202E', s: '#7E4BC4', a: '#7CF29C', fact: 'Wearing a tiny crooked witch hat, midnight cats purr softly by the hearth after moonlight strolls.' },
  { id: 'hal_bat', biome: 'halloween', name: 'Velvet Fruit Bat', rarity: 'Common', zone: 'sky', arch: 'fruitBat', scale: 0.82, p: '#4E3869', s: '#7B59A3', a: '#FFD966', fact: 'Little fruit bats wrap their wings around themselves like cozy umbrellas when taking daytime naps.' },
  { id: 'hal_candycorn', biome: 'halloween', name: 'Candy Corn Sprite', rarity: 'Common', zone: 'ground', arch: 'candyCorn', scale: 0.76, p: '#FF8826', s: '#FFD93B', a: '#FFFFFF', fact: 'Sweet candy corn sprites hop quietly out of treat bowls when nobody is making a racket.' },
  { id: 'hal_toad', biome: 'halloween', name: 'Wizard Toad', rarity: 'Common', zone: 'ground', arch: 'wizardToad', scale: 0.78, p: '#5BA358', s: '#6B42B8', a: '#F5D442', fact: 'Perched beside warm bubbling cauldrons, wizard toads blink slowly and practice silent spells.' },
  { id: 'hal_scarecrow', biome: 'halloween', name: 'Patchwork Scarecrow', rarity: 'Uncommon', zone: 'ground', arch: 'scarecrow', scale: 1.08, p: '#D99E5B', s: '#52739E', a: '#7A4B2A', fact: 'Stuffed with sweet autumn hay, this friendly scarecrow loves peaceful moonlit pumpkin patches.' },
  { id: 'hal_mummypup', biome: 'halloween', name: 'Cozy Mummy Pup', rarity: 'Uncommon', zone: 'ground', arch: 'mummyPup', scale: 0.90, p: '#F2EAD9', s: '#C9BEA8', a: '#E05A47', fact: 'Wrapped in soft linen ribbons, this playful puppy wags its tail whenever the hollow stays quiet.' },
  { id: 'hal_owl', biome: 'halloween', name: 'Spellbook Owlet', rarity: 'Uncommon', zone: 'sky', arch: 'witchOwl', scale: 0.94, p: '#8F6D54', s: '#6E3FA3', a: '#F5C84C', fact: 'Spellbook owlets snooze atop dusty library shelves and glide without a single feather rustle.' },
  { id: 'hal_skeleton', biome: 'halloween', name: 'Bowtie Skeleton', rarity: 'Uncommon', zone: 'ground', arch: 'skeleton', scale: 1.02, p: '#FAF7F0', s: '#D8D2C5', a: '#E04848', fact: 'Polite and dapper in his red bowtie, he tiptoes carefully so his bones never rattle or clack.' },
  { id: 'hal_rider', biome: 'halloween', name: 'Lantern Pumpkin Steed', rarity: 'Rare', zone: 'ground', arch: 'pumpkinSteed', scale: 1.24, p: '#322C47', s: '#F58025', a: '#FFF08A', fact: 'Holding a glowing pumpkin lantern high, this shy midnight steed only trots through hushed hollows.' },
  { id: 'hal_witch', biome: 'halloween', name: 'Moonlight Broom Glider', rarity: 'Rare', zone: 'sky', arch: 'moonWitch', scale: 1.28, p: '#5E3894', s: '#C99846', a: '#FFE885', fact: 'High across the harvest moon, a friendly witch and her kitten soar silently through starry skies.' },

  // 9. Thanksgiving Harvest (12)
  { id: 'thx_squirrel', biome: 'thanksgiving', name: 'Acorn Squirrel', rarity: 'Common', zone: 'ground', arch: 'acornSquirrel', scale: 0.80, p: '#B86F39', s: '#7A4621', a: '#F2D4AD', fact: 'Busy autumn squirrels tuck hundreds of shiny oak acorns away for cozy November snacks.' },
  { id: 'thx_gourd', biome: 'thanksgiving', name: 'Heirloom Pumpkin Duo', rarity: 'Common', zone: 'ground', arch: 'harvestGourd', scale: 0.84, p: '#E87A2E', s: '#F5DEC0', a: '#4A7838', fact: 'Ripened on crisp autumn vines, harvest pumpkins bask peacefully in golden afternoon sunshine.' },
  { id: 'thx_hedgehog', biome: 'thanksgiving', name: 'Orchard Apple Hedgehog', rarity: 'Common', zone: 'ground', arch: 'orchardHedgehog', scale: 0.78, p: '#876246', s: '#E3C6A4', a: '#D9383A', fact: 'This little orchard visitor trots home through crunchy leaves carrying a sweet red apple.' },
  { id: 'thx_pheasant', biome: 'thanksgiving', name: 'Golden Ring Pheasant', rarity: 'Common', zone: 'ground', arch: 'pheasant', scale: 0.94, p: '#C96D32', s: '#386B58', a: '#F5D061', fact: 'Copper-feathered pheasants step quietly between golden wheat sheaves at sunset.' },
  { id: 'thx_mouse', biome: 'thanksgiving', name: 'Harvest Wheat Mouse', rarity: 'Common', zone: 'ground', arch: 'barnMouse', scale: 0.72, p: '#A68E7B', s: '#F5D378', a: '#F2B8C0', fact: 'Snug inside the red barn loft, tiny field mice weave warm nests from sweet golden straw.' },
  { id: 'thx_woodchuck', biome: 'thanksgiving', name: 'Meadow Woodchuck', rarity: 'Common', zone: 'ground', arch: 'quadruped', scale: 0.86, p: '#7D583B', s: '#C49A76', a: '#2B1E14', fact: 'Plump autumn woodchucks peek calmly beside hay bales before settling in for long winter snoozes.' },
  { id: 'thx_turkey', biome: 'thanksgiving', name: 'Plumed Tom Turkey', rarity: 'Uncommon', zone: 'ground', arch: 'turkey', scale: 1.12, p: '#6E4730', s: '#D96B27', a: '#E03E3E', fact: 'When relaxed and proud, wild turkeys fan out bronze and amber tail feathers like a sunset wheel.' },
  { id: 'thx_fox', biome: 'thanksgiving', name: 'Cranberry Russet Fox', rarity: 'Uncommon', zone: 'ground', arch: 'foxLike', scale: 0.98, p: '#C95227', s: '#FAF0E4', a: '#2E221D', fact: 'His russet coat matches falling maple leaves so closely he blends right into the quiet orchard.' },
  { id: 'thx_stag', biome: 'thanksgiving', name: 'Orchard Harvest Buck', rarity: 'Uncommon', zone: 'mid', arch: 'reindeer', scale: 1.16, p: '#A87648', s: '#E6CCA8', a: '#A87648', fact: 'At twilight, shy orchard deer tiptoe out to nibble fallen sweet cider apples.' },
  { id: 'thx_pie', biome: 'thanksgiving', name: 'Warm Pumpkin Pie', rarity: 'Uncommon', zone: 'ground', arch: 'pumpkinPie', scale: 0.84, p: '#D46B28', s: '#E8C28E', a: '#FFFFFF', fact: 'Topped with a cloud of whipped cream and cinnamon, nothing says cozy family quiet time like pie!' },
  { id: 'thx_cornucopia', biome: 'thanksgiving', name: 'Golden Cornucopia', rarity: 'Rare', zone: 'ground', arch: 'cornucopia', scale: 1.22, p: '#C9964C', s: '#E8752A', a: '#D9383A', fact: 'The woven horn of plenty overflows with autumn gratitude, ruby apples, and golden gourds.' },
  { id: 'thx_parade', biome: 'thanksgiving', name: 'Grand Parade Gobbler', rarity: 'Rare', zone: 'ground', arch: 'paradeTurkey', scale: 1.28, p: '#7A4928', s: '#F5B335', a: '#2B2830', fact: 'Tipping his festive buckle hat, the Grand Gobbler only struts out for the calmest Thanksgiving crews!' },

  // 10. Pokémon Meadow (12)
  { id: 'pkm_pikachu', biome: 'pokemon', name: 'Pikachu', rarity: 'Common', zone: 'ground', arch: 'pikachu', scale: 0.88, p: '#FAD637', s: '#242220', a: '#E84848', fact: 'Pikachu stores gentle static in its rosy cheeks and naps peacefully in sunny forest clearings.' },
  { id: 'pkm_eevee', biome: 'pokemon', name: 'Eevee', rarity: 'Common', zone: 'ground', arch: 'eevee', scale: 0.86, p: '#BA7E48', s: '#F7EAD2', a: '#3B281A', fact: 'Fluffy-ruffed Eevee loves calm trainers and curls its cream-tipped tail around its paws to snooze.' },
  { id: 'pkm_bulbasaur', biome: 'pokemon', name: 'Bulbasaur', rarity: 'Common', zone: 'ground', arch: 'bulbasaur', scale: 0.88, p: '#62C4B0', s: '#4EA35A', a: '#D94854', fact: 'Soaking up quiet afternoon sunbeams makes the green plant bulb on Bulbasaur’s back grow.' },
  { id: 'pkm_charmander', biome: 'pokemon', name: 'Charmander', rarity: 'Common', zone: 'ground', arch: 'charmander', scale: 0.88, p: '#F28033', s: '#FCE6B8', a: '#FFD43B', fact: 'When Charmander feels peaceful and safe, the little warm flame on its tail flickers like a candle.' },
  { id: 'pkm_squirtle', biome: 'pokemon', name: 'Squirtle', rarity: 'Common', zone: 'ground', arch: 'squirtle', scale: 0.86, p: '#6BC4E8', s: '#A86E44', a: '#FCE8B8', fact: 'Shy Squirtle tucks into its smooth shell whenever it gets noisy and peeks out when calm returns.' },
  { id: 'pkm_jigglypuff', biome: 'pokemon', name: 'Jigglypuff', rarity: 'Common', zone: 'ground', arch: 'jigglypuff', scale: 0.82, p: '#F7B2D2', s: '#4AA8B8', a: '#FFFFFF', fact: 'Jigglypuff hums the sweetest, sleepiest bedtime lullabies when everyone settles down quietly.' },
  { id: 'pkm_snorlax', biome: 'pokemon', name: 'Snorlax', rarity: 'Uncommon', zone: 'ground', arch: 'snorlax', scale: 1.24, p: '#35697A', s: '#F5EAD4', a: '#242428', fact: 'The ultimate quiet-time champion—Snorlax happily snoozes through sunny afternoons on full tummies.' },
  { id: 'pkm_gengar', biome: 'pokemon', name: 'Gengar', rarity: 'Uncommon', zone: 'ground', arch: 'gengar', scale: 1.00, p: '#6D529E', s: '#FFFFFF', a: '#E03E52', fact: 'Playful Gengar hides inside cool room shadows and pops out with a friendly grin when it is hushed.' },
  { id: 'pkm_togepi', biome: 'pokemon', name: 'Togepi', rarity: 'Uncommon', zone: 'ground', arch: 'togepi', scale: 0.76, p: '#FAF6E8', s: '#F5E0A6', a: '#E04B4B', fact: 'Togepi stores peaceful happiness inside its patterned shell to share with kind, gentle families.' },
  { id: 'pkm_lapras', biome: 'pokemon', name: 'Lapras', rarity: 'Uncommon', zone: 'mid', arch: 'lapras', scale: 1.14, p: '#57A8D9', s: '#8F949E', a: '#FAF2D9', fact: 'Gentle Lapras glides smoothly across calm meadow ponds humming tranquil evening melodies.' },
  { id: 'pkm_charizard', biome: 'pokemon', name: 'Charizard', rarity: 'Rare', zone: 'sky', arch: 'charizard', scale: 1.32, p: '#F07D30', s: '#2E8C8A', a: '#FFD94A', fact: 'Soaring high above quiet meadows, noble Charizard circles peacefully on warm golden updrafts.' },
  { id: 'pkm_mew', biome: 'pokemon', name: 'Mythical Mew', rarity: 'Rare', zone: 'sky', arch: 'mew', scale: 0.96, p: '#F7B8D8', s: '#7CC4F5', a: '#FFFFFF', fact: 'Ultra-shy Mew only reveals itself floating in rosy bubbles to trainers with the calmest hearts!' },

  // 11. Dog Man Patrol (12)
  { id: 'dgm_dogman', biome: 'dogMan', name: 'Dog Man', rarity: 'Common', zone: 'ground', arch: 'dogManHero', scale: 1.04, p: '#D99B52', s: '#2B72C7', a: '#FFD43B', fact: 'Part dog, part policeman, and all hero—Dog Man patrols quietly with his stitched collar and police badge!' },
  { id: 'dgm_lilpetey', biome: 'dogMan', name: "Li'l Petey", rarity: 'Common', zone: 'ground', arch: 'lilPetey', scale: 0.78, p: '#F79433', s: '#1A1615', a: '#F598A8', fact: "Kindhearted Li'l Petey loves drawing comic books, writing haikus, and cheering on quiet readers!" },
  { id: 'dgm_80hd', biome: 'dogMan', name: '80-HD', rarity: 'Common', zone: 'ground', arch: 'eightyHD', scale: 1.08, p: '#F5F7FA', s: '#F28029', a: '#BFEFFF', fact: 'Flip-flop-wearing, sphere-bodied robot buddy 80-HD communicates through gentle drawings and creativity.' },
  { id: 'dgm_chief', biome: 'dogMan', name: 'Chief', rarity: 'Common', zone: 'ground', arch: 'chief', scale: 0.98, p: '#2B72C7', s: '#7A4B31', a: '#FFD43B', fact: 'Nothing makes Chief happier than a peaceful, quiet precinct where nobody is chewing on his office sofa!' },
  { id: 'dgm_zuzu', biome: 'dogMan', name: 'Zuzu', rarity: 'Common', zone: 'ground', arch: 'zuzu', scale: 0.80, p: '#C8CED8', s: '#F4F6FA', a: '#1A1615', fact: "Sarah Hatoff's fluffy gray poodle Zuzu trots softly across the park lawn whenever the neighborhood is calm." },
  { id: 'dgm_sarah', biome: 'dogMan', name: 'Sarah Hatoff', rarity: 'Common', zone: 'ground', arch: 'reporter', scale: 0.96, p: '#E85338', s: '#FAD8C0', a: '#9E3B24', fact: 'With her trusty lavender purse and mic, Sarah Hatoff reports live in a whisper during quiet reading hour!' },
  { id: 'dgm_petey', biome: 'dogMan', name: 'Petey the Cat', rarity: 'Uncommon', zone: 'ground', arch: 'petey', scale: 1.08, p: '#F28524', s: '#1A1615', a: '#FFFFFF', fact: 'Tall ginger tabby Petey—flat-tipped tail and all—secretly loves quiet time building inventions with Li’l Petey.' },
  { id: 'dgm_barkknight', biome: 'dogMan', name: 'The Bark Knight', rarity: 'Uncommon', zone: 'ground', arch: 'barkKnight', scale: 1.10, p: '#D99B52', s: '#1D3F8A', a: '#2898A8', fact: 'In his dark-blue bat cape and teal dog-bone suit, the Bark Knight keeps silent watch over Supa City!' },
  { id: 'dgm_catkid', biome: 'dogMan', name: 'Cat Kid', rarity: 'Uncommon', zone: 'ground', arch: 'catKid', scale: 0.84, p: '#F79433', s: '#E03131', a: '#1A1615', fact: 'With his red cape, domino mask, and steel claws, Cat Kid leads the Comic Club during quiet drawing time!' },
  { id: 'dgm_lightning', biome: 'dogMan', name: 'Lightning Dude (80-HD)', rarity: 'Uncommon', zone: 'mid', arch: 'lightningDude', scale: 1.14, p: '#F5F7FA', s: '#F28029', a: '#E03131', fact: "Wearing Li'l Petey's handmade Flip-O-Rama paper mask, Lightning Dude hovers silently over calm rooms." },
  { id: 'dgm_flippy', biome: 'dogMan', name: 'Flippy the Bionic Fish', rarity: 'Rare', zone: 'sky', arch: 'flippy', scale: 1.04, p: '#9E6BC9', s: '#B8C6D4', a: '#5EC8E8', fact: "Thanks to Li'l Petey's kind comics, cybernetic Flippy uses his floating mind-powers for peaceful good deeds!" },
  { id: 'dgm_copter', biome: 'dogMan', name: 'Supa Doghouse Copter', rarity: 'Rare', zone: 'sky', arch: 'supaCopter', scale: 1.32, p: '#C97D3E', s: '#E03A3A', a: '#FFD43B', fact: 'Whirring in whisper-quiet stealth mode overhead—only the calmest Supa Buddies spot the flying Dogmobile!' },

  // 12. Moana Lagoon (12)
  { id: 'moa_moana', biome: 'moana', name: 'Moana', rarity: 'Common', zone: 'ground', arch: 'moanaHero', scale: 1.04, p: '#D94832', s: '#9C5E3C', a: '#F2DFB6', fact: 'With the glowing Heart of Te Fiti and her carved wayfinder oar, Moana listens quietly to the ocean breeze.' },
  { id: 'moa_pua', biome: 'moana', name: 'Pua', rarity: 'Common', zone: 'ground', arch: 'puaPig', scale: 0.80, p: '#F6F4F2', s: '#585860', a: '#F4A6B0', fact: "Moana's loyal spotted piglet Pua loves cozy naps on warm Motunui sand far from crashing waves." },
  { id: 'moa_heihei', biome: 'moana', name: 'Heihei', rarity: 'Common', zone: 'ground', arch: 'heiheiRooster', scale: 0.80, p: '#168572', s: '#E6482E', a: '#F5C332', fact: 'Wide-eyed rooster Heihei wanders calmly onto the beach whenever nobody startles him!' },
  { id: 'moa_simea', biome: 'moana', name: 'Simea', rarity: 'Common', zone: 'ground', arch: 'simeaSister', scale: 0.78, p: '#E86F88', s: '#9C5E3C', a: '#F5E6C4', fact: "Moana's bubbly little sister Simea waves barefoot from the shore with her shell anklet." },
  { id: 'moa_kakamora', biome: 'moana', name: 'Kakamora Pirate', rarity: 'Common', zone: 'ground', arch: 'kakamora', scale: 0.76, p: '#7C4D2B', s: '#EAD8B8', a: '#D94832', fact: 'Armored in a painted coconut shell, this pint-sized Kakamora tiptoes peacefully when the sea is calm.' },
  { id: 'moa_turtle', biome: 'moana', name: 'Baby Sea Turtle', rarity: 'Common', zone: 'ground', arch: 'motunuiTurtle', scale: 0.76, p: '#5BA86B', s: '#6E4E32', a: '#A8E090', fact: 'Shaded beneath a green palm frond just like toddler Moana held, this tiny turtle paddles gently to sea.' },
  { id: 'moa_maui', biome: 'moana', name: 'Maui', rarity: 'Uncommon', zone: 'ground', arch: 'mauiDemigod', scale: 1.22, p: '#9A5B3A', s: '#3B7A3E', a: '#F5EDD6', fact: "Resting his giant magical fishhook on his shoulder, Maui and Mini Maui enjoy a peaceful island breeze—you're welcome!" },
  { id: 'moa_ocean', biome: 'moana', name: 'The Ocean Spirit', rarity: 'Uncommon', zone: 'mid', arch: 'oceanWave', scale: 1.06, p: '#23B5D8', s: '#A8F5FF', a: '#4CF59B', fact: 'Rising as a friendly cresting wave, the sentient Ocean gently cradles the glowing green Heart of Te Fiti.' },
  { id: 'moa_canoe', biome: 'moana', name: 'Voyaging Outrigger Canoe', rarity: 'Uncommon', zone: 'mid', arch: 'voyagerCanoe', scale: 1.22, p: '#8C552F', s: '#EFE0BE', a: '#C83E2B', fact: 'Its woven tan crab-claw sail carries the red spiral emblem of Motunui smoothly across glass-calm waters.' },
  { id: 'moa_tamatoa', biome: 'moana', name: 'Tamatoa', rarity: 'Uncommon', zone: 'ground', arch: 'tamatoaCrab', scale: 1.24, p: '#7B3FA0', s: '#FFD43B', a: '#E06B3A', fact: 'Piled high with glittering gold treasure, giant coconut crab Tamatoa sparkles quietly in the sun—so shiny!' },
  { id: 'moa_talaray', biome: 'moana', name: 'Spirit Manta Ray', rarity: 'Rare', zone: 'mid', arch: 'spiritManta', scale: 1.30, p: '#12B8D4', s: '#8CF9FF', a: '#0B4368', fact: "Gramma Tala's glowing turquoise manta ray glides silently through calm waters trailing starry light." },
  { id: 'moa_tefiti', biome: 'moana', name: 'Te Fiti', rarity: 'Rare', zone: 'sky', arch: 'teFiti', scale: 1.32, p: '#2FA855', s: '#72ED88', a: '#FF7AA8', fact: 'Crowned with pink island hibiscus blossoms, serene mother island Te Fiti blooms when harmony fills the room!' },

  // 13. Cat Kid Comic Club (12)
  { id: 'ckc_molly', biome: 'catKidClub', name: 'Molly the Tadpole', rarity: 'Common', zone: 'mid', arch: 'mollyTadpole', scale: 0.84, p: '#9EE07E', s: '#C8F4B2', a: '#A86EE8', fact: 'Comic Club Vice President Molly floats a pencil with her gentle psychokinetic tadpole mind-powers!' },
  { id: 'ckc_naomi', biome: 'catKidClub', name: 'Naomi', rarity: 'Common', zone: 'ground', arch: 'naomiFrog', scale: 0.80, p: '#F7D838', s: '#E04878', a: '#FFFFFF', fact: 'Ambitious yellow baby frog Naomi directs her newest comic script whenever the studio stays peaceful.' },
  { id: 'ckc_melvin', biome: 'catKidClub', name: 'Melvin the Frog', rarity: 'Common', zone: 'ground', arch: 'melvinFrog', scale: 0.80, p: '#F28D35', s: '#32C5E8', a: '#B85418', fact: 'Wearing his dapper cyan bowtie, freckled orange frog Melvin raises his hand politely instead of shouting!' },
  { id: 'ckc_poppy', biome: 'catKidClub', name: 'Poppy', rarity: 'Common', zone: 'ground', arch: 'poppyFrog', scale: 0.80, p: '#56B4E9', s: '#2B76A8', a: '#FFFFFF', fact: 'Sweet blue freckled frog Poppy shares happy Skelopup comics that remind everyone to be themselves.' },
  { id: 'ckc_starla', biome: 'catKidClub', name: 'Starla', rarity: 'Common', zone: 'ground', arch: 'starlaFrog', scale: 0.80, p: '#A575E8', s: '#6B3FA8', a: '#F28524', fact: 'Left-handed purple frog Starla collects colorful autumn leaves for peaceful nature photo-comics with Summer.' },
  { id: 'ckc_kip', biome: 'catKidClub', name: 'Kip', rarity: 'Common', zone: 'ground', arch: 'kipFrog', scale: 0.80, p: '#E84A42', s: '#9E241E', a: '#5EC8E8', fact: "Computer-wizard red frog Kip codes and letters digital comics quietly by Flippy's pond." },
  { id: 'ckc_president', biome: 'catKidClub', name: 'Cat Kid (Club President)', rarity: 'Uncommon', zone: 'ground', arch: 'catKidPresident', scale: 0.90, p: '#F79433', s: '#E03131', a: '#FFD43B', fact: 'Holding his oversized #2 pencil, Club President Cat Kid inspires twenty-one baby frogs during quiet drawing time!' },
  { id: 'ckc_flippydad', biome: 'catKidClub', name: 'Flippy (Comic Club Dad)', rarity: 'Uncommon', zone: 'mid', arch: 'flippyDad', scale: 1.04, p: '#9E6BC9', s: '#B8C6D4', a: '#F7C242', fact: 'Adoptive frog dad Flippy brings out a warm plate of Muenster cheese sandwiches when the class works calmly.' },
  { id: 'ckc_cheese', biome: 'catKidClub', name: 'Monster Cheese Sandwich', rarity: 'Uncommon', zone: 'ground', arch: 'monsterCheese', scale: 0.96, p: '#D9933D', s: '#FFA024', a: '#FFF04D', fact: "Straight out of Naomi's hit comic—eight orange cheese-spider legs, two big yellow eyes, and a goofy grin!" },
  { id: 'ckc_frogzilla', biome: 'catKidClub', name: 'Frogzilla', rarity: 'Uncommon', zone: 'ground', arch: 'frogzilla', scale: 1.12, p: '#48A84C', s: '#C89B54', a: '#A8E68E', fact: "Curly and Gilbert's cardboard-spiked kaiju Frogzilla tiptoes carefully around tiny shoebox skyscrapers!" },
  { id: 'ckc_cloud', biome: 'catKidClub', name: 'Cute Fluffy Cloud', rarity: 'Rare', zone: 'sky', arch: 'fluffyCloud', scale: 1.08, p: '#FFFFFF', s: '#FFB3C6', a: '#62D4F5', fact: "From Poppy's beloved comic, this rosy-cheeked fluffy cloud drifts across quiet skies trailing pastel rainbows!" },
  { id: 'ckc_mechamolly', biome: 'catKidClub', name: 'Mecha Molly', rarity: 'Rare', zone: 'sky', arch: 'mechaMolly', scale: 1.18, p: '#F28C28', s: '#B8C6D4', a: '#9EE07E', fact: 'Piloting her repurposed orange robo-suit from its bubble dome, Mecha Molly hovers silently over calm comic creators!' }
];

const PRESETS = [
  { id: 'bedtime', title: 'Bedtime Wind-Down', icon: '🌙', threshold: 0.24, desc: 'Library hush & sleepy whispers' },
  { id: 'homework', title: 'Homework & Reading', icon: '📖', threshold: 0.40, desc: 'Soft whispers & page turning' },
  { id: 'quietPlay', title: 'Quiet Play', icon: '🧩', threshold: 0.58, desc: 'Calm indoor voices for puzzles or drawing' }
];

const RARITY_WEIGHT = { Common: 62, Uncommon: 28, Rare: 10 };

function createEmptyHerds() {
  return {
    savanna: [],
    coralReef: [],
    woodlandForest: [],
    deepSpace: [],
    prehistoric: [],
    mythicalRealm: [],
    christmasTheme: [],
    halloween: [],
    thanksgiving: [],
    pokemon: [],
    dogMan: [],
    moana: [],
    catKidClub: []
  };
}

// ============================================================================
// Persistent State
// ============================================================================
const state = {
  biome: 'savanna',
  collectionBiomeFilter: 'savanna',
  preset: 'homework',
  threshold: 0.40,
  tooLoudBehavior: 'runAway',
  spawnInterval: 40.0,
  calibration: { silenceDB: -54.0, talkingDB: -18.0, isCalibrated: false },

  isListening: false,
  useDemoMode: false,
  chromeHidden: false,
  demoLevel: 0.18,
  rawMicDB: -56.0,

  elapsed: 0.0,
  smoothedLevel: 0.14,
  overageAcc: 0.0,
  isTooLoud: false,
  hasSpawnedFirst: false,
  firstSpawnTarget: 8.0,
  quietProgress: 0.0,
  loudSustained: 0.0,
  runawayWave: 0,

  herds: createEmptyHerds(),
  spotted: new Set(),

  toastText: '',
  toastUntil: 0,

  calPhase: 'idle',
  calRemaining: 0,
  calSilenceSamples: [],
  calTalkSamples: []
};

const LEGACY_PACE_MIGRATION = { 60: 40, 150: 100, 300: 200, 9: 6, 10: 6 };
const VALID_PACE_SECONDS = new Set([40, 100, 200, 6]);

function loadPersisted() {
  try {
    const rawSet = localStorage.getItem(STORAGE_SETTINGS_KEY);
    if (rawSet) {
      const parsed = JSON.parse(rawSet);
      if (parsed.biome && BIOMES[parsed.biome]) state.biome = parsed.biome;
      if (parsed.preset) state.preset = parsed.preset;
      if (typeof parsed.threshold === 'number') state.threshold = parsed.threshold;
      if (parsed.tooLoudBehavior) state.tooLoudBehavior = parsed.tooLoudBehavior;
      if (typeof parsed.spawnInterval === 'number') {
        const migrated = LEGACY_PACE_MIGRATION[parsed.spawnInterval] ?? parsed.spawnInterval;
        state.spawnInterval = VALID_PACE_SECONDS.has(migrated) ? migrated : 40.0;
      }
      if (parsed.calibration) state.calibration = parsed.calibration;
    }
    const rawSpotted = localStorage.getItem(STORAGE_SPOTTED_KEY);
    if (rawSpotted) {
      JSON.parse(rawSpotted).forEach(id => state.spotted.add(id));
    }
  } catch (_) {}
}

function saveSettings() {
  try {
    localStorage.setItem(STORAGE_SETTINGS_KEY, JSON.stringify({
      biome: state.biome,
      preset: state.preset,
      threshold: state.threshold,
      tooLoudBehavior: state.tooLoudBehavior,
      spawnInterval: state.spawnInterval,
      calibration: state.calibration
    }));
  } catch (_) {}
}

function saveSpotted() {
  try {
    localStorage.setItem(STORAGE_SPOTTED_KEY, JSON.stringify([...state.spotted]));
  } catch (_) {}
}

// ============================================================================
// Microphone (Web Audio API) & Screen Wake Lock
// ============================================================================
let audioCtx = null;
let analyser = null;
let micStream = null;
let pcmBuffer = null;
let wakeLockSentinel = null;

async function requestWakeLock() {
  try {
    if ('wakeLock' in navigator && !wakeLockSentinel) {
      wakeLockSentinel = await navigator.wakeLock.request('screen');
      wakeLockSentinel.addEventListener('release', () => { wakeLockSentinel = null; });
    }
  } catch (_) {}
}

function releaseWakeLock() {
  if (wakeLockSentinel) {
    wakeLockSentinel.release().catch(() => {});
    wakeLockSentinel = null;
  }
}

document.addEventListener('visibilitychange', () => {
  if (document.visibilityState === 'visible' && state.isListening) {
    requestWakeLock();
    if (audioCtx && audioCtx.state === 'suspended') {
      audioCtx.resume().catch(() => {});
    }
  }
});

async function startRealMicrophone() {
  try {
    if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
      throw new Error('Microphone API unavailable');
    }
    if (!micStream) {
      micStream = await navigator.mediaDevices.getUserMedia({
        audio: {
          echoCancellation: false,
          noiseSuppression: false,
          autoGainControl: false
        },
        video: false
      });
    }
    if (!audioCtx) {
      audioCtx = new (window.AudioContext || window.webkitAudioContext)();
    }
    if (audioCtx.state === 'suspended') {
      await audioCtx.resume();
    }
    const source = audioCtx.createMediaStreamSource(micStream);
    analyser = audioCtx.createAnalyser();
    analyser.fftSize = 1024;
    source.connect(analyser);
    pcmBuffer = new Float32Array(analyser.fftSize);
    state.useDemoMode = false;
    syncDemoControls();
    return true;
  } catch (_) {
    state.useDemoMode = true;
    syncDemoControls();
    showToast('Microphone unavailable — switched to Interactive Demo Slider.', 4.2);
    return false;
  }
}

function stopRealMicrophone() {
  if (micStream) {
    micStream.getTracks().forEach(t => t.stop());
    micStream = null;
  }
  if (audioCtx) {
    audioCtx.close().catch(() => {});
    audioCtx = null;
  }
  analyser = null;
}

function measureCurrentDB() {
  if (!state.useDemoMode && analyser && pcmBuffer) {
    analyser.getFloatTimeDomainData(pcmBuffer);
    let sumSq = 0;
    for (let i = 0; i < pcmBuffer.length; i++) {
      sumSq += pcmBuffer[i] * pcmBuffer[i];
    }
    const rms = Math.sqrt(Math.max(sumSq / pcmBuffer.length, 1e-10));
    state.rawMicDB = Math.min(0, Math.max(-80, 20 * Math.log10(rms)));
    return state.rawMicDB;
  }
  return -60 + state.demoLevel * 54;
}

function normalizeDB(db) {
  const floor = state.calibration.silenceDB - 3.0;
  const span = Math.max(18.0, (state.calibration.talkingDB - floor) / 0.72);
  return Math.min(1.0, Math.max(0.0, (db - floor) / span));
}

// ============================================================================
// Sustained-Noise DSP State Machine, Pacing & Clean Game Reset
// ============================================================================
function weatherHazeIntensity() {
  if (state.isTooLoud) {
    return Math.max(0.35, Math.min(1.0, 0.35 + 0.65 * state.overageAcc));
  }
  if (state.overageAcc <= 0.35) return 0.0;
  return ((state.overageAcc - 0.35) / 0.65) * 0.42;
}

function resetSpawnTimerForBiome() {
  const resting = state.herds[state.biome].filter(c => !c.isFleeing).length;
  state.hasSpawnedFirst = resting > 0;
  state.quietProgress = 0.0;
  state.firstSpawnTarget = state.useDemoMode ? 4.3 : (7.0 + Math.random() * 3.0);
}

function resetQuietGame(announceToast = false) {
  state.herds = createEmptyHerds();
  state.overageAcc = 0.0;
  state.isTooLoud = false;
  state.loudSustained = 0.0;
  state.runawayWave = 0;
  resetSpawnTimerForBiome();
  renderBiomeTabs();
  if (announceToast) {
    showToast('Quiet game reset — stay calm for new visitors!', 3.2);
  } else {
    state.toastText = '';
    state.toastUntil = 0;
  }
}

function resetSpottedCollection() {
  state.spotted.clear();
  saveSpotted();
  updateCollectionBadges();
  showToast('Spotted Friends collection reset to 0.', 3.0);
}

function stepEngine(dt) {
  state.elapsed += dt;

  if (state.calPhase === 'silence' || state.calPhase === 'talking') {
    const db = measureCurrentDB();
    if (state.calPhase === 'silence') state.calSilenceSamples.push(db);
    else state.calTalkSamples.push(db);

    state.calRemaining -= dt;
    if (state.calRemaining <= 0) {
      if (state.calPhase === 'silence') {
        state.calPhase = 'talking';
        state.calRemaining = 5.0;
      } else {
        const trimmedMean = arr => {
          if (!arr.length) return -50;
          const s = [...arr].sort((a, b) => a - b);
          const trim = Math.floor(s.length * 0.1);
          const slice = s.slice(trim, s.length - trim || s.length);
          return slice.reduce((a, b) => a + b, 0) / slice.length;
        };
        const sil = trimmedMean(state.calSilenceSamples);
        const talk = Math.max(sil + 15.0, trimmedMean(state.calTalkSamples));
        state.calibration = { silenceDB: sil, talkingDB: talk, isCalibrated: true };
        state.calPhase = 'done';
        saveSettings();
        if (!state.isListening && !state.useDemoMode) stopRealMicrophone();
      }
    }
    updateCalibrationModalUI();
  }

  let rawNorm = state.demoLevel + Math.sin(state.elapsed * 3.6) * 0.01;
  if (!state.useDemoMode && analyser) {
    rawNorm = normalizeDB(measureCurrentDB());
  }
  rawNorm = Math.min(1.0, Math.max(0.0, rawNorm));

  const tc = rawNorm > state.smoothedLevel ? 0.18 : 0.35;
  const alpha = 1.0 - Math.exp(-dt / tc);
  state.smoothedLevel += (rawNorm - state.smoothedLevel) * alpha;

  if (!state.isListening) return;

  const herd = state.herds[state.biome];
  const restingCount = herd.filter(c => !c.isFleeing).length;
  const excess = state.smoothedLevel - state.threshold;

  if (excess > 0) {
    const severity = Math.min(1.0, Math.max(0.0, (excess - 0.02) / 0.28));
    const requiredSec = 6.0 - severity * 5.0;
    state.overageAcc = Math.min(1.0, state.overageAcc + dt / Math.max(0.8, requiredSec));

    if (!state.isTooLoud && state.overageAcc >= 1.0) {
      state.isTooLoud = true;
      state.loudSustained = 0.0;
      state.runawayWave = 1;
      if (state.tooLoudBehavior === 'runAway') triggerFlee(1);
    } else if (state.isTooLoud) {
      state.loudSustained += dt;
      if (state.tooLoudBehavior === 'runAway' && state.loudSustained >= 5.0) {
        state.loudSustained -= 5.0;
        state.runawayWave += 1;
        const count = Math.min(2, Math.max(1, Math.floor((state.runawayWave + 1) / 2)));
        triggerFlee(count);
      }
    }
  } else {
    const decaySec = state.isTooLoud ? 3.0 : 2.0;
    state.overageAcc = Math.max(0.0, state.overageAcc - dt / decaySec);
    if (state.isTooLoud && state.overageAcc <= 0.001) {
      state.overageAcc = 0.0;
      state.isTooLoud = false;
      state.loudSustained = 0.0;
      state.runawayWave = 0;
    }
  }

  if (!state.isTooLoud && excess <= 0.02) {
    if (restingCount < 14) {
      state.quietProgress += dt;
      const target = state.hasSpawnedFirst ? state.spawnInterval : state.firstSpawnTarget;
      if (state.quietProgress >= target) {
        state.quietProgress = 0.0;
        state.hasSpawnedFirst = true;
        spawnVisitor();
      }
    }
  } else if (state.isTooLoud && state.tooLoudBehavior === 'runAway') {
    state.quietProgress = Math.max(0.0, state.quietProgress - dt * 0.5);
  }

  state.herds[state.biome] = herd.filter(c => {
    if (!c.isFleeing) return true;
    return (state.elapsed - c.fleeStart) / 2.2 < 1.0;
  });
}

function spawnVisitor() {
  const pool = SPECIES.filter(s => s.biome === state.biome);
  const herd = state.herds[state.biome];
  const activeIDs = new Set(herd.filter(c => !c.isFleeing).map(c => c.species.id));

  const weights = pool.map(sp => RARITY_WEIGHT[sp.rarity] * (activeIDs.has(sp.id) ? 0.35 : 1.0));
  let ticket = Math.random() * weights.reduce((a, b) => a + b, 0);
  let chosen = pool[0];
  for (let i = 0; i < pool.length; i++) {
    ticket -= weights[i];
    if (ticket <= 0) { chosen = pool[i]; break; }
  }

  let yMin = 0.66, yMax = 0.85;
  if (chosen.zone === 'sky') {
    yMin = 0.20; yMax = state.biome === 'deepSpace' ? 0.46 : 0.38;
  } else if (chosen.zone === 'mid') {
    yMin = (state.biome === 'coralReef' || state.biome === 'deepSpace') ? 0.38 : 0.50;
    yMax = 0.68;
  } else if (state.biome === 'deepSpace') {
    yMin = 0.62; yMax = 0.82;
  }

  let bestX = 0.5, bestY = (yMin + yMax) * 0.5, bestDist = -1;
  for (let k = 0; k < 14; k++) {
    const cx = 0.13 + Math.random() * 0.74;
    const cy = yMin + Math.random() * (yMax - yMin);
    let minD = 99;
    for (const other of herd) {
      const d = Math.hypot(other.x - cx, (other.y - cy) * 1.3);
      if (d < minD) minD = d;
    }
    if (minD > bestDist) { bestDist = minD; bestX = cx; bestY = cy; }
  }

  herd.push({
    species: chosen,
    x: bestX,
    y: bestY,
    facingRight: Math.random() < 0.5,
    seed: Math.random() * Math.PI * 2,
    spawnedAt: state.elapsed,
    isFleeing: false,
    fleeStart: 0
  });

  state.spotted.add(chosen.id);
  saveSpotted();
  updateCollectionBadges();

  const rareSuffix = chosen.rarity === 'Rare' ? ' ✨ RARE!' : '';
  showToast(`${chosen.name} came out to visit!${rareSuffix}`, 4.4);
}

function triggerFlee(count) {
  const herd = state.herds[state.biome];
  let rem = count;
  for (let i = herd.length - 1; i >= 0 && rem > 0; i--) {
    if (!herd[i].isFleeing) {
      herd[i].isFleeing = true;
      herd[i].fleeStart = state.elapsed;
      herd[i].facingRight = herd[i].x >= 0.5;
      rem--;
    }
  }
}

function showToast(text, durationSec) {
  state.toastText = text;
  state.toastUntil = state.elapsed + durationSec;
}

// ============================================================================
// Layered 60fps Canvas Vector Scene & 132 Creatures (11 Biomes)
// ============================================================================
const canvas = document.getElementById('habitatCanvas');
const ctx = canvas.getContext('2d');

function resizeCanvas() {
  const dpr = Math.min(window.devicePixelRatio || 1, 2);
  canvas.width = Math.max(320, Math.floor(window.innerWidth * dpr));
  canvas.height = Math.max(320, Math.floor(window.innerHeight * dpr));
}
window.addEventListener('resize', resizeCanvas);

function drawStarfield(w, h, count, maxYFactor, clock) {
  for (let i = 0; i < count; i++) {
    const seed = i * 97 + 13;
    const sx = (Math.sin(seed) * 0.5 + 0.5) * w;
    const sy = (Math.cos(seed * 1.7) * 0.5 + 0.5) * h * maxYFactor;
    const tw = 0.30 + 0.70 * (0.5 + 0.5 * Math.sin(clock * (1.2 + (i % 5) * 0.35) + seed));
    ctx.fillStyle = `rgba(255,255,255,${tw.toFixed(2)})`;
    ctx.beginPath();
    ctx.arc(sx, sy, (i % 7 === 0) ? 2.6 : 1.5, 0, Math.PI * 2);
    ctx.fill();
  }
}

function drawHabitat(nowSec) {
  const w = canvas.width;
  const h = canvas.height;
  const b = BIOMES[state.biome];
  const isPausedFreeze = state.isTooLoud && state.tooLoudBehavior === 'pauseScene';
  const clock = isPausedFreeze ? state.loudSustained : nowSec;

  // 1. Sky Gradient
  const grad = ctx.createLinearGradient(0, 0, 0, h * 0.78);
  grad.addColorStop(0, b.skyTop);
  grad.addColorStop(1, b.skyBottom);
  ctx.fillStyle = grad;
  ctx.fillRect(0, 0, w, h);

  if (state.biome === 'savanna' || state.biome === 'thanksgiving') {
    ctx.fillStyle = 'rgba(255, 242, 194, 0.72)';
    ctx.beginPath();
    ctx.arc(w * 0.76, h * 0.28, Math.min(w, h) * 0.13, 0, Math.PI * 2);
    ctx.fill();
  } else if (state.biome === 'coralReef') {
    ctx.fillStyle = 'rgba(255,255,255,0.07)';
    for (let i = 0; i < 5; i++) {
      const xb = w * (0.14 + i * 0.19) + Math.sin(clock * 0.45 + i) * 20;
      ctx.beginPath();
      ctx.moveTo(xb, 0); ctx.lineTo(xb + w * 0.06, 0); ctx.lineTo(xb + w * 0.14, h * 0.82); ctx.lineTo(xb - w * 0.03, h * 0.82);
      ctx.closePath(); ctx.fill();
    }
  } else if (state.biome === 'woodlandForest') {
    ctx.fillStyle = 'rgba(247, 232, 164, 0.08)';
    for (let i = 0; i < 4; i++) {
      const xb = w * (0.16 + i * 0.22);
      ctx.beginPath();
      ctx.moveTo(xb, 0); ctx.lineTo(xb + w * 0.07, 0); ctx.lineTo(xb + w * 0.17, h * 0.80); ctx.lineTo(xb + w * 0.02, h * 0.80);
      ctx.closePath(); ctx.fill();
    }
  } else if (state.biome === 'deepSpace') {
    drawStarfield(w, h, 64, 0.86, clock);
  } else if (state.biome === 'prehistoric') {
    ctx.fillStyle = 'rgba(255, 243, 196, 0.68)';
    ctx.beginPath(); ctx.arc(w * 0.22, h * 0.24, Math.min(w, h) * 0.11, 0, Math.PI * 2); ctx.fill();
    ctx.fillStyle = 'rgba(78, 84, 92, 0.85)';
    ctx.beginPath();
    ctx.moveTo(w * 0.60, h * 0.65); ctx.lineTo(w * 0.74, h * 0.36); ctx.lineTo(w * 0.79, h * 0.36); ctx.lineTo(w * 0.93, h * 0.65);
    ctx.closePath(); ctx.fill();
    for (let p = 0; p < 3; p++) {
      const drift = (clock * 0.12 + p * 0.33) % 1.0;
      ctx.fillStyle = `rgba(255,255,255,${((1 - drift) * 0.38).toFixed(2)})`;
      ctx.beginPath(); ctx.ellipse(w * 0.765 + drift * 28, h * 0.33 - drift * 55, 22 + drift * 12, 13 + drift * 6, 0, 0, Math.PI * 2); ctx.fill();
    }
  } else if (state.biome === 'mythicalRealm' || state.biome === 'halloween') {
    drawStarfield(w, h, 34, 0.55, clock);
    const mr = Math.min(w, h) * (state.biome === 'halloween' ? 0.15 : 0.12);
    const moonCol = state.biome === 'halloween' ? '255, 210, 105' : '255, 248, 232';
    ctx.fillStyle = `rgba(${moonCol}, 0.22)`;
    ctx.beginPath(); ctx.arc(w * 0.78, h * 0.24, mr * 1.28, 0, Math.PI * 2); ctx.fill();
    ctx.fillStyle = `rgba(${moonCol}, 0.88)`;
    ctx.beginPath(); ctx.arc(w * 0.78, h * 0.24, mr, 0, Math.PI * 2); ctx.fill();
  } else if (state.biome === 'christmasTheme') {
    drawStarfield(w, h, 42, 0.58, clock);
    for (let band = 0; band < 3; band++) {
      const yOff = h * (0.14 + band * 0.08);
      const wave = Math.sin(clock * 0.5 + band) * 22;
      ctx.strokeStyle = band === 1 ? 'rgba(124, 245, 201, 0.22)' : 'rgba(92, 224, 216, 0.16)';
      ctx.lineWidth = Math.max(18, h * 0.042);
      ctx.lineCap = 'round';
      ctx.beginPath();
      ctx.moveTo(0, yOff);
      ctx.quadraticCurveTo(w * 0.28, yOff - 28 + wave, w * 0.55, yOff + wave);
      ctx.quadraticCurveTo(w * 0.80, yOff + 32 - wave, w, yOff - 10);
      ctx.stroke();
    }
  } else if (state.biome === 'pokemon' || state.biome === 'dogMan' || state.biome === 'catKidClub') {
    for (let c = 0; c < 3; c++) {
      const cx = ((clock * 14 + c * (w * 0.36)) % (w + 220)) - 110;
      const cy = h * (0.14 + c * 0.08);
      ctx.fillStyle = 'rgba(255,255,255,0.68)';
      ctx.beginPath(); ctx.ellipse(cx, cy, w * 0.07, h * 0.032, 0, 0, Math.PI * 2); ctx.fill();
      ctx.beginPath(); ctx.ellipse(cx + w * 0.03, cy - h * 0.015, w * 0.045, h * 0.03, 0, 0, Math.PI * 2); ctx.fill();
    }
    if (state.biome === 'dogMan') {
      // Supa City skyline behind hill
      [[0.62, 0.07, 0.22], [0.70, 0.08, 0.28], [0.80, 0.07, 0.20], [0.88, 0.06, 0.25]].forEach(([xf, bw, bh]) => {
        ctx.fillStyle = 'rgba(61, 107, 168, 0.48)';
        ctx.fillRect(w * xf, h * (0.65 - bh), w * bw, h * bh);
      });
    }
  } else if (state.biome === 'moana') {
    const sr = Math.min(w, h) * 0.12;
    ctx.fillStyle = 'rgba(255, 244, 184, 0.78)';
    ctx.beginPath(); ctx.arc(w * 0.78, h * 0.22, sr, 0, Math.PI * 2); ctx.fill();
    for (let c = 0; c < 2; c++) {
      const cx = ((clock * 10 + c * (w * 0.44)) % (w + 220)) - 110;
      ctx.fillStyle = 'rgba(255,255,255,0.62)';
      ctx.beginPath(); ctx.ellipse(cx, h * (0.15 + c * 0.09), w * 0.075, h * 0.03, 0, 0, Math.PI * 2); ctx.fill();
    }
    ctx.fillStyle = 'rgba(16, 152, 184, 0.85)';
    ctx.fillRect(0, h * 0.48, w, h * 0.20);
    ctx.fillStyle = 'rgba(42, 133, 78, 0.88)';
    ctx.beginPath();
    ctx.moveTo(w * 0.58, h * 0.56);
    ctx.quadraticCurveTo(w * 0.68, h * 0.34, w * 0.76, h * 0.32);
    ctx.quadraticCurveTo(w * 0.84, h * 0.38, w * 0.94, h * 0.56);
    ctx.closePath();
    ctx.fill();
  }

  // 2. Rolling Ground
  ctx.fillStyle = b.ground;
  ctx.beginPath();
  ctx.moveTo(0, h * 0.64);
  ctx.quadraticCurveTo(w * 0.25, h * 0.57, w * 0.52, h * 0.62);
  ctx.quadraticCurveTo(w * 0.78, h * 0.68, w, h * 0.64);
  ctx.lineTo(w, h); ctx.lineTo(0, h); ctx.closePath();
  ctx.fill();

  if (state.biome === 'savanna') {
    ctx.fillStyle = 'rgba(103, 168, 189, 0.72)';
    ctx.beginPath(); ctx.ellipse(w * 0.72, h * 0.78, w * 0.17, h * 0.055, 0, 0, Math.PI * 2); ctx.fill();
    const tx = w * 0.18, ty = h * 0.44;
    ctx.strokeStyle = '#4A321F'; ctx.lineWidth = Math.max(5, w * 0.008); ctx.lineCap = 'round';
    ctx.beginPath(); ctx.moveTo(tx, h * 0.63); ctx.lineTo(tx + 8, ty); ctx.stroke();
    ctx.fillStyle = 'rgba(94, 69, 38, 0.90)';
    ctx.beginPath(); ctx.ellipse(tx + 6, ty - 8, w * 0.095, h * 0.032, 0, 0, Math.PI * 2); ctx.fill();
  } else if (state.biome === 'coralReef') {
    ctx.fillStyle = 'rgba(217, 107, 120, 0.65)';
    ctx.beginPath(); ctx.ellipse(w * 0.16, h * 0.65, w * 0.11, h * 0.09, 0, 0, Math.PI * 2); ctx.fill();
    ctx.fillStyle = 'rgba(138, 95, 184, 0.60)';
    ctx.beginPath(); ctx.ellipse(w * 0.84, h * 0.66, w * 0.10, h * 0.08, 0, 0, Math.PI * 2); ctx.fill();
    ctx.strokeStyle = 'rgba(255,255,255,0.38)'; ctx.lineWidth = 1.5;
    for (let i = 0; i < 14; i++) {
      const bx = w * (0.08 + i * 0.068) + Math.sin(clock + i) * 7;
      const by = h * (0.86 - ((clock * 0.075 + i * 0.19) % 1.0) * 0.75);
      ctx.beginPath(); ctx.arc(bx, by, 3.8, 0, Math.PI * 2); ctx.stroke();
    }
  } else if (state.biome === 'woodlandForest') {
    [0.09, 0.25, 0.78, 0.91].forEach(tf => {
      const x = w * tf;
      ctx.fillStyle = 'rgba(38, 59, 45, 0.68)'; ctx.fillRect(x - w * 0.014, h * 0.18, w * 0.028, h * 0.47);
      ctx.fillStyle = 'rgba(30, 56, 41, 0.82)'; ctx.beginPath(); ctx.ellipse(x, h * 0.18, w * 0.075, h * 0.11, 0, 0, Math.PI * 2); ctx.fill();
    });
    for (let f = 0; f < 12; f++) {
      const fx = w * (0.10 + f * 0.075) + Math.sin(clock * 0.9 + f) * 14;
      const fy = h * (0.40 + (f % 3) * 0.11) + Math.cos(clock * 1.1 + f) * 9;
      const glow = 0.3 + 0.7 * (0.5 + 0.5 * Math.sin(clock * 2.4 + f));
      ctx.fillStyle = `rgba(245, 233, 126, ${(glow * 0.85).toFixed(2)})`;
      ctx.beginPath(); ctx.arc(fx, fy, 3.8, 0, Math.PI * 2); ctx.fill();
    }
  } else if (state.biome === 'deepSpace') {
    ctx.fillStyle = 'rgba(106, 63, 160, 0.22)'; ctx.beginPath(); ctx.ellipse(w * 0.30, h * 0.24, w * 0.18, h * 0.11, -0.2, 0, Math.PI * 2); ctx.fill();
    ctx.fillStyle = 'rgba(47, 111, 163, 0.20)'; ctx.beginPath(); ctx.ellipse(w * 0.68, h * 0.30, w * 0.16, h * 0.10, 0.2, 0, Math.PI * 2); ctx.fill();
  } else if (state.biome === 'prehistoric') {
    ctx.fillStyle = 'rgba(82, 153, 163, 0.74)';
    ctx.beginPath(); ctx.ellipse(w * 0.66, h * 0.78, w * 0.20, h * 0.06, 0, 0, Math.PI * 2); ctx.fill();
    const cx = w * 0.14;
    ctx.fillStyle = '#5C402B'; ctx.fillRect(cx - 7, h * 0.43, 14, h * 0.22);
    ctx.fillStyle = 'rgba(46, 92, 54, 0.90)';
    [-0.7, -0.35, 0, 0.35, 0.7].forEach(ang => {
      const dx = Math.cos(ang - Math.PI / 2) * (w * 0.05), dy = Math.sin(ang - Math.PI / 2) * (h * 0.04);
      ctx.beginPath(); ctx.ellipse(cx + dx, h * 0.43 + dy, w * 0.042, h * 0.016, ang * 0.5, 0, Math.PI * 2); ctx.fill();
    });
  } else if (state.biome === 'mythicalRealm') {
    [[0.13, 0.20, 'rgba(200, 140, 255, 0.66)'], [0.17, 0.14, 'rgba(124, 232, 255, 0.66)'], [0.85, 0.18, 'rgba(255, 166, 226, 0.66)']].forEach(([xf, shf, col]) => {
      const bx = w * xf, by = h * 0.64, sh = h * shf;
      ctx.fillStyle = col; ctx.beginPath(); ctx.moveTo(bx - w * 0.016, by); ctx.lineTo(bx, by - sh); ctx.lineTo(bx + w * 0.016, by); ctx.closePath(); ctx.fill();
    });
    ctx.fillStyle = 'rgba(155, 232, 245, 0.48)';
    ctx.beginPath(); ctx.ellipse(w * 0.51, h * 0.79, w * 0.17, h * 0.05, 0, 0, Math.PI * 2); ctx.fill();
    for (let s = 0; s < 14; s++) {
      const sx = w * (0.08 + s * 0.065) + Math.sin(clock * 0.8 + s) * 11;
      const sy = h * (0.34 + (s % 4) * 0.11) + Math.cos(clock + s) * 8;
      const pulse = 0.3 + 0.7 * (0.5 + 0.5 * Math.sin(clock * 2.6 + s));
      ctx.fillStyle = `rgba(255, 242, 173, ${(pulse * 0.88).toFixed(2)})`;
      ctx.beginPath(); ctx.arc(sx, sy, 3.4, 0, Math.PI * 2); ctx.fill();
    }
  } else if (state.biome === 'christmasTheme') {
    const treeX = w * 0.16, treeBaseY = h * 0.66, unitH = h * 0.0014;
    for (let tier = 0; tier < 3; tier++) {
      const tw = (112 - tier * 24) * unitH * 520;
      const topY = treeBaseY - (130 + tier * 38) * unitH * 460;
      const botY = treeBaseY - (tier * 42) * unitH * 460;
      ctx.fillStyle = '#1E5E3E';
      ctx.beginPath(); ctx.moveTo(treeX - tw * 0.5, botY); ctx.lineTo(treeX, topY); ctx.lineTo(treeX + tw * 0.5, botY); ctx.closePath(); ctx.fill();
    }
    ctx.fillStyle = '#FFE066';
    ctx.beginPath(); ctx.arc(treeX, treeBaseY - 212 * unitH * 460, Math.max(7, h * 0.016), 0, Math.PI * 2); ctx.fill();
    [[-18, -42, '#FF4D4D'], [16, -54, '#FFD93D'], [-10, -96, '#5CD6FF'], [12, -112, '#FF5E7E'], [0, -150, '#FFE066']].forEach(([ox, oy, col], idx) => {
      ctx.save(); ctx.globalAlpha = 0.55 + 0.45 * (0.5 + 0.5 * Math.sin(clock * 3.0 + idx));
      ctx.fillStyle = col; ctx.beginPath(); ctx.arc(treeX + ox * unitH * 460, treeBaseY + oy * unitH * 460, Math.max(3.5, h * 0.007), 0, Math.PI * 2); ctx.fill();
      ctx.restore();
    });
    const cabW = w * 0.07, cabH = h * 0.075, cabX = w * 0.80, cabY = h * 0.57;
    ctx.fillStyle = '#6E4730'; ctx.fillRect(cabX, cabY, cabW, cabH);
    ctx.fillStyle = '#F2F7FC'; ctx.beginPath(); ctx.moveTo(cabX - cabW * 0.14, cabY); ctx.lineTo(cabX + cabW * 0.5, cabY - cabH * 0.6); ctx.lineTo(cabX + cabW * 1.14, cabY); ctx.closePath(); ctx.fill();
    ctx.fillStyle = '#FFD97D'; ctx.fillRect(cabX + cabW * 0.22, cabY + cabH * 0.28, cabW * 0.25, cabH * 0.36);
    ctx.fillStyle = 'rgba(255, 255, 255, 0.78)';
    for (let fl = 0; fl < 28; fl++) {
      const fx = ((w * (fl / 28)) + Math.sin(clock * 0.7 + fl) * 18 + w) % w;
      const fy = ((clock * 0.055 + fl * 0.13) % 1.0) * h;
      ctx.beginPath(); ctx.arc(fx, fy, 2.4, 0, Math.PI * 2); ctx.fill();
    }
  } else if (state.biome === 'halloween') {
    const mw = w * 0.08, mh = h * 0.18, mx = w * 0.13, my = h * 0.45;
    ctx.fillStyle = '#171226';
    ctx.fillRect(mx, my, mw, mh);
    tri(mx - mw * 0.15, my, mx + mw * 0.5, my - mh * 0.45, mx + mw * 1.15, my, '#171226');
    ctx.fillStyle = '#FFB84D';
    ctx.fillRect(mx + mw * 0.18, my + mh * 0.22, mw * 0.20, mh * 0.26);
    ctx.fillRect(mx + mw * 0.60, my + mh * 0.22, mw * 0.20, mh * 0.26);
  } else if (state.biome === 'thanksgiving') {
    const bw = w * 0.09, bh = h * 0.15, bx = w * 0.13, by = h * 0.49;
    ctx.fillStyle = '#A83228'; ctx.fillRect(bx, by, bw, bh);
    tri(bx - bw * 0.12, by, bx + bw * 0.5, by - bh * 0.45, bx + bw * 1.12, by, '#6B221C');
    ctx.strokeStyle = 'rgba(255,255,255,0.85)'; ctx.lineWidth = 2.5;
    ctx.strokeRect(bx + bw * 0.30, by + bh * 0.35, bw * 0.40, bh * 0.62);
    for (let lf = 0; lf < 16; lf++) {
      const lx = ((w * (lf / 16)) + Math.sin(clock * 0.9 + lf) * 24 + w) % w;
      const ly = ((clock * 0.06 + lf * 0.17) % 0.85) * h;
      ctx.fillStyle = (lf % 2 === 0) ? 'rgba(224, 90, 43, 0.85)' : 'rgba(242, 184, 48, 0.85)';
      ctx.beginPath(); ctx.ellipse(lx, ly, 5, 3, lf, 0, Math.PI * 2); ctx.fill();
    }
  } else if (state.biome === 'pokemon') {
    const px = w * 0.16, py = h * 0.57, pr = Math.max(20, Math.min(w, h) * 0.045);
    ctx.fillStyle = '#FFFFFF'; ctx.beginPath(); ctx.arc(px, py, pr, 0, Math.PI * 2); ctx.fill();
    ctx.fillStyle = '#E63939'; ctx.beginPath(); ctx.arc(px, py, pr, Math.PI, Math.PI * 2); ctx.closePath(); ctx.fill();
    ctx.fillStyle = '#242428'; ctx.fillRect(px - pr, py - 3, pr * 2, 6);
    ctx.fillStyle = '#FFFFFF'; ctx.beginPath(); ctx.arc(px, py, pr * 0.32, 0, Math.PI * 2); ctx.fill();
    ctx.strokeStyle = '#242428'; ctx.lineWidth = 3; ctx.beginPath(); ctx.arc(px, py, pr * 0.32, 0, Math.PI * 2); ctx.stroke();
  } else if (state.biome === 'dogMan') {
    const dw = w * 0.085, dh = h * 0.15, dx = w * 0.13, dy = h * 0.49;
    ctx.fillStyle = '#C97D3E'; ctx.fillRect(dx, dy, dw, dh);
    tri(dx - dw * 0.15, dy, dx + dw * 0.5, dy - dh * 0.48, dx + dw * 1.15, dy, '#2B66C4');
    oval(dx + dw * 0.5, dy + dh * 0.62, dw * 0.20, dh * 0.36, '#241B14');
    oval(dx + dw * 0.5, dy - dh * 0.20, dw * 0.09, dh * 0.10, '#F5CE42');
    ctx.fillStyle = '#E03A3A';
    ctx.fillRect(w * 0.85, h * 0.59, Math.max(12, w * 0.015), Math.max(22, h * 0.04));
  } else if (state.biome === 'moana') {
    ctx.fillStyle = 'rgba(28, 200, 216, 0.78)';
    ctx.beginPath(); ctx.ellipse(w * 0.70, h * 0.77, w * 0.22, h * 0.07, 0, 0, Math.PI * 2); ctx.fill();
    ctx.strokeStyle = '#7A4E2D'; ctx.lineWidth = Math.max(8, w * 0.011); ctx.lineCap = 'round';
    ctx.beginPath(); ctx.moveTo(w * 0.12, h * 0.65); ctx.quadraticCurveTo(w * 0.11, h * 0.48, w * 0.18, h * 0.34); ctx.stroke();
    const cx = w * 0.18, cy = h * 0.34;
    ctx.strokeStyle = '#2E8F46'; ctx.lineWidth = Math.max(6, w * 0.008);
    [-2.4, -1.6, -0.7, 0.2, 0.9].forEach(ang => {
      const fx = cx + Math.cos(ang) * (w * 0.055), fy = cy + Math.sin(ang) * (h * 0.045) + 8;
      ctx.beginPath(); ctx.moveTo(cx, cy); ctx.quadraticCurveTo((cx + fx) * 0.5, Math.min(cy, fy) - 16, fx, fy); ctx.stroke();
    });
    oval(cx - 4, cy + 4, 5, 5, '#5C381E'); oval(cx + 5, cy + 6, 5, 5, '#5C381E');
  } else if (state.biome === 'catKidClub') {
    ctx.fillStyle = 'rgba(69, 182, 219, 0.78)';
    ctx.beginPath(); ctx.ellipse(w * 0.69, h * 0.78, w * 0.19, h * 0.06, 0, 0, Math.PI * 2); ctx.fill();
    oval(w * 0.61, h * 0.77, 17, 6.5, '#44A84E'); oval(w * 0.75, h * 0.79, 19, 7, '#44A84E');
    const cx = w * 0.10, cy = h * 0.49, cw = Math.max(76, w * 0.09), ch = Math.max(46, h * 0.10);
    ctx.fillStyle = '#F4F6F8'; ctx.strokeStyle = '#181414'; ctx.lineWidth = 2.4;
    ctx.beginPath(); ctx.roundRect(cx, cy, cw, ch, 14); ctx.fill();
    ctx.fillStyle = '#38A3C7'; ctx.fillRect(cx + 2, cy + ch * 0.50, cw - 4, ch * 0.28);
    ctx.beginPath(); ctx.roundRect(cx, cy, cw, ch, 14); ctx.stroke();
    ctx.fillStyle = '#FFF099'; ctx.fillRect(cx + cw * 0.20, cy + ch * 0.18, cw * 0.26, ch * 0.28);
    oval(cx + cw * 0.50, cy + ch, 10, 10, '#2B2D33');
    ctx.fillStyle = '#8B929E'; ctx.beginPath(); ctx.ellipse(w * 0.86, h * 0.62, 22, 13, 0, 0, Math.PI * 2); ctx.fill(); ctx.stroke();
  }

  // 3. Depth-Sorted Shy Creatures
  const herd = [...state.herds[state.biome]].sort((a, b) => a.y - b.y);
  for (const c of herd) {
    drawCreature(c, w, h, isPausedFreeze);
  }

  // 4. Foreground Grass / Accents
  if (state.biome !== 'deepSpace') {
    const bladeColors = {
      savanna: 'rgba(168, 120, 40, 0.55)',
      coralReef: 'rgba(47, 143, 109, 0.55)',
      woodlandForest: 'rgba(30, 54, 36, 0.62)',
      prehistoric: 'rgba(46, 84, 41, 0.62)',
      mythicalRealm: 'rgba(122, 217, 196, 0.45)',
      christmasTheme: 'rgba(43, 107, 74, 0.50)',
      halloween: 'rgba(61, 46, 84, 0.60)',
      thanksgiving: 'rgba(186, 120, 48, 0.58)',
      pokemon: 'rgba(46, 140, 64, 0.65)',
      dogMan: 'rgba(59, 133, 50, 0.55)',
      moana: 'rgba(46, 158, 91, 0.52)',
      catKidClub: 'rgba(62, 148, 56, 0.58)'
    };
    ctx.strokeStyle = bladeColors[state.biome] || 'rgba(46, 84, 41, 0.55)';
    ctx.lineWidth = Math.max(3, w * 0.0045);
    ctx.lineCap = 'round';
    for (let i = 0; i < 18; i++) {
      const x = w * (i / 17);
      const sway = Math.sin(clock * 1.35 + i * 0.7) * 9;
      ctx.beginPath();
      ctx.moveTo(x, h);
      ctx.quadraticCurveTo(x + sway * 0.4, h * 0.95, x + sway, h * 0.90);
      ctx.stroke();
    }
  }

  // 5. Biome-Specific Too-Loud Weather Haze
  const haze = weatherHazeIntensity();
  if (haze > 0.01) {
    drawWeatherHaze(b.weatherStyle, haze, w, h, nowSec);
  }
}

function drawCreature(c, w, h, isPausedFreeze) {
  const sp = c.species;
  const entrance = Math.min(1.0, Math.max(0.0, (state.elapsed - c.spawnedAt) / 0.85));
  const eased = 1.0 - Math.pow(1.0 - entrance, 3);
  const flee = c.isFleeing ? Math.min(1.0, Math.max(0.0, (state.elapsed - c.fleeStart) / 2.2)) : 0.0;

  const u = Math.min(w, h) * 0.095 * sp.scale;
  let px = c.x * w;
  let py = c.y * h;

  const t = isPausedFreeze ? c.spawnedAt : state.elapsed;
  const phase = t * 2.15 + c.seed;

  if (!isPausedFreeze && !c.isFleeing) {
    if (state.biome === 'coralReef' || state.biome === 'deepSpace') {
      py += Math.sin(phase * 0.85) * (u * 0.14);
      px += Math.cos(phase * 0.55) * (u * 0.10);
    } else if (sp.zone === 'sky') {
      py += Math.sin(phase * 1.1) * (u * 0.13);
      px += Math.cos(phase * 0.6) * (u * 0.08);
    } else {
      py += Math.abs(Math.sin(phase * 0.7)) * (u * 0.045);
    }
  }

  let alpha = eased;
  if (c.isFleeing) {
    if (state.biome === 'deepSpace') {
      alpha *= Math.max(0, 1 - flee);
      px += Math.sin(state.elapsed * 42 + c.seed) * (flee * 9);
    } else {
      const dir = c.facingRight ? 1 : -1;
      px += dir * w * 0.62 * Math.pow(flee, 1.45);
      py -= Math.abs(Math.sin(flee * Math.PI * 6)) * (u * 0.18);
      alpha *= Math.max(0, 1 - Math.pow(flee, 2.2));
    }
  }
  if (alpha <= 0.01) return;

  ctx.save();
  ctx.globalAlpha = alpha;
  ctx.translate(px, py);
  const pop = 0.72 + 0.28 * eased;
  ctx.scale((c.facingRight ? 1 : -1) * pop, pop);

  if (state.biome !== 'coralReef' && state.biome !== 'deepSpace' && sp.zone !== 'sky') {
    ctx.fillStyle = state.biome === 'christmasTheme' ? 'rgba(111, 143, 175, 0.28)' : 'rgba(0,0,0,0.18)';
    ctx.beginPath();
    ctx.ellipse(0, u * 0.42, u * 0.46, u * 0.09, 0, 0, Math.PI * 2);
    ctx.fill();
  }

  drawArchetype(sp, u, phase, c.facingRight);
  ctx.restore();
}

function oval(x, y, rx, ry, color) {
  ctx.fillStyle = color;
  ctx.beginPath();
  ctx.ellipse(x, y, Math.max(0.5, rx), Math.max(0.5, ry), 0, 0, Math.PI * 2);
  ctx.fill();
}

function tri(x1, y1, x2, y2, x3, y3, color) {
  ctx.fillStyle = color;
  ctx.beginPath();
  ctx.moveTo(x1, y1);
  ctx.lineTo(x2, y2);
  ctx.lineTo(x3, y3);
  ctx.closePath();
  ctx.fill();
}

function eye(x, y, r, dark = '#1A181C') {
  oval(x, y, r, r, dark);
  oval(x + r * 0.25, y - r * 0.25, r * 0.35, r * 0.35, 'rgba(255,255,255,0.88)');
}

function legs(x1, x2, y, lw, lh, color) {
  ctx.fillStyle = color;
  ctx.beginPath();
  if (ctx.roundRect) {
    ctx.roundRect(x1, y, lw, lh, lw * 0.4);
    ctx.roundRect(x2, y, lw, lh, lw * 0.4);
  } else {
    ctx.rect(x1, y, lw, lh);
    ctx.rect(x2, y, lw, lh);
  }
  ctx.fill();
}

function drawDogManCharacter(sp, u, phase, facingRight = true) {
  const { p, s, a, arch } = sp;
  const ink = '#181414';
  const lw = Math.max(1.4, 0.028 * u);
  ctx.lineJoin = 'round';
  ctx.lineCap = 'round';

  const inkedOval = (cx, cy, rx, ry, fill, stroke = ink, w = lw) => {
    ctx.beginPath();
    ctx.ellipse(cx, cy, Math.max(0.5, rx), Math.max(0.5, ry), 0, 0, Math.PI * 2);
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = w; ctx.stroke(); }
  };

  const inkedRoundRect = (x, y, rw, rh, r, fill, stroke = ink, w = lw) => {
    ctx.beginPath();
    if (ctx.roundRect) ctx.roundRect(x, y, rw, rh, r);
    else ctx.rect(x, y, rw, rh);
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = w; ctx.stroke(); }
  };

  const inkedPoly = (pts, fill, stroke = ink, close = true, w = lw) => {
    ctx.beginPath();
    ctx.moveTo(pts[0][0], pts[0][1]);
    for (let i = 1; i < pts.length; i++) ctx.lineTo(pts[i][0], pts[i][1]);
    if (close) ctx.closePath();
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = w; ctx.stroke(); }
  };

  const pilkeyEye = (ex, ey, h = 0.055 * u) => {
    ctx.strokeStyle = ink;
    ctx.lineWidth = Math.max(1.6, 0.028 * u);
    ctx.beginPath();
    ctx.moveTo(ex, ey - h * 0.5);
    ctx.lineTo(ex, ey + h * 0.5);
    ctx.stroke();
  };

  const drawLabelUpright = (text, lx, ly, fontPx, color) => {
    ctx.save();
    ctx.translate(lx, ly);
    if (!facingRight) ctx.scale(-1, 1);
    ctx.fillStyle = color;
    ctx.font = `900 ${Math.max(6, fontPx)}px system-ui, -apple-system, sans-serif`;
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText(text, 0, 0);
    ctx.restore();
  };

  switch (arch) {
    case 'dogManHero':
    case 'barkKnight': {
      const isKnight = arch === 'barkKnight';
      if (isKnight) {
        ctx.beginPath();
        ctx.moveTo(-0.06 * u, -0.18 * u);
        ctx.quadraticCurveTo(-0.46 * u, -0.06 * u, -0.56 * u, 0.24 * u);
        ctx.quadraticCurveTo(-0.43 * u, 0.17 * u, -0.36 * u, 0.27 * u);
        ctx.quadraticCurveTo(-0.25 * u, 0.19 * u, -0.16 * u, 0.28 * u);
        ctx.lineTo(-0.04 * u, 0.14 * u);
        ctx.closePath();
        ctx.fillStyle = s; ctx.fill();
        ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();
      }

      const legCol = isKnight ? a : '#1C4580';
      const bootCol = isKnight ? s : '#5C3A24';
      inkedRoundRect(-0.15 * u, 0.12 * u, 0.11 * u, 0.22 * u, 0.04 * u, legCol);
      inkedRoundRect(0.03 * u, 0.12 * u, 0.11 * u, 0.22 * u, 0.04 * u, legCol);
      inkedOval(-0.08 * u, 0.36 * u, 0.08 * u, 0.045 * u, bootCol);
      inkedOval(0.10 * u, 0.36 * u, 0.08 * u, 0.045 * u, bootCol);

      const suitCol = isKnight ? a : s;
      inkedRoundRect(-0.25 * u, -0.15 * u, 0.10 * u, 0.23 * u, 0.05 * u, suitCol);
      inkedOval(-0.20 * u, 0.10 * u, 0.048 * u, 0.048 * u, isKnight ? s : '#F5CCA8');
      inkedRoundRect(-0.18 * u, -0.18 * u, 0.36 * u, 0.33 * u, 0.07 * u, suitCol);

      if (isKnight) {
        for (const [bx, by] of [[-0.055, -0.055], [-0.055, -0.022], [0.065, -0.055], [0.065, -0.022]]) {
          inkedOval(bx * u, by * u, 0.024 * u, 0.021 * u, '#FFFFFF', ink, lw * 0.75);
        }
        inkedRoundRect(-0.058 * u, -0.054 * u, 0.126 * u, 0.031 * u, 0.01 * u, '#FFFFFF', null);
        ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.7;
        ctx.beginPath();
        ctx.moveTo(-0.038 * u, -0.055 * u); ctx.lineTo(0.048 * u, -0.055 * u);
        ctx.moveTo(-0.038 * u, -0.022 * u); ctx.lineTo(0.048 * u, -0.022 * u);
        ctx.stroke();

        inkedRoundRect(-0.185 * u, 0.07 * u, 0.37 * u, 0.065 * u, 0.02 * u, '#FFD43B');
        inkedOval(0.01 * u, 0.102 * u, 0.045 * u, 0.038 * u, '#FFF3B0');
        drawLabelUpright('D', 0.01 * u, 0.104 * u, 0.052 * u, ink);
      } else {
        inkedPoly([[-0.11 * u, -0.18 * u], [-0.02 * u, -0.10 * u], [0.0 * u, -0.18 * u]], '#1E56A0');
        inkedPoly([[0.11 * u, -0.18 * u], [0.02 * u, -0.10 * u], [0.0 * u, -0.18 * u]], '#1E56A0');
        inkedRoundRect(-0.185 * u, 0.08 * u, 0.37 * u, 0.058 * u, 0.02 * u, '#222024');
        inkedRoundRect(-0.02 * u, 0.075 * u, 0.07 * u, 0.068 * u, 0.015 * u, a);
        inkedPoly([
          [0.04 * u, -0.12 * u], [0.12 * u, -0.12 * u], [0.13 * u, -0.05 * u],
          [0.08 * u, -0.01 * u], [0.03 * u, -0.05 * u]
        ], a);
      }

      inkedRoundRect(0.14 * u, -0.14 * u, 0.10 * u, 0.22 * u, 0.05 * u, suitCol);
      inkedOval(0.19 * u, 0.10 * u, 0.048 * u, 0.048 * u, isKnight ? s : '#F5CCA8');

      // Neck with Dog Man's surgical stitches
      inkedRoundRect(-0.09 * u, -0.255 * u, 0.18 * u, 0.095 * u, 0.03 * u, p);
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.85;
      ctx.beginPath();
      ctx.moveTo(-0.095 * u, -0.205 * u); ctx.lineTo(0.095 * u, -0.205 * u);
      for (const sx of [-0.06, -0.02, 0.02, 0.06]) {
        ctx.moveTo(sx * u, -0.23 * u); ctx.lineTo(sx * u, -0.18 * u);
      }
      ctx.stroke();

      // Seamless single-contour Dog Head + Long Rounded Snout
      ctx.beginPath();
      ctx.moveTo(-0.18 * u, -0.38 * u);
      ctx.bezierCurveTo(-0.19 * u, -0.55 * u, 0.07 * u, -0.56 * u, 0.11 * u, -0.45 * u);
      ctx.quadraticCurveTo(0.32 * u, -0.45 * u, 0.32 * u, -0.355 * u);
      ctx.quadraticCurveTo(0.32 * u, -0.265 * u, 0.11 * u, -0.265 * u);
      ctx.quadraticCurveTo(-0.17 * u, -0.25 * u, -0.18 * u, -0.38 * u);
      ctx.closePath();
      ctx.fillStyle = p; ctx.fill();
      ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();

      if (isKnight) {
        inkedPoly([[-0.15 * u, -0.49 * u], [-0.17 * u, -0.66 * u], [-0.05 * u, -0.53 * u]], s);
        inkedPoly([[-0.03 * u, -0.54 * u], [0.02 * u, -0.68 * u], [0.07 * u, -0.52 * u]], s);
        ctx.beginPath();
        ctx.moveTo(-0.18 * u, -0.38 * u);
        ctx.bezierCurveTo(-0.19 * u, -0.55 * u, 0.07 * u, -0.56 * u, 0.12 * u, -0.44 * u);
        ctx.lineTo(0.13 * u, -0.36 * u);
        ctx.quadraticCurveTo(0.02 * u, -0.34 * u, -0.18 * u, -0.38 * u);
        ctx.closePath();
        ctx.fillStyle = s; ctx.fill();
        ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();
        inkedOval(0.02 * u, -0.415 * u, 0.028 * u, 0.038 * u, '#FFFFFF');
        inkedOval(0.085 * u, -0.415 * u, 0.026 * u, 0.036 * u, '#FFFFFF');
      } else {
        pilkeyEye(0.03 * u, -0.425 * u, 0.055 * u);
        pilkeyEye(0.085 * u, -0.425 * u, 0.055 * u);
      }

      inkedOval(0.305 * u, -0.385 * u, 0.048 * u, 0.038 * u, '#181414');
      oval(0.292 * u, -0.397 * u, 0.014 * u, 0.009 * u, '#FFFFFF');
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.9;
      ctx.beginPath();
      ctx.moveTo(0.07 * u, -0.315 * u);
      ctx.quadraticCurveTo(0.18 * u, -0.28 * u, 0.26 * u, -0.32 * u);
      ctx.stroke();
      inkedOval(0.165 * u, -0.29 * u, 0.030 * u, 0.022 * u, '#F2798F', ink, lw * 0.75);
      for (const [dx, dy] of [[0.19, -0.355], [0.225, -0.345], [0.208, -0.375]]) {
        oval(dx * u, dy * u, 0.011 * u, 0.011 * u, ink);
      }

      ctx.save();
      ctx.translate(-0.11 * u, -0.38 * u);
      ctx.rotate(0.10);
      inkedOval(0, 0.095 * u, 0.062 * u, 0.145 * u, '#9A5B25');
      ctx.restore();

      if (!isKnight) {
        inkedPoly([
          [-0.18 * u, -0.505 * u], [-0.14 * u, -0.64 * u],
          [0.11 * u, -0.63 * u], [0.13 * u, -0.50 * u]
        ], s);
        inkedPoly([
          [0.02 * u, -0.505 * u], [0.23 * u, -0.485 * u],
          [0.20 * u, -0.45 * u], [-0.04 * u, -0.485 * u]
        ], '#182A4A');
        inkedRoundRect(-0.17 * u, -0.528 * u, 0.29 * u, 0.038 * u, 0.01 * u, '#182A4A');
        inkedPoly([
          [0.01 * u, -0.61 * u], [0.075 * u, -0.61 * u], [0.08 * u, -0.555 * u],
          [0.042 * u, -0.53 * u], [0.005 * u, -0.555 * u]
        ], a);
      }
      break;
    }

    case 'petey': {
      inkedPoly([
        [-0.15 * u, 0.08 * u], [-0.48 * u, -0.10 * u],
        [-0.45 * u, -0.17 * u], [-0.13 * u, 0.01 * u]
      ], p);
      for (const t of [0.32, 0.58, 0.82]) {
        const tx = (-0.14 - 0.32 * t) * u;
        const ty = (0.045 - 0.18 * t) * u;
        inkedRoundRect(tx - 0.016 * u, ty - 0.035 * u, 0.032 * u, 0.07 * u, 0.01 * u, s, null);
      }
      inkedPoly([
        [-0.15 * u, 0.08 * u], [-0.48 * u, -0.10 * u],
        [-0.45 * u, -0.17 * u], [-0.13 * u, 0.01 * u]
      ], null, ink);

      inkedRoundRect(-0.13 * u, 0.12 * u, 0.095 * u, 0.25 * u, 0.045 * u, p);
      inkedRoundRect(0.035 * u, 0.12 * u, 0.095 * u, 0.25 * u, 0.045 * u, p);
      ctx.fillStyle = s;
      ctx.fillRect(-0.125 * u, 0.22 * u, 0.085 * u, 0.032 * u);
      ctx.fillRect(0.04 * u, 0.22 * u, 0.085 * u, 0.032 * u);
      inkedOval(-0.075 * u, 0.37 * u, 0.07 * u, 0.038 * u, p);
      inkedOval(0.09 * u, 0.37 * u, 0.07 * u, 0.038 * u, p);

      inkedRoundRect(-0.23 * u, -0.15 * u, 0.085 * u, 0.24 * u, 0.04 * u, p);
      inkedRoundRect(0.145 * u, -0.15 * u, 0.085 * u, 0.24 * u, 0.04 * u, p);

      inkedRoundRect(-0.155 * u, -0.20 * u, 0.31 * u, 0.35 * u, 0.09 * u, p);
      ctx.fillStyle = s;
      for (const sy of [-0.12, -0.03, 0.06]) {
        ctx.beginPath();
        if (ctx.roundRect) ctx.roundRect(-0.14 * u, sy * u, 0.28 * u, 0.038 * u, 0.018 * u);
        else ctx.rect(-0.14 * u, sy * u, 0.28 * u, 0.038 * u);
        ctx.fill();
      }
      inkedRoundRect(-0.155 * u, -0.20 * u, 0.31 * u, 0.35 * u, 0.09 * u, null, ink);

      inkedPoly([[-0.19 * u, -0.45 * u], [-0.23 * u, -0.68 * u], [-0.05 * u, -0.51 * u]], p);
      inkedPoly([[0.05 * u, -0.51 * u], [0.22 * u, -0.68 * u], [0.19 * u, -0.45 * u]], p);
      inkedOval(0, -0.37 * u, 0.215 * u, 0.175 * u, p);
      ctx.fillStyle = s;
      ctx.fillRect(-0.045 * u, -0.53 * u, 0.025 * u, 0.055 * u);
      ctx.fillRect(0.015 * u, -0.53 * u, 0.025 * u, 0.055 * u);

      pilkeyEye(-0.04 * u, -0.39 * u, 0.06 * u);
      pilkeyEye(0.07 * u, -0.39 * u, 0.06 * u);
      ctx.strokeStyle = ink; ctx.lineWidth = lw;
      ctx.beginPath();
      ctx.moveTo(-0.09 * u, -0.44 * u); ctx.lineTo(-0.01 * u, -0.42 * u);
      ctx.moveTo(0.12 * u, -0.44 * u); ctx.lineTo(0.04 * u, -0.42 * u);
      ctx.stroke();

      inkedOval(0.02 * u, -0.335 * u, 0.034 * u, 0.026 * u, s);
      ctx.beginPath();
      ctx.moveTo(-0.06 * u, -0.275 * u);
      ctx.quadraticCurveTo(0.03 * u, -0.245 * u, 0.11 * u, -0.285 * u);
      ctx.stroke();

      ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.85;
      ctx.beginPath();
      for (const wy of [-0.39, -0.35, -0.31]) {
        ctx.moveTo(-0.18 * u, wy * u); ctx.lineTo(-0.33 * u, (wy - 0.015) * u);
      }
      for (const wy of [-0.36, -0.31]) {
        ctx.moveTo(0.18 * u, wy * u); ctx.lineTo(0.33 * u, (wy - 0.01) * u);
      }
      ctx.stroke();
      break;
    }

    case 'lilPetey':
    case 'catKid': {
      const isCatKid = arch === 'catKid';
      if (isCatKid) {
        inkedPoly([
          [-0.05 * u, -0.14 * u], [-0.48 * u, 0.10 * u],
          [-0.36 * u, 0.27 * u], [-0.04 * u, 0.15 * u]
        ], s);
      }

      ctx.strokeStyle = ink; ctx.lineWidth = 0.095 * u;
      ctx.beginPath();
      ctx.moveTo(-0.13 * u, 0.14 * u);
      ctx.quadraticCurveTo(-0.34 * u, 0.14 * u, -0.35 * u, -0.04 * u);
      ctx.stroke();
      ctx.strokeStyle = p; ctx.lineWidth = 0.062 * u;
      ctx.beginPath();
      ctx.moveTo(-0.13 * u, 0.14 * u);
      ctx.quadraticCurveTo(-0.34 * u, 0.14 * u, -0.35 * u, -0.04 * u);
      ctx.stroke();
      oval(-0.27 * u, 0.11 * u, 0.022 * u, 0.032 * u, ink);
      oval(-0.34 * u, 0.03 * u, 0.032 * u, 0.020 * u, ink);

      inkedRoundRect(-0.13 * u, 0.17 * u, 0.095 * u, 0.18 * u, 0.048 * u, p);
      inkedRoundRect(0.035 * u, 0.17 * u, 0.095 * u, 0.18 * u, 0.048 * u, p);

      inkedOval(0, 0.04 * u, 0.165 * u, 0.175 * u, p);
      ctx.fillStyle = ink;
      ctx.beginPath();
      if (ctx.roundRect) {
        ctx.roundRect(-0.13 * u, -0.02 * u, 0.26 * u, 0.036 * u, 0.018 * u);
        ctx.roundRect(-0.135 * u, 0.055 * u, 0.27 * u, 0.036 * u, 0.018 * u);
      } else {
        ctx.rect(-0.13 * u, -0.02 * u, 0.26 * u, 0.036 * u);
        ctx.rect(-0.135 * u, 0.055 * u, 0.27 * u, 0.036 * u);
      }
      ctx.fill();
      inkedOval(0, 0.04 * u, 0.165 * u, 0.175 * u, null, ink);

      inkedOval(-0.18 * u, 0.02 * u, 0.055 * u, 0.042 * u, p);
      inkedOval(0.18 * u, 0.02 * u, 0.055 * u, 0.042 * u, p);
      if (isCatKid) {
        for (const dy of [-0.022, 0.0, 0.022]) {
          inkedPoly([
            [0.22 * u, (0.02 + dy) * u - 0.008 * u],
            [0.33 * u, (0.02 + dy * 1.3) * u],
            [0.22 * u, (0.02 + dy) * u + 0.008 * u]
          ], '#DCE6F0', ink, true, lw * 0.65);
          inkedPoly([
            [-0.22 * u, (0.02 + dy) * u - 0.008 * u],
            [-0.32 * u, (0.02 + dy * 1.3) * u],
            [-0.22 * u, (0.02 + dy) * u + 0.008 * u]
          ], '#DCE6F0', ink, true, lw * 0.65);
        }
        inkedRoundRect(-0.13 * u, -0.14 * u, 0.26 * u, 0.045 * u, 0.02 * u, s);
      }

      inkedPoly([[-0.20 * u, -0.43 * u], [-0.24 * u, -0.66 * u], [-0.05 * u, -0.50 * u]], p);
      inkedPoly([[0.05 * u, -0.50 * u], [0.24 * u, -0.66 * u], [0.20 * u, -0.43 * u]], p);
      inkedOval(0, -0.33 * u, 0.235 * u, 0.205 * u, p);
      ctx.fillStyle = ink;
      ctx.fillRect(-0.035 * u, -0.52 * u, 0.022 * u, 0.05 * u);
      ctx.fillRect(0.015 * u, -0.52 * u, 0.022 * u, 0.05 * u);

      if (isCatKid) {
        inkedRoundRect(-0.21 * u, -0.42 * u, 0.42 * u, 0.115 * u, 0.05 * u, '#181414');
        inkedOval(-0.065 * u, -0.362 * u, 0.036 * u, 0.028 * u, '#FFFFFF', ink, lw * 0.6);
        inkedOval(0.085 * u, -0.362 * u, 0.036 * u, 0.028 * u, '#FFFFFF', ink, lw * 0.6);
      } else {
        pilkeyEye(-0.065 * u, -0.36 * u, 0.056 * u);
        pilkeyEye(0.085 * u, -0.36 * u, 0.056 * u);
      }

      inkedOval(0.015 * u, -0.30 * u, 0.028 * u, 0.022 * u, '#181414');
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.9;
      ctx.beginPath();
      ctx.arc(0.015 * u, -0.275 * u, 0.075 * u, 0.15 * Math.PI, 0.85 * Math.PI);
      ctx.stroke();
      for (const fx of [-0.11, -0.085, 0.115]) {
        oval(fx * u, -0.285 * u, 0.009 * u, 0.009 * u, ink);
      }
      ctx.lineWidth = lw * 0.8;
      ctx.beginPath();
      for (const wy of [-0.35, -0.31, -0.27]) {
        ctx.moveTo(-0.21 * u, wy * u); ctx.lineTo(-0.35 * u, (wy - 0.01) * u);
        ctx.moveTo(0.21 * u, wy * u); ctx.lineTo(0.35 * u, (wy - 0.01) * u);
      }
      ctx.stroke();
      break;
    }

    case 'eightyHD':
    case 'lightningDude': {
      const isHero = arch === 'lightningDude';
      if (isHero) {
        inkedPoly([
          [-0.08 * u, -0.24 * u], [-0.56 * u, 0.10 * u],
          [-0.40 * u, 0.28 * u], [-0.06 * u, 0.14 * u]
        ], a);
      }

      for (const lx of [-0.11, 0.08]) {
        inkedRoundRect((lx - 0.035) * u, 0.15 * u, 0.07 * u, 0.19 * u, 0.03 * u, '#E3E9F0');
        ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.7;
        ctx.beginPath();
        ctx.moveTo((lx - 0.035) * u, 0.24 * u); ctx.lineTo((lx + 0.035) * u, 0.24 * u);
        ctx.stroke();
        inkedOval((lx + 0.01) * u, 0.35 * u, 0.075 * u, 0.032 * u, '#E3E9F0');
        inkedRoundRect((lx - 0.065) * u, 0.365 * u, 0.155 * u, 0.026 * u, 0.012 * u, '#181414');
        ctx.strokeStyle = '#181414'; ctx.lineWidth = lw * 0.9;
        ctx.beginPath();
        ctx.moveTo((lx - 0.02) * u, 0.368 * u);
        ctx.lineTo((lx + 0.015) * u, 0.328 * u);
        ctx.lineTo((lx + 0.055) * u, 0.368 * u);
        ctx.stroke();
      }

      for (const dir of [-1, 1]) {
        const ax = dir * 0.26 * u;
        inkedRoundRect(ax - 0.04 * u, -0.14 * u, 0.08 * u, 0.21 * u, 0.035 * u, '#E3E9F0');
        ctx.strokeStyle = ink; ctx.lineWidth = lw * 1.1;
        ctx.beginPath();
        ctx.arc(ax, 0.11 * u, 0.044 * u, 0.15 * Math.PI, 0.85 * Math.PI, true);
        ctx.stroke();
      }

      const sr = 0.235 * u;
      const sy = -0.05 * u;
      ctx.beginPath(); ctx.arc(0, sy, sr, Math.PI, Math.PI * 2); ctx.closePath();
      ctx.fillStyle = p; ctx.fill();
      ctx.beginPath(); ctx.arc(0, sy, sr, 0, Math.PI); ctx.closePath();
      ctx.fillStyle = s; ctx.fill();
      ctx.strokeStyle = ink; ctx.lineWidth = lw;
      ctx.beginPath(); ctx.arc(0, sy, sr, 0, Math.PI * 2); ctx.stroke();
      ctx.beginPath(); ctx.moveTo(-sr, sy); ctx.lineTo(sr, sy); ctx.stroke();

      if (isHero) {
        inkedPoly([
          [0.03 * u, sy - 0.16 * u], [-0.06 * u, sy - 0.02 * u], [0.00 * u, sy - 0.02 * u],
          [-0.04 * u, sy + 0.11 * u], [0.07 * u, sy - 0.04 * u], [0.01 * u, sy - 0.04 * u]
        ], '#FFD43B', ink, true, lw * 0.75);
      } else {
        inkedRoundRect(-0.085 * u, sy - 0.135 * u, 0.17 * u, 0.085 * u, 0.02 * u, '#E8EEF5', ink, lw * 0.7);
      }

      inkedRoundRect(-0.15 * u, -0.305 * u, 0.30 * u, 0.045 * u, 0.02 * u, '#BCC8D6');
      ctx.beginPath();
      ctx.arc(0, -0.305 * u, 0.145 * u, Math.PI, Math.PI * 2);
      ctx.closePath();
      ctx.fillStyle = 'rgba(182, 236, 255, 0.65)';
      ctx.fill();
      ctx.strokeStyle = ink; ctx.lineWidth = lw;
      ctx.stroke();
      ctx.strokeStyle = 'rgba(255, 255, 255, 0.9)'; ctx.lineWidth = lw * 0.9;
      ctx.beginPath();
      ctx.arc(0, -0.305 * u, 0.11 * u, 1.18 * Math.PI, 1.55 * Math.PI);
      ctx.stroke();

      if (isHero) {
        inkedRoundRect(-0.115 * u, -0.43 * u, 0.23 * u, 0.115 * u, 0.018 * u, '#FFFDF2', ink, lw * 0.8);
        ctx.fillStyle = '#FFE066';
        ctx.fillRect(-0.13 * u, -0.44 * u, 0.04 * u, 0.022 * u);
        ctx.fillRect(0.09 * u, -0.44 * u, 0.04 * u, 0.022 * u);
        pilkeyEye(-0.04 * u, -0.382 * u, 0.036 * u);
        pilkeyEye(0.045 * u, -0.382 * u, 0.036 * u);
        ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.75;
        ctx.beginPath();
        ctx.moveTo(-0.045 * u, -0.342 * u);
        ctx.quadraticCurveTo(0.005 * u, -0.32 * u, 0.055 * u, -0.342 * u);
        ctx.stroke();
      }
      break;
    }

    case 'chief': {
      inkedRoundRect(-0.14 * u, 0.12 * u, 0.11 * u, 0.22 * u, 0.04 * u, '#1C4580');
      inkedRoundRect(0.03 * u, 0.12 * u, 0.11 * u, 0.22 * u, 0.04 * u, '#1C4580');
      ctx.fillStyle = a;
      ctx.fillRect(0.105 * u, 0.13 * u, 0.022 * u, 0.19 * u);
      inkedOval(-0.08 * u, 0.36 * u, 0.075 * u, 0.042 * u, '#5C3A24');
      inkedOval(0.09 * u, 0.36 * u, 0.075 * u, 0.042 * u, '#5C3A24');

      inkedRoundRect(-0.25 * u, -0.15 * u, 0.095 * u, 0.22 * u, 0.045 * u, p);
      inkedOval(-0.20 * u, 0.09 * u, 0.045 * u, 0.045 * u, s);
      inkedRoundRect(-0.175 * u, -0.18 * u, 0.35 * u, 0.32 * u, 0.065 * u, p);
      inkedPoly([[-0.10 * u, -0.18 * u], [-0.02 * u, -0.10 * u], [0, -0.18 * u]], '#1D5299');
      inkedPoly([[0.10 * u, -0.18 * u], [0.02 * u, -0.10 * u], [0, -0.18 * u]], '#1D5299');
      inkedRoundRect(-0.18 * u, 0.08 * u, 0.36 * u, 0.055 * u, 0.02 * u, '#222024');
      inkedRoundRect(-0.02 * u, 0.075 * u, 0.065 * u, 0.065 * u, 0.015 * u, a);
      inkedPoly([
        [0.045 * u, -0.12 * u], [0.12 * u, -0.12 * u], [0.128 * u, -0.055 * u],
        [0.082 * u, -0.015 * u], [0.036 * u, -0.055 * u]
      ], a);
      inkedRoundRect(0.155 * u, -0.15 * u, 0.095 * u, 0.22 * u, 0.045 * u, p);
      ctx.fillStyle = a;
      ctx.fillRect(0.165 * u, -0.08 * u, 0.075 * u, 0.024 * u);
      inkedOval(0.20 * u, 0.09 * u, 0.045 * u, 0.045 * u, s);

      inkedOval(0, -0.35 * u, 0.175 * u, 0.165 * u, s);
      pilkeyEye(-0.025 * u, -0.39 * u, 0.052 * u);
      pilkeyEye(0.065 * u, -0.39 * u, 0.052 * u);
      inkedOval(0.045 * u, -0.33 * u, 0.038 * u, 0.032 * u, '#C97B6B', ink, lw * 0.85);
      ctx.strokeStyle = '#141212';
      ctx.lineWidth = Math.max(2.2, 0.042 * u);
      ctx.beginPath();
      ctx.moveTo(-0.085 * u, -0.27 * u);
      ctx.lineTo(-0.04 * u, -0.295 * u);
      ctx.lineTo(0.005 * u, -0.268 * u);
      ctx.lineTo(0.05 * u, -0.295 * u);
      ctx.lineTo(0.095 * u, -0.268 * u);
      ctx.lineTo(0.13 * u, -0.288 * u);
      ctx.stroke();

      inkedPoly([
        [-0.19 * u, -0.47 * u], [-0.16 * u, -0.64 * u],
        [0.14 * u, -0.63 * u], [0.16 * u, -0.47 * u]
      ], p);
      inkedPoly([
        [0.01 * u, -0.475 * u], [0.24 * u, -0.455 * u],
        [0.21 * u, -0.42 * u], [-0.05 * u, -0.46 * u]
      ], '#182A4A');
      inkedRoundRect(-0.18 * u, -0.495 * u, 0.34 * u, 0.036 * u, 0.01 * u, '#182A4A');
      drawLabelUpright('CHIEF', -0.01 * u, -0.56 * u, 0.072 * u, '#111111');
      break;
    }

    case 'reporter': {
      inkedOval(-0.06 * u, -0.34 * u, 0.20 * u, 0.19 * u, a);
      inkedOval(-0.17 * u, -0.24 * u, 0.09 * u, 0.11 * u, a);
      inkedOval(0.11 * u, -0.25 * u, 0.08 * u, 0.10 * u, a);

      inkedRoundRect(-0.11 * u, 0.15 * u, 0.075 * u, 0.19 * u, 0.035 * u, s);
      inkedRoundRect(0.025 * u, 0.15 * u, 0.075 * u, 0.19 * u, 0.035 * u, s);
      inkedOval(-0.065 * u, 0.36 * u, 0.068 * u, 0.038 * u, '#7D3C98');
      inkedOval(0.07 * u, 0.36 * u, 0.068 * u, 0.038 * u, '#7D3C98');

      inkedPoly([
        [-0.16 * u, -0.18 * u], [0.15 * u, -0.18 * u],
        [0.20 * u, 0.17 * u], [-0.21 * u, 0.17 * u]
      ], p);
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.75;
      ctx.beginPath(); ctx.moveTo(0.01 * u, -0.14 * u); ctx.lineTo(0.01 * u, 0.16 * u); ctx.stroke();
      for (const by of [-0.08, -0.01, 0.06]) {
        oval(0.01 * u, by * u, 0.016 * u, 0.016 * u, ink);
      }

      ctx.strokeStyle = '#8E5EA2'; ctx.lineWidth = lw * 0.9;
      ctx.beginPath();
      ctx.moveTo(0.11 * u, -0.17 * u); ctx.lineTo(-0.15 * u, 0.06 * u);
      ctx.stroke();
      inkedRoundRect(-0.26 * u, 0.03 * u, 0.15 * u, 0.12 * u, 0.03 * u, '#C39BD3');
      oval(-0.185 * u, 0.06 * u, 0.015 * u, 0.015 * u, '#FFD43B');

      inkedOval(0, -0.35 * u, 0.16 * u, 0.155 * u, s);
      ctx.beginPath();
      ctx.moveTo(-0.16 * u, -0.38 * u);
      ctx.quadraticCurveTo(-0.16 * u, -0.54 * u, 0.0 * u, -0.53 * u);
      ctx.quadraticCurveTo(0.17 * u, -0.53 * u, 0.16 * u, -0.39 * u);
      ctx.quadraticCurveTo(0.07 * u, -0.46 * u, -0.02 * u, -0.43 * u);
      ctx.quadraticCurveTo(-0.09 * u, -0.47 * u, -0.16 * u, -0.38 * u);
      ctx.closePath();
      ctx.fillStyle = a; ctx.fill();
      ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();

      pilkeyEye(-0.02 * u, -0.37 * u, 0.05 * u);
      pilkeyEye(0.065 * u, -0.37 * u, 0.05 * u);
      inkedOval(0.04 * u, -0.32 * u, 0.024 * u, 0.02 * u, '#F2B89B', ink, lw * 0.7);
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.85;
      ctx.beginPath();
      ctx.arc(0.03 * u, -0.295 * u, 0.05 * u, 0.15 * Math.PI, 0.85 * Math.PI);
      ctx.stroke();

      inkedRoundRect(0.12 * u, -0.13 * u, 0.16 * u, 0.08 * u, 0.035 * u, p);
      inkedOval(0.29 * u, -0.09 * u, 0.04 * u, 0.04 * u, s);
      inkedRoundRect(0.28 * u, -0.22 * u, 0.045 * u, 0.16 * u, 0.015 * u, '#2C3038');
      inkedRoundRect(0.255 * u, -0.23 * u, 0.095 * u, 0.065 * u, 0.012 * u, '#3B82F6');
      inkedOval(0.302 * u, -0.285 * u, 0.052 * u, 0.058 * u, '#525866');
      break;
    }

    case 'zuzu': {
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 1.1;
      ctx.beginPath(); ctx.moveTo(-0.18 * u, 0.06 * u); ctx.lineTo(-0.32 * u, -0.08 * u); ctx.stroke();
      inkedOval(-0.34 * u, -0.11 * u, 0.075 * u, 0.072 * u, s);

      for (const lx of [-0.17, -0.08, 0.05, 0.13]) {
        inkedRoundRect(lx * u, 0.14 * u, 0.058 * u, 0.21 * u, 0.025 * u, p);
        inkedOval((lx + 0.029) * u, 0.33 * u, 0.042 * u, 0.026 * u, s, ink, lw * 0.75);
      }

      inkedOval(-0.02 * u, 0.09 * u, 0.20 * u, 0.125 * u, p);

      ctx.beginPath();
      ctx.moveTo(-0.06 * u, -0.03 * u);
      ctx.bezierCurveTo(-0.07 * u, -0.13 * u, 0.08 * u, -0.14 * u, 0.11 * u, -0.08 * u);
      ctx.bezierCurveTo(0.21 * u, -0.10 * u, 0.24 * u, 0.03 * u, 0.15 * u, 0.06 * u);
      ctx.bezierCurveTo(0.16 * u, 0.15 * u, 0.02 * u, 0.16 * u, -0.01 * u, 0.09 * u);
      ctx.bezierCurveTo(-0.11 * u, 0.10 * u, -0.13 * u, -0.01 * u, -0.06 * u, -0.03 * u);
      ctx.closePath();
      ctx.fillStyle = s; ctx.fill();
      ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();

      ctx.beginPath();
      ctx.moveTo(-0.03 * u, -0.19 * u);
      ctx.bezierCurveTo(-0.03 * u, -0.33 * u, 0.17 * u, -0.33 * u, 0.20 * u, -0.23 * u);
      ctx.quadraticCurveTo(0.32 * u, -0.23 * u, 0.32 * u, -0.17 * u);
      ctx.quadraticCurveTo(0.32 * u, -0.11 * u, 0.17 * u, -0.11 * u);
      ctx.quadraticCurveTo(-0.03 * u, -0.09 * u, -0.03 * u, -0.19 * u);
      ctx.closePath();
      ctx.fillStyle = p; ctx.fill();
      ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();

      inkedOval(0.07 * u, -0.31 * u, 0.085 * u, 0.062 * u, s);
      inkedOval(0.01 * u, -0.15 * u, 0.055 * u, 0.115 * u, '#B4BCC8');

      pilkeyEye(0.12 * u, -0.215 * u, 0.045 * u);
      pilkeyEye(0.17 * u, -0.215 * u, 0.045 * u);
      inkedOval(0.31 * u, -0.185 * u, 0.028 * u, 0.022 * u, '#181414');
      for (const [fx, fy] of [[0.22, -0.165], [0.25, -0.155], [0.235, -0.182]]) {
        oval(fx * u, fy * u, 0.009 * u, 0.009 * u, ink);
      }
      break;
    }

    case 'flippy': {
      for (let r = 0; r < 3; r++) {
        const pulse = ((phase * 0.7 + r * 0.6) % 1.8) / 1.8;
        ctx.strokeStyle = `rgba(186, 104, 255, ${(1 - pulse) * 0.75})`;
        ctx.lineWidth = lw * 0.85;
        ctx.beginPath();
        ctx.arc(0.05 * u, -0.26 * u, (0.14 + pulse * 0.22) * u, -0.85 * Math.PI, -0.15 * Math.PI);
        ctx.stroke();
      }

      inkedPoly([
        [-0.23 * u, -0.01 * u], [-0.46 * u, -0.18 * u],
        [-0.40 * u, -0.01 * u], [-0.46 * u, 0.16 * u]
      ], '#8E9EAD');
      inkedPoly([
        [-0.08 * u, -0.20 * u], [0.02 * u, -0.35 * u], [0.12 * u, -0.19 * u]
      ], '#7E4BA8');

      ctx.beginPath();
      ctx.ellipse(-0.01 * u, -0.01 * u, 0.25 * u, 0.22 * u, 0, 0.5 * Math.PI, 1.5 * Math.PI);
      ctx.closePath();
      ctx.fillStyle = s; ctx.fill();
      ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();

      ctx.beginPath();
      ctx.ellipse(-0.01 * u, -0.01 * u, 0.25 * u, 0.22 * u, 0, -0.5 * Math.PI, 0.5 * Math.PI);
      ctx.closePath();
      ctx.fillStyle = p; ctx.fill();
      ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();

      ctx.fillStyle = a;
      ctx.fillRect(-0.20 * u, -0.09 * u, 0.13 * u, 0.032 * u);
      ctx.fillRect(-0.21 * u, 0.04 * u, 0.14 * u, 0.032 * u);
      for (const ry of [-0.14, 0.0, 0.13]) {
        oval(-0.045 * u, ry * u, 0.015 * u, 0.015 * u, '#495462');
      }

      inkedOval(0.11 * u, -0.08 * u, 0.055 * u, 0.062 * u, '#FFFFFF');
      oval(0.125 * u, -0.08 * u, 0.024 * u, 0.028 * u, '#B82E4B');
      oval(0.128 * u, -0.08 * u, 0.013 * u, 0.015 * u, ink);

      inkedOval(0.24 * u, 0.005 * u, 0.055 * u, 0.035 * u, '#E58BB8');
      inkedOval(0.235 * u, 0.05 * u, 0.052 * u, 0.033 * u, '#D974A8');

      inkedRoundRect(-0.06 * u, 0.13 * u, 0.19 * u, 0.065 * u, 0.03 * u, '#9AA8B8');
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 1.1;
      ctx.beginPath();
      ctx.arc(0.165 * u, 0.162 * u, 0.044 * u, 0.35 * Math.PI, 1.65 * Math.PI);
      ctx.stroke();
      break;
    }

    case 'supaCopter': {
      ctx.strokeStyle = '#333842'; ctx.lineWidth = lw * 1.1;
      ctx.beginPath();
      ctx.moveTo(-0.22 * u, 0.24 * u); ctx.lineTo(-0.18 * u, 0.32 * u);
      ctx.moveTo(0.16 * u, 0.24 * u); ctx.lineTo(0.20 * u, 0.32 * u);
      ctx.moveTo(-0.30 * u, 0.32 * u); ctx.lineTo(0.28 * u, 0.32 * u);
      ctx.quadraticCurveTo(0.34 * u, 0.32 * u, 0.35 * u, 0.27 * u);
      ctx.stroke();

      inkedPoly([
        [-0.25 * u, 0.02 * u], [-0.52 * u, -0.05 * u],
        [-0.52 * u, 0.03 * u], [-0.25 * u, 0.13 * u]
      ], p);
      inkedOval(-0.53 * u, -0.01 * u, 0.065 * u, 0.065 * u, 'rgba(200, 220, 240, 0.55)', ink, lw * 0.75);

      inkedRoundRect(-0.035 * u, -0.37 * u, 0.07 * u, 0.13 * u, 0.02 * u, '#495260');
      const bladeSpan = (0.42 + 0.10 * Math.abs(Math.cos(phase * 3))) * u;
      inkedRoundRect(-bladeSpan, -0.40 * u, bladeSpan * 2, 0.042 * u, 0.02 * u, '#DCE4EE');
      inkedOval(0, -0.38 * u, 0.048 * u, 0.032 * u, a);

      inkedRoundRect(-0.28 * u, -0.10 * u, 0.56 * u, 0.34 * u, 0.06 * u, p);
      inkedOval(0.29 * u, 0.09 * u, 0.11 * u, 0.095 * u, '#DFA45A');
      inkedOval(0.39 * u, 0.07 * u, 0.042 * u, 0.034 * u, '#181414');
      inkedPoly([
        [-0.34 * u, -0.08 * u], [0.0 * u, -0.28 * u], [0.34 * u, -0.08 * u]
      ], s);

      inkedRoundRect(0.02 * u, -0.05 * u, 0.21 * u, 0.16 * u, 0.05 * u, '#AEE6FF');
      oval(0.11 * u, 0.04 * u, 0.048 * u, 0.045 * u, '#D99B52');
      ctx.fillStyle = '#2B72C7';
      ctx.fillRect(0.07 * u, -0.02 * u, 0.08 * u, 0.032 * u);

      ctx.save();
      ctx.translate(-0.18 * u, -0.02 * u);
      ctx.rotate(0.32);
      inkedOval(0, 0.08 * u, 0.055 * u, 0.125 * u, '#8C5222');
      ctx.restore();
      inkedPoly([
        [-0.10 * u, 0.03 * u], [-0.03 * u, 0.03 * u], [-0.02 * u, 0.09 * u],
        [-0.065 * u, 0.13 * u], [-0.11 * u, 0.09 * u]
      ], a);
      break;
    }
  }
}

function drawMoanaCharacter(sp, u, phase) {
  const { p, s, a, arch } = sp;
  const outline = '#2A1D17';
  const lw = Math.max(1.2, 0.022 * u);
  ctx.lineJoin = 'round';
  ctx.lineCap = 'round';

  const mOval = (cx, cy, rx, ry, fill, stroke = null, w = lw) => {
    ctx.beginPath();
    ctx.ellipse(cx, cy, Math.max(0.5, rx), Math.max(0.5, ry), 0, 0, Math.PI * 2);
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = w; ctx.stroke(); }
  };
  const mRRect = (x, y, w, h, r, fill, stroke = null, sw = lw) => {
    const rr = Math.min(r, Math.abs(w) * 0.5, Math.abs(h) * 0.5);
    ctx.beginPath();
    ctx.roundRect(x, y, w, h, rr);
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = sw; ctx.stroke(); }
  };
  const mPoly = (pts, fill, stroke = null, close = true, sw = lw) => {
    ctx.beginPath();
    ctx.moveTo(pts[0][0], pts[0][1]);
    for (let i = 1; i < pts.length; i++) ctx.lineTo(pts[i][0], pts[i][1]);
    if (close) ctx.closePath();
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = sw; ctx.stroke(); }
  };
  const mLine = (x1, y1, x2, y2, col, w = lw) => {
    ctx.strokeStyle = col; ctx.lineWidth = w;
    ctx.beginPath(); ctx.moveTo(x1, y1); ctx.lineTo(x2, y2); ctx.stroke();
  };

  const step = Math.sin(phase) * 0.03 * u;

  switch (arch) {
    case 'moanaHero': {
      ctx.beginPath();
      ctx.moveTo(-0.10 * u, -0.44 * u);
      ctx.bezierCurveTo(-0.32 * u, -0.40 * u, -0.36 * u, -0.10 * u, -0.30 * u, 0.08 * u);
      ctx.bezierCurveTo(-0.24 * u, 0.16 * u, -0.06 * u, 0.14 * u, -0.02 * u, 0.02 * u);
      ctx.closePath();
      ctx.fillStyle = '#1E1512'; ctx.fill();
      ctx.strokeStyle = outline; ctx.lineWidth = lw; ctx.stroke();

      mRRect(-0.10 * u, 0.18 * u, 0.075 * u, 0.20 * u + step, 0.035 * u, s, outline);
      mRRect(0.03 * u, 0.18 * u, 0.075 * u, 0.20 * u - step, 0.035 * u, s, outline);
      mOval(-0.05 * u, 0.38 * u + step, 0.055 * u, 0.026 * u, s, outline);
      mOval(0.08 * u, 0.38 * u - step, 0.055 * u, 0.026 * u, s, outline);

      mLine(-0.11 * u, -0.10 * u, -0.20 * u, 0.06 * u, s, 0.065 * u);
      mOval(-0.20 * u, 0.07 * u, 0.035 * u, 0.032 * u, s, outline, lw * 0.8);

      mRRect(-0.11 * u, -0.14 * u, 0.22 * u, 0.18 * u, 0.06 * u, s, outline);
      mPoly([[-0.13 * u, 0.02 * u], [0.13 * u, 0.02 * u], [0.17 * u, 0.23 * u], [-0.17 * u, 0.23 * u]], a, outline);
      for (let k = -2; k <= 2; k++) {
        const tx = k * 0.055 * u;
        mPoly([[tx - 0.022 * u, 0.21 * u], [tx, 0.165 * u], [tx + 0.022 * u, 0.21 * u]], '#8C462B', null);
      }
      mRRect(-0.135 * u, 0.00 * u, 0.27 * u, 0.048 * u, 0.02 * u, p, outline);
      mRRect(-0.115 * u, -0.13 * u, 0.23 * u, 0.105 * u, 0.03 * u, p, outline);
      mLine(-0.10 * u, -0.075 * u, 0.10 * u, -0.075 * u, a, lw * 1.1);

      ctx.strokeStyle = '#1E4E78'; ctx.lineWidth = lw * 0.85;
      ctx.beginPath(); ctx.moveTo(-0.06 * u, -0.16 * u); ctx.quadraticCurveTo(0, -0.07 * u, 0.06 * u, -0.16 * u); ctx.stroke();
      mOval(0.01 * u, -0.11 * u, 0.028 * u, 0.032 * u, '#3DF2B0', '#136F63', lw * 0.8);

      mRRect(-0.035 * u, -0.21 * u, 0.07 * u, 0.07 * u, 0.02 * u, s, null);
      mOval(0.01 * u, -0.31 * u, 0.145 * u, 0.14 * u, s, outline);
      mOval(-0.02 * u, -0.315 * u, 0.028 * u, 0.032 * u, '#FFFFFF', outline, lw * 0.65);
      mOval(0.065 * u, -0.315 * u, 0.028 * u, 0.032 * u, '#FFFFFF', outline, lw * 0.65);
      mOval(-0.014 * u, -0.315 * u, 0.017 * u, 0.021 * u, '#3B2014');
      mOval(0.071 * u, -0.315 * u, 0.017 * u, 0.021 * u, '#3B2014');
      mOval(-0.010 * u, -0.322 * u, 0.006 * u, 0.006 * u, '#FFFFFF');
      mOval(0.075 * u, -0.322 * u, 0.006 * u, 0.006 * u, '#FFFFFF');
      mLine(-0.045 * u, -0.358 * u, 0.00 * u, -0.364 * u, '#1E1512', lw * 0.9);
      mLine(0.045 * u, -0.364 * u, 0.09 * u, -0.356 * u, '#1E1512', lw * 0.9);
      ctx.strokeStyle = '#7A281E'; ctx.lineWidth = lw * 0.9;
      ctx.beginPath(); ctx.arc(0.028 * u, -0.258 * u, 0.038 * u, 0.15, Math.PI - 0.15); ctx.stroke();

      ctx.beginPath();
      ctx.moveTo(-0.13 * u, -0.28 * u);
      ctx.bezierCurveTo(-0.17 * u, -0.44 * u, 0.06 * u, -0.50 * u, 0.14 * u, -0.38 * u);
      ctx.bezierCurveTo(0.08 * u, -0.41 * u, -0.04 * u, -0.41 * u, -0.10 * u, -0.26 * u);
      ctx.closePath();
      ctx.fillStyle = '#1E1512'; ctx.fill();
      mOval(-0.10 * u, -0.35 * u, 0.042 * u, 0.040 * u, '#FF7AA2', outline, lw * 0.7);
      mOval(-0.10 * u, -0.35 * u, 0.015 * u, 0.015 * u, '#FFE066');

      mLine(0.21 * u, -0.34 * u, 0.17 * u, 0.38 * u, '#A46A38', lw * 1.9);
      mPoly([[0.215 * u, -0.28 * u], [0.16 * u, -0.40 * u], [0.215 * u, -0.53 * u], [0.27 * u, -0.40 * u]], '#B97A42', outline);
      mLine(0.10 * u, -0.10 * u, 0.19 * u, 0.00 * u, s, 0.062 * u);
      mOval(0.19 * u, 0.00 * u, 0.034 * u, 0.030 * u, s, outline, lw * 0.8);
      break;
    }

    case 'puaPig': {
      ctx.strokeStyle = a; ctx.lineWidth = lw * 1.2;
      ctx.beginPath(); ctx.arc(-0.27 * u, 0.02 * u, 0.035 * u, 0.3, Math.PI * 1.8); ctx.stroke();
      for (const lx of [-0.16, -0.08, 0.08, 0.16]) {
        mRRect(lx * u - 0.028 * u, 0.14 * u, 0.056 * u, 0.13 * u, 0.024 * u, p, outline);
        mRRect(lx * u - 0.028 * u, 0.23 * u, 0.056 * u, 0.04 * u, 0.012 * u, '#2B2628', outline, lw * 0.8);
      }
      mOval(-0.03 * u, 0.06 * u, 0.23 * u, 0.16 * u, p, outline);
      mOval(-0.02 * u, 0.13 * u, 0.15 * u, 0.065 * u, a);
      mOval(-0.13 * u, -0.01 * u, 0.085 * u, 0.055 * u, s);
      mOval(0.02 * u, 0.03 * u, 0.048 * u, 0.038 * u, s);

      mPoly([[0.04 * u, -0.17 * u], [-0.07 * u, -0.30 * u], [-0.12 * u, -0.16 * u]], s, outline);
      mPoly([[0.02 * u, -0.18 * u], [-0.06 * u, -0.26 * u], [-0.09 * u, -0.17 * u]], a);
      mOval(0.13 * u, -0.06 * u, 0.165 * u, 0.155 * u, p, outline);
      mOval(0.06 * u, -0.14 * u, 0.065 * u, 0.05 * u, s);
      mPoly([[0.08 * u, -0.17 * u], [-0.02 * u, -0.31 * u], [0.16 * u, -0.23 * u]], p, outline);
      mPoly([[0.08 * u, -0.19 * u], [0.01 * u, -0.28 * u], [0.13 * u, -0.22 * u]], a);

      mOval(0.11 * u, -0.09 * u, 0.032 * u, 0.036 * u, '#2B1B14');
      mOval(0.22 * u, -0.09 * u, 0.028 * u, 0.032 * u, '#2B1B14');
      mOval(0.118 * u, -0.10 * u, 0.010 * u, 0.010 * u, '#FFFFFF');
      mOval(0.226 * u, -0.10 * u, 0.009 * u, 0.009 * u, '#FFFFFF');
      mOval(0.22 * u, -0.02 * u, 0.072 * u, 0.052 * u, a, outline);
      mOval(0.20 * u, -0.02 * u, 0.013 * u, 0.020 * u, '#9E4B5A');
      mOval(0.242 * u, -0.02 * u, 0.013 * u, 0.020 * u, '#9E4B5A');
      ctx.strokeStyle = '#7A2E3A'; ctx.lineWidth = lw * 0.85;
      ctx.beginPath(); ctx.arc(0.18 * u, 0.03 * u, 0.035 * u, 0.2, Math.PI - 0.3); ctx.stroke();
      break;
    }

    case 'heiheiRooster': {
      mLine(-0.03 * u, 0.12 * u, -0.05 * u, 0.34 * u + step, '#C8A24B', lw * 1.3);
      mLine(0.05 * u, 0.12 * u, 0.07 * u, 0.34 * u - step, '#C8A24B', lw * 1.3);
      mLine(-0.10 * u, 0.34 * u + step, 0.01 * u, 0.34 * u + step, '#C8A24B', lw * 1.1);
      mLine(0.02 * u, 0.34 * u - step, 0.13 * u, 0.34 * u - step, '#C8A24B', lw * 1.1);

      for (const [ang, col] of [[0.55, '#0D5C54'], [0.25, p], [-0.05, '#22B094']]) {
        ctx.beginPath();
        ctx.moveTo(-0.08 * u, 0.02 * u);
        ctx.quadraticCurveTo((-0.24 - ang * 0.18) * u, (-0.22 - ang * 0.15) * u, -0.34 * u, (-0.05 + ang * 0.26) * u);
        ctx.quadraticCurveTo(-0.22 * u, 0.04 * u, -0.08 * u, 0.08 * u);
        ctx.closePath();
        ctx.fillStyle = col; ctx.fill(); ctx.strokeStyle = outline; ctx.lineWidth = lw * 0.9; ctx.stroke();
      }
      mOval(0.01 * u, 0.06 * u, 0.15 * u, 0.12 * u, p, outline);
      mOval(-0.01 * u, 0.06 * u, 0.10 * u, 0.07 * u, '#24A68E', outline, lw * 0.85);
      mPoly([[0.04 * u, -0.20 * u], [0.15 * u, -0.20 * u], [0.19 * u, 0.01 * u], [0.10 * u, -0.03 * u], [0.02 * u, 0.02 * u]], a, outline);
      mRRect(0.065 * u, -0.32 * u, 0.065 * u, 0.15 * u, 0.03 * u, s, outline);
      mPoly([[0.06 * u, -0.35 * u], [0.03 * u, -0.47 * u], [0.09 * u, -0.42 * u], [0.12 * u, -0.49 * u], [0.15 * u, -0.40 * u], [0.19 * u, -0.45 * u], [0.15 * u, -0.33 * u]], s, outline);
      mOval(0.105 * u, -0.32 * u, 0.068 * u, 0.062 * u, s, outline);
      mPoly([[0.16 * u, -0.33 * u], [0.27 * u, -0.30 * u], [0.16 * u, -0.27 * u]], '#F5C332', outline);
      mOval(0.145 * u, -0.24 * u, 0.024 * u, 0.040 * u, '#D62828', outline, lw * 0.8);
      mOval(0.075 * u, -0.33 * u, 0.044 * u, 0.046 * u, '#FFF6CC', outline);
      mOval(0.155 * u, -0.33 * u, 0.044 * u, 0.046 * u, '#FFF6CC', outline);
      mOval(0.058 * u, -0.342 * u, 0.014 * u, 0.014 * u, '#181414');
      mOval(0.172 * u, -0.315 * u, 0.014 * u, 0.014 * u, '#181414');
      break;
    }

    case 'simeaSister': {
      mOval(-0.04 * u, -0.44 * u, 0.095 * u, 0.085 * u, '#1E1512', outline);
      mOval(-0.11 * u, -0.42 * u, 0.065 * u, 0.060 * u, '#1E1512', outline);
      mOval(-0.02 * u, -0.38 * u, 0.032 * u, 0.018 * u, p, outline, lw * 0.7);
      mRRect(-0.09 * u, 0.16 * u, 0.07 * u, 0.16 * u + step, 0.03 * u, s, outline);
      mRRect(0.025 * u, 0.16 * u, 0.07 * u, 0.16 * u - step, 0.03 * u, s, outline);
      mOval(-0.045 * u, 0.32 * u + step, 0.048 * u, 0.024 * u, s, outline);
      mOval(0.07 * u, 0.32 * u - step, 0.048 * u, 0.024 * u, s, outline);
      for (const dx of [0.035, 0.06, 0.085]) mOval(dx * u, 0.28 * u - step, 0.010 * u, 0.010 * u, '#FFF8EE', outline, lw * 0.5);
      mLine(-0.10 * u, -0.06 * u, -0.19 * u, -0.15 * u, s, 0.058 * u);
      mLine(0.10 * u, -0.06 * u, 0.19 * u, 0.03 * u, s, 0.058 * u);
      mRRect(-0.105 * u, -0.11 * u, 0.21 * u, 0.16 * u, 0.05 * u, s, outline);
      mPoly([[-0.115 * u, 0.03 * u], [0.115 * u, 0.03 * u], [0.15 * u, 0.20 * u], [-0.15 * u, 0.20 * u]], a, outline);
      mRRect(-0.12 * u, 0.015 * u, 0.24 * u, 0.042 * u, 0.02 * u, p, outline);
      mRRect(-0.108 * u, -0.10 * u, 0.216 * u, 0.09 * u, 0.028 * u, p, outline);
      mOval(0.01 * u, -0.25 * u, 0.15 * u, 0.14 * u, s, outline);
      mOval(-0.025 * u, -0.25 * u, 0.030 * u, 0.034 * u, '#FFFFFF', outline, lw * 0.65);
      mOval(0.065 * u, -0.25 * u, 0.030 * u, 0.034 * u, '#FFFFFF', outline, lw * 0.65);
      mOval(-0.018 * u, -0.25 * u, 0.018 * u, 0.022 * u, '#3B2014');
      mOval(0.072 * u, -0.25 * u, 0.018 * u, 0.022 * u, '#3B2014');
      ctx.beginPath(); ctx.arc(0.025 * u, -0.195 * u, 0.044 * u, 0.1, Math.PI - 0.1); ctx.closePath();
      ctx.fillStyle = '#FFFFFF'; ctx.fill(); ctx.strokeStyle = '#7A281E'; ctx.lineWidth = lw * 0.8; ctx.stroke();
      break;
    }

    case 'kakamora': {
      mRRect(-0.09 * u, 0.15 * u, 0.055 * u, 0.12 * u + step, 0.02 * u, '#5E381E', outline);
      mRRect(0.035 * u, 0.15 * u, 0.055 * u, 0.12 * u - step, 0.02 * u, '#5E381E', outline);
      mRRect(-0.095 * u, 0.20 * u, 0.065 * u, 0.025 * u, 0.01 * u, '#4E9A44');
      mRRect(0.03 * u, 0.20 * u, 0.065 * u, 0.025 * u, 0.01 * u, '#4E9A44');
      mLine(-0.18 * u, 0.01 * u, -0.25 * u, -0.06 * u, '#5E381E', 0.05 * u);
      mLine(0.18 * u, 0.01 * u, 0.25 * u, -0.05 * u, '#5E381E', 0.05 * u);
      mLine(0.25 * u, -0.26 * u, 0.25 * u, 0.25 * u, '#8C5A2B', lw * 1.4);
      mPoly([[0.25 * u, -0.34 * u], [0.22 * u, -0.24 * u], [0.28 * u, -0.24 * u]], '#D8D2C5', outline, true, lw * 0.8);
      mPoly([[-0.03 * u, -0.31 * u], [0, -0.39 * u], [0.03 * u, -0.31 * u]], '#E8E0CE', outline, true, lw * 0.8);
      mPoly([[-0.08 * u, -0.26 * u], [-0.04 * u, -0.19 * u], [0.04 * u, -0.19 * u], [0.08 * u, -0.26 * u]], '#4E9A44', outline, true, lw * 0.8);
      mOval(0, -0.02 * u, 0.20 * u, 0.21 * u, p, outline);
      mOval(0.02 * u, -0.03 * u, 0.155 * u, 0.135 * u, s, outline, lw * 0.85);
      mLine(-0.08 * u, -0.11 * u, -0.01 * u, -0.07 * u, a, lw * 1.7);
      mLine(0.12 * u, -0.11 * u, 0.05 * u, -0.07 * u, a, lw * 1.7);
      mOval(-0.035 * u, -0.04 * u, 0.026 * u, 0.028 * u, '#1A120E');
      mOval(0.075 * u, -0.04 * u, 0.026 * u, 0.028 * u, '#1A120E');
      mPoly([[-0.06 * u, 0.04 * u], [-0.02 * u, 0.02 * u], [0.02 * u, 0.05 * u], [0.06 * u, 0.02 * u], [0.10 * u, 0.04 * u]], null, a, false, lw * 1.4);
      break;
    }

    case 'motunuiTurtle': {
      mLine(-0.22 * u, 0.20 * u, -0.14 * u, -0.22 * u, '#5A7D36', lw * 1.5);
      ctx.beginPath();
      ctx.moveTo(-0.14 * u, -0.22 * u);
      ctx.quadraticCurveTo(0.06 * u, -0.36 * u, 0.28 * u, -0.20 * u);
      ctx.quadraticCurveTo(0.06 * u, -0.18 * u, -0.14 * u, -0.22 * u);
      ctx.fillStyle = '#4B9E48'; ctx.fill(); ctx.strokeStyle = outline; ctx.lineWidth = lw * 0.85; ctx.stroke();
      mOval(-0.15 * u, 0.17 * u, 0.08 * u, 0.035 * u, p, outline);
      mOval(0.08 * u, 0.18 * u, 0.095 * u, 0.042 * u, p, outline);
      ctx.beginPath(); ctx.arc(-0.04 * u, 0.13 * u, 0.18 * u, Math.PI, 0); ctx.closePath();
      ctx.fillStyle = s; ctx.fill(); ctx.strokeStyle = outline; ctx.lineWidth = lw; ctx.stroke();
      mOval(-0.04 * u, 0.04 * u, 0.07 * u, 0.04 * u, '#9C734B', outline, lw * 0.7);
      mOval(0.19 * u, 0.08 * u, 0.085 * u, 0.072 * u, p, outline);
      mOval(0.215 * u, 0.065 * u, 0.024 * u, 0.026 * u, '#1E1512');
      mOval(0.222 * u, 0.057 * u, 0.008 * u, 0.008 * u, '#FFFFFF');
      break;
    }

    case 'mauiDemigod': {
      mOval(-0.04 * u, -0.24 * u, 0.22 * u, 0.19 * u, '#1A1412', outline);
      mOval(-0.18 * u, -0.17 * u, 0.11 * u, 0.13 * u, '#1A1412', outline);
      mRRect(-0.15 * u, 0.18 * u, 0.11 * u, 0.19 * u + step, 0.045 * u, p, outline);
      mRRect(0.04 * u, 0.18 * u, 0.11 * u, 0.19 * u - step, 0.045 * u, p, outline);
      mOval(-0.09 * u, 0.37 * u + step, 0.07 * u, 0.03 * u, p, outline);
      mOval(0.10 * u, 0.37 * u - step, 0.07 * u, 0.03 * u, p, outline);
      mPoly([[-0.24 * u, -0.16 * u], [0.24 * u, -0.16 * u], [0.18 * u, 0.09 * u], [-0.18 * u, 0.09 * u]], p, outline);
      for (const ty of [-0.12, -0.08, -0.04]) mLine(-0.21 * u, ty * u, -0.06 * u, (ty + 0.02) * u, '#2A333B', lw * 0.9);
      mOval(-0.10 * u, -0.09 * u, 0.016 * u, 0.016 * u, '#2A333B');
      mLine(-0.10 * u, -0.07 * u, -0.10 * u, -0.02 * u, '#2A333B', lw * 0.8);
      for (let lf = -3; lf <= 3; lf++) {
        const lx = lf * 0.052 * u;
        mPoly([[lx - 0.038 * u, 0.06 * u], [lx + 0.038 * u, 0.06 * u], [lx + 0.022 * u, 0.24 * u], [lx - 0.022 * u, 0.24 * u]], (lf % 2 === 0) ? s : '#2C6030', outline, true, lw * 0.8);
      }
      mRRect(-0.19 * u, 0.045 * u, 0.38 * u, 0.042 * u, 0.018 * u, '#C9A76A', outline);
      for (const tx of [-0.08, -0.04, 0, 0.04, 0.08]) {
        mPoly([[tx * u - 0.012 * u, -0.06 * u], [tx * u + 0.012 * u, -0.06 * u], [tx * u, -0.025 * u]], '#FFF9EB', outline, true, lw * 0.55);
      }
      mRRect(-0.11 * u, -0.37 * u, 0.23 * u, 0.21 * u, 0.08 * u, p, outline);
      mOval(-0.10 * u, -0.36 * u, 0.06 * u, 0.05 * u, '#1A1412');
      mOval(0.01 * u, -0.38 * u, 0.08 * u, 0.045 * u, '#1A1412');
      mOval(0.11 * u, -0.35 * u, 0.055 * u, 0.05 * u, '#1A1412');
      mOval(-0.025 * u, -0.285 * u, 0.018 * u, 0.020 * u, '#24140E');
      mOval(0.065 * u, -0.285 * u, 0.018 * u, 0.020 * u, '#24140E');
      ctx.beginPath(); ctx.arc(0.02 * u, -0.22 * u, 0.052 * u, 0.1, Math.PI - 0.1); ctx.closePath();
      ctx.fillStyle = '#FFFFFF'; ctx.fill(); ctx.strokeStyle = outline; ctx.lineWidth = lw * 0.8; ctx.stroke();

      mOval(-0.26 * u, -0.05 * u, 0.07 * u, 0.11 * u, p, outline);
      ctx.beginPath();
      ctx.moveTo(0.22 * u, 0.16 * u); ctx.lineTo(0.22 * u, -0.18 * u);
      ctx.bezierCurveTo(0.22 * u, -0.44 * u, 0.46 * u, -0.42 * u, 0.40 * u, -0.18 * u);
      ctx.bezierCurveTo(0.37 * u, -0.08 * u, 0.29 * u, -0.12 * u, 0.32 * u, -0.22 * u);
      ctx.lineTo(0.35 * u, -0.20 * u);
      ctx.bezierCurveTo(0.35 * u, -0.32 * u, 0.28 * u, -0.32 * u, 0.28 * u, -0.18 * u);
      ctx.lineTo(0.28 * u, 0.16 * u); ctx.closePath();
      ctx.fillStyle = a; ctx.fill(); ctx.strokeStyle = outline; ctx.lineWidth = lw; ctx.stroke();
      mRRect(0.205 * u, 0.02 * u, 0.09 * u, 0.06 * u, 0.015 * u, '#8C5830', outline, lw * 0.8);
      mOval(0.24 * u, -0.03 * u, 0.07 * u, 0.095 * u, p, outline);
      break;
    }

    case 'oceanWave': {
      mOval(0, 0.32 * u, 0.28 * u, 0.065 * u, '#78E8FF', '#1888A8', lw * 0.9);
      ctx.beginPath();
      ctx.moveTo(-0.20 * u, 0.32 * u);
      ctx.bezierCurveTo(-0.22 * u, 0.05 * u, -0.18 * u, -0.32 * u, 0.04 * u, -0.36 * u);
      ctx.bezierCurveTo(0.20 * u, -0.38 * u, 0.25 * u, -0.22 * u, 0.14 * u, -0.15 * u);
      ctx.bezierCurveTo(0.05 * u, -0.11 * u, 0.02 * u, 0.08 * u, 0.16 * u, 0.32 * u);
      ctx.closePath();
      ctx.fillStyle = p; ctx.fill(); ctx.strokeStyle = '#107896'; ctx.lineWidth = lw; ctx.stroke();
      for (const [fx, fy, fr] of [[0.14, -0.33, 0.038], [0.20, -0.27, 0.030], [0.07, -0.37, 0.032], [-0.18, 0.30, 0.035], [0.14, 0.30, 0.035]]) {
        mOval(fx * u, fy * u, fr * u, fr * u, '#FFFFFF');
      }
      mOval(0.22 * u, -0.16 * u, 0.065 * u, 0.065 * u, 'rgba(76, 245, 155, 0.35)');
      mOval(0.22 * u, -0.16 * u, 0.038 * u, 0.044 * u, a, '#0F6E48', lw * 0.9);
      ctx.strokeStyle = '#0B4F33'; ctx.lineWidth = lw * 0.7;
      ctx.beginPath(); ctx.arc(0.22 * u, -0.16 * u, 0.018 * u, 0, Math.PI * 1.6); ctx.stroke();
      break;
    }

    case 'voyagerCanoe': {
      mLine(-0.02 * u, 0.14 * u, -0.02 * u, -0.40 * u, '#6E3F1D', lw * 1.6);
      ctx.beginPath();
      ctx.moveTo(-0.02 * u, -0.38 * u);
      ctx.quadraticCurveTo(0.24 * u, -0.24 * u, 0.28 * u, -0.02 * u);
      ctx.quadraticCurveTo(0.10 * u, 0.04 * u, -0.02 * u, 0.08 * u);
      ctx.closePath();
      ctx.fillStyle = s; ctx.fill(); ctx.strokeStyle = outline; ctx.lineWidth = lw; ctx.stroke();
      ctx.strokeStyle = a; ctx.lineWidth = lw * 1.4;
      ctx.beginPath(); ctx.arc(0.11 * u, -0.13 * u, 0.055 * u, 0, Math.PI * 1.75); ctx.stroke();
      ctx.beginPath(); ctx.arc(0.11 * u, -0.13 * u, 0.026 * u, Math.PI * 0.2, Math.PI * 1.9); ctx.stroke();

      ctx.beginPath();
      ctx.moveTo(-0.36 * u, 0.08 * u);
      ctx.quadraticCurveTo(-0.30 * u, 0.24 * u, 0, 0.24 * u);
      ctx.quadraticCurveTo(0.30 * u, 0.24 * u, 0.38 * u, 0.05 * u);
      ctx.lineTo(0.32 * u, 0.14 * u); ctx.lineTo(-0.28 * u, 0.14 * u); ctx.closePath();
      ctx.fillStyle = p; ctx.fill(); ctx.strokeStyle = outline; ctx.lineWidth = lw; ctx.stroke();
      mRRect(-0.18 * u, 0.11 * u, 0.36 * u, 0.045 * u, 0.015 * u, '#B9824C', outline, lw * 0.85);
      mOval(-0.04 * u, 0.28 * u, 0.22 * u, 0.032 * u, '#A46838', outline, lw * 0.85);
      break;
    }

    case 'tamatoaCrab': {
      for (const sgn of [-1, 1]) {
        for (const ly of [0.06, 0.14, 0.22]) {
          mPoly([[sgn * 0.16 * u, ly * u], [sgn * 0.32 * u, (ly + 0.02) * u], [sgn * 0.38 * u, (ly + 0.11) * u]], null, p, false, lw * 2.0);
        }
      }
      mPoly([[-0.24 * u, -0.02 * u], [-0.18 * u, -0.26 * u], [-0.04 * u, -0.34 * u], [0.10 * u, -0.30 * u], [0.22 * u, -0.18 * u], [0.24 * u, -0.02 * u]], s, outline);
      mOval(-0.08 * u, -0.22 * u, 0.045 * u, 0.045 * u, '#FFF066', '#B8860B', lw * 0.7);
      mOval(0.06 * u, -0.20 * u, 0.040 * u, 0.040 * u, '#FF4D6D', outline, lw * 0.7);
      mOval(0.14 * u, -0.12 * u, 0.035 * u, 0.035 * u, '#4DF0FF', outline, lw * 0.7);
      mOval(0, 0.05 * u, 0.25 * u, 0.15 * u, p, outline);
      mLine(-0.08 * u, -0.08 * u, -0.10 * u, -0.20 * u, p, lw * 2.2);
      mLine(0.08 * u, -0.08 * u, 0.10 * u, -0.20 * u, p, lw * 2.2);
      mOval(-0.10 * u, -0.22 * u, 0.042 * u, 0.045 * u, '#FFEE55', outline);
      mOval(0.10 * u, -0.22 * u, 0.042 * u, 0.045 * u, '#FFEE55', outline);
      mOval(-0.095 * u, -0.22 * u, 0.020 * u, 0.022 * u, '#1D70B8');
      mOval(0.105 * u, -0.22 * u, 0.015 * u, 0.017 * u, '#1D70B8');
      ctx.beginPath(); ctx.arc(0, 0.05 * u, 0.12 * u, 0.15, Math.PI - 0.15); ctx.closePath();
      ctx.fillStyle = '#FFFDF5'; ctx.fill(); ctx.strokeStyle = outline; ctx.lineWidth = lw * 0.9; ctx.stroke();
      for (const sgn of [-1, 1]) {
        mPoly([
          [sgn * 0.20 * u, -0.05 * u], [sgn * 0.34 * u, -0.08 * u], [sgn * 0.38 * u, -0.04 * u],
          [sgn * 0.27 * u, -0.01 * u], [sgn * 0.37 * u, 0.03 * u], [sgn * 0.32 * u, 0.07 * u],
          [sgn * 0.19 * u, 0.04 * u]
        ], a, outline);
      }
      break;
    }

    case 'spiritManta': {
      ctx.strokeStyle = p; ctx.lineWidth = lw * 1.6;
      ctx.beginPath(); ctx.moveTo(-0.18 * u, 0.04 * u); ctx.quadraticCurveTo(-0.34 * u, 0.14 * u, -0.44 * u, 0.06 * u); ctx.stroke();
      mPoly([[-0.22 * u, 0.02 * u], [0.02 * u, -0.32 * u], [0.32 * u, -0.03 * u], [0.38 * u, -0.07 * u], [0.34 * u, 0.01 * u], [0.38 * u, 0.08 * u], [0.30 * u, 0.05 * u], [0.02 * u, 0.30 * u]], p, '#0A6E8A');
      mPoly([[-0.14 * u, 0.02 * u], [0.02 * u, -0.22 * u], [0.24 * u, 0.01 * u], [0.02 * u, 0.21 * u]], a);
      ctx.strokeStyle = s; ctx.lineWidth = lw * 1.1;
      ctx.beginPath(); ctx.arc(0.03 * u, -0.08 * u, 0.055 * u, 0, Math.PI * 1.65); ctx.stroke();
      ctx.beginPath(); ctx.arc(0.03 * u, 0.09 * u, 0.055 * u, Math.PI * 0.35, Math.PI * 2.0); ctx.stroke();
      mLine(-0.08 * u, 0.01 * u, 0.22 * u, 0.01 * u, s, lw * 1.1);
      break;
    }

    case 'teFiti': {
      ctx.beginPath();
      ctx.moveTo(-0.34 * u, 0.32 * u);
      ctx.bezierCurveTo(-0.38 * u, -0.10 * u, -0.22 * u, -0.44 * u, 0, -0.44 * u);
      ctx.bezierCurveTo(0.22 * u, -0.44 * u, 0.36 * u, -0.10 * u, 0.34 * u, 0.32 * u);
      ctx.closePath();
      ctx.fillStyle = '#1E7D3E'; ctx.fill(); ctx.strokeStyle = '#104A23'; ctx.lineWidth = lw; ctx.stroke();
      mPoly([[-0.24 * u, 0.32 * u], [-0.18 * u, 0], [0.18 * u, 0], [0.24 * u, 0.32 * u]], p, '#104A23');
      mOval(0, 0.14 * u, 0.075 * u, 0.075 * u, 'rgba(114, 237, 136, 0.40)');
      ctx.strokeStyle = '#B8FFD0'; ctx.lineWidth = lw * 1.3;
      ctx.beginPath(); ctx.arc(0, 0.14 * u, 0.038 * u, 0, Math.PI * 1.75); ctx.stroke();
      mOval(0, -0.16 * u, 0.15 * u, 0.16 * u, p, '#104A23');
      ctx.strokeStyle = '#0D3B1C'; ctx.lineWidth = lw;
      ctx.beginPath(); ctx.arc(-0.055 * u, -0.17 * u, 0.032 * u, 0.2, Math.PI - 0.2); ctx.stroke();
      ctx.beginPath(); ctx.arc(0.055 * u, -0.17 * u, 0.032 * u, 0.2, Math.PI - 0.2); ctx.stroke();
      ctx.beginPath(); ctx.arc(0, -0.10 * u, 0.040 * u, 0.2, Math.PI - 0.2); ctx.stroke();
      for (const [fx, fy, col] of [[-0.12, -0.28, a], [-0.04, -0.32, '#FFB3C6'], [0.04, -0.32, a], [0.12, -0.28, '#FFB3C6']]) {
        mOval(fx * u, fy * u, 0.040 * u, 0.038 * u, col, '#104A23', lw * 0.7);
        mOval(fx * u, fy * u, 0.013 * u, 0.013 * u, '#FFE066');
      }
      break;
    }
  }
}

function drawCatKidCharacter(sp, u, phase, facingRight = true) {
  const { p, s, a, arch } = sp;
  const ink = '#181414';
  const lw = Math.max(1.4, 0.028 * u);
  ctx.lineJoin = 'round';
  ctx.lineCap = 'round';

  const inkedOval = (cx, cy, rx, ry, fill, stroke = ink, w = lw) => {
    ctx.beginPath();
    ctx.ellipse(cx, cy, Math.max(0.5, rx), Math.max(0.5, ry), 0, 0, Math.PI * 2);
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = w; ctx.stroke(); }
  };
  const inkedRRect = (x, y, w, h, r, fill, stroke = ink, sw = lw) => {
    const rr = Math.min(r, Math.abs(w) * 0.5, Math.abs(h) * 0.5);
    ctx.beginPath();
    ctx.roundRect(x, y, w, h, rr);
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = sw; ctx.stroke(); }
  };
  const inkedPoly = (pts, fill, stroke = ink, close = true, sw = lw) => {
    ctx.beginPath();
    ctx.moveTo(pts[0][0], pts[0][1]);
    for (let i = 1; i < pts.length; i++) ctx.lineTo(pts[i][0], pts[i][1]);
    if (close) ctx.closePath();
    if (fill) { ctx.fillStyle = fill; ctx.fill(); }
    if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = sw; ctx.stroke(); }
  };
  const inkLine = (x1, y1, x2, y2, col = ink, w = lw) => {
    ctx.strokeStyle = col; ctx.lineWidth = w;
    ctx.beginPath(); ctx.moveTo(x1, y1); ctx.lineTo(x2, y2); ctx.stroke();
  };
  const pilkeyEye = (x, y, h = 0.048 * u) => {
    inkLine(x, y - h * 0.5, x, y + h * 0.5, ink, Math.max(1.8, 0.026 * u));
  };
  const drawLabelUpright = (text, x, y, fontPx, color) => {
    ctx.save();
    ctx.translate(x, y);
    if (!facingRight) ctx.scale(-1, 1);
    ctx.fillStyle = color;
    ctx.font = `900 ${Math.max(7, Math.round(fontPx))}px system-ui, sans-serif`;
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText(text, 0, 0);
    ctx.restore();
  };

  const drawBabyFrogBase = (bodyCol, opts = {}) => {
    const fstep = Math.sin(phase) * 0.025 * u;
    for (const [fx, st] of [[-0.10, fstep], [0.10, -fstep]]) {
      inkedPoly([
        [fx * u - 0.03 * u, 0.16 * u], [fx * u - 0.08 * u, 0.28 * u + st],
        [fx * u - 0.04 * u, 0.25 * u + st], [fx * u, 0.29 * u + st],
        [fx * u + 0.04 * u, 0.25 * u + st], [fx * u + 0.08 * u, 0.28 * u + st],
        [fx * u + 0.03 * u, 0.16 * u]
      ], bodyCol);
    }
    if (opts.raiseHand) {
      inkLine(-0.18 * u, 0.02 * u, -0.26 * u, 0.10 * u, ink, lw * 1.3);
      inkLine(0.17 * u, -0.04 * u, 0.26 * u, -0.26 * u, ink, lw * 1.3);
      for (const ang of [-0.4, -0.15, 0.1, 0.35]) {
        inkLine(0.26 * u, -0.26 * u, (0.26 + Math.sin(ang) * 0.06) * u, -0.32 * u, ink, lw * 0.9);
      }
    } else {
      inkLine(-0.18 * u, 0.01 * u, -0.27 * u, 0.09 * u, ink, lw * 1.3);
      inkLine(0.18 * u, 0.01 * u, 0.27 * u, 0.07 * u, ink, lw * 1.3);
    }
    inkedOval(0, 0, 0.21 * u, 0.20 * u, bodyCol);
    inkedOval(-0.075 * u, -0.13 * u, 0.068 * u, 0.072 * u, '#FFFFFF');
    inkedOval(0.075 * u, -0.13 * u, 0.068 * u, 0.072 * u, '#FFFFFF');
    inkedOval(-0.062 * u, -0.125 * u, 0.024 * u, 0.028 * u, ink, null);
    inkedOval(0.085 * u, -0.125 * u, 0.024 * u, 0.028 * u, ink, null);
    if (opts.eyelashes) {
      for (const [ex, dir] of [[-0.13, -1], [0.13, 1]]) {
        inkLine(ex * u, -0.17 * u, (ex + dir * 0.04) * u, -0.20 * u, ink, lw * 0.95);
        inkLine(ex * u, -0.14 * u, (ex + dir * 0.045) * u, -0.16 * u, ink, lw * 0.95);
      }
    }
    if (opts.freckleCol) {
      for (const [fx, fy] of [[-0.13, -0.02], [-0.10, 0.01], [-0.14, 0.02], [0.13, -0.02], [0.10, 0.01], [0.14, 0.02]]) {
        inkedOval(fx * u, fy * u, 0.011 * u, 0.011 * u, opts.freckleCol, null);
      }
    }
    ctx.strokeStyle = ink; ctx.lineWidth = lw;
    ctx.beginPath(); ctx.arc(0.01 * u, 0, 0.11 * u, 0.18, Math.PI - 0.18); ctx.stroke();
  };

  const step = Math.sin(phase) * 0.03 * u;

  switch (arch) {
    case 'mollyTadpole': {
      const pulse = 0.55 + 0.35 * Math.sin(phase * 2.2);
      ctx.strokeStyle = `rgba(168, 110, 232, ${pulse.toFixed(2)})`; ctx.lineWidth = lw * 0.95;
      ctx.beginPath(); ctx.arc(0.02 * u, -0.05 * u, 0.30 * u, -0.8, 0.8); ctx.stroke();
      ctx.beginPath(); ctx.arc(0.02 * u, -0.05 * u, 0.36 * u, 2.4, 3.9); ctx.stroke();
      const wag = Math.sin(phase * 2.0) * 0.04 * u;
      ctx.beginPath();
      ctx.moveTo(-0.12 * u, -0.04 * u);
      ctx.quadraticCurveTo(-0.30 * u, -0.13 * u + wag, -0.40 * u, wag);
      ctx.quadraticCurveTo(-0.28 * u, 0.12 * u + wag, -0.12 * u, 0.06 * u);
      ctx.closePath();
      ctx.fillStyle = s; ctx.fill(); ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();
      inkedOval(0.04 * u, -0.02 * u, 0.19 * u, 0.18 * u, p);
      inkedOval(-0.02 * u, -0.09 * u, 0.058 * u, 0.064 * u, '#FFFFFF');
      inkedOval(0.11 * u, -0.09 * u, 0.058 * u, 0.064 * u, '#FFFFFF');
      inkedOval(-0.008 * u, -0.088 * u, 0.021 * u, 0.025 * u, ink, null);
      inkedOval(0.122 * u, -0.088 * u, 0.021 * u, 0.025 * u, ink, null);
      inkLine(-0.07 * u, -0.13 * u, -0.105 * u, -0.155 * u, ink, lw * 0.9);
      inkLine(0.16 * u, -0.13 * u, 0.195 * u, -0.155 * u, ink, lw * 0.9);
      ctx.strokeStyle = ink; ctx.lineWidth = lw;
      ctx.beginPath(); ctx.arc(0.05 * u, 0.01 * u, 0.085 * u, 0.15, Math.PI - 0.15); ctx.stroke();
      inkedRRect(0.24 * u, 0.06 * u, 0.14 * u, 0.036 * u, 0.01 * u, '#FFD43B');
      inkedPoly([[0.38 * u, 0.06 * u], [0.43 * u, 0.078 * u], [0.38 * u, 0.096 * u]], '#F5CBA7');
      inkedRRect(0.21 * u, 0.06 * u, 0.032 * u, 0.036 * u, 0.008 * u, '#F78FB3');
      break;
    }
    case 'naomiFrog': {
      drawBabyFrogBase(p, { eyelashes: true });
      inkedRRect(0.20 * u, -0.04 * u, 0.14 * u, 0.17 * u, 0.018 * u, '#FFFFFF');
      inkLine(0.23 * u, 0.01 * u, 0.31 * u, 0.01 * u, ink, lw * 0.7);
      inkLine(0.23 * u, 0.05 * u, 0.31 * u, 0.05 * u, ink, lw * 0.7);
      inkLine(0.23 * u, 0.09 * u, 0.29 * u, 0.09 * u, s, lw * 0.8);
      break;
    }
    case 'melvinFrog': {
      drawBabyFrogBase(p, { freckleCol: a, raiseHand: true });
      inkedPoly([[-0.10 * u, 0.11 * u], [0, 0.16 * u], [-0.10 * u, 0.21 * u]], s);
      inkedPoly([[0.10 * u, 0.11 * u], [0, 0.16 * u], [0.10 * u, 0.21 * u]], s);
      inkedOval(0, 0.16 * u, 0.026 * u, 0.026 * u, s);
      break;
    }
    case 'poppyFrog': {
      drawBabyFrogBase(p, { eyelashes: true, freckleCol: s });
      inkedRRect(0.20 * u, -0.03 * u, 0.14 * u, 0.16 * u, 0.018 * u, '#FFFFFF');
      inkedOval(0.27 * u, 0.04 * u, 0.034 * u, 0.030 * u, '#F2F4F8', ink, lw * 0.65);
      inkedOval(0.26 * u, 0.038 * u, 0.008 * u, 0.008 * u, ink, null);
      inkedOval(0.282 * u, 0.038 * u, 0.008 * u, 0.008 * u, ink, null);
      break;
    }
    case 'starlaFrog': {
      drawBabyFrogBase(p, { eyelashes: true, freckleCol: s });
      inkLine(0.24 * u, 0.08 * u, 0.30 * u, -0.04 * u, '#7A3E18', lw * 0.9);
      inkedPoly([[0.30 * u, -0.13 * u], [0.36 * u, -0.07 * u], [0.33 * u, 0], [0.26 * u, -0.01 * u], [0.24 * u, -0.08 * u]], a);
      break;
    }
    case 'kipFrog': {
      drawBabyFrogBase(p, { freckleCol: s });
      inkedPoly([[0.15 * u, 0.12 * u], [0.32 * u, 0.12 * u], [0.36 * u, 0], [0.21 * u, 0]], a);
      inkLine(0.13 * u, 0.12 * u, 0.33 * u, 0.12 * u, ink, lw * 1.2);
      break;
    }
    case 'catKidPresident': {
      inkedPoly([[-0.08 * u, -0.06 * u], [-0.30 * u, 0.10 * u], [-0.26 * u, 0.25 * u], [-0.02 * u, 0.18 * u]], s);
      inkedOval(-0.06 * u, 0.28 * u + step, 0.05 * u, 0.03 * u, p);
      inkedOval(0.06 * u, 0.28 * u - step, 0.05 * u, 0.03 * u, p);
      inkedRRect(-0.10 * u, 0.04 * u, 0.20 * u, 0.22 * u, 0.07 * u, p);
      inkLine(-0.07 * u, 0.12 * u, 0.07 * u, 0.12 * u, ink, lw * 1.15);
      inkLine(-0.075 * u, 0.18 * u, 0.075 * u, 0.18 * u, ink, lw * 1.15);
      inkedPoly([[-0.15 * u, -0.22 * u], [-0.18 * u, -0.42 * u], [-0.03 * u, -0.30 * u]], p);
      inkedPoly([[0.03 * u, -0.30 * u], [0.18 * u, -0.42 * u], [0.15 * u, -0.22 * u]], p);
      inkedOval(0, -0.14 * u, 0.19 * u, 0.175 * u, p);
      inkedRRect(-0.15 * u, -0.22 * u, 0.30 * u, 0.11 * u, 0.05 * u, ink);
      inkedOval(-0.06 * u, -0.165 * u, 0.042 * u, 0.036 * u, '#FFFFFF', null);
      inkedOval(0.065 * u, -0.165 * u, 0.042 * u, 0.036 * u, '#FFFFFF', null);
      pilkeyEye(-0.058 * u, -0.165 * u, 0.042 * u);
      pilkeyEye(0.067 * u, -0.165 * u, 0.042 * u);
      inkedOval(0.01 * u, -0.095 * u, 0.022 * u, 0.016 * u, ink, null);
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.9;
      ctx.beginPath(); ctx.arc(0.01 * u, -0.065 * u, 0.06 * u, 0.15, Math.PI - 0.15); ctx.stroke();
      inkedRRect(0.12 * u, -0.02 * u, 0.22 * u, 0.052 * u, 0.012 * u, a);
      inkedPoly([[0.34 * u, -0.02 * u], [0.41 * u, 0.006 * u], [0.34 * u, 0.032 * u]], '#F5CBA7');
      inkedRRect(0.08 * u, -0.02 * u, 0.042 * u, 0.052 * u, 0.01 * u, '#F78FB3');
      break;
    }
    case 'flippyDad': {
      inkedPoly([[-0.22 * u, 0], [-0.36 * u, -0.13 * u], [-0.32 * u, 0], [-0.36 * u, 0.13 * u]], s);
      inkedPoly([[-0.08 * u, -0.16 * u], [-0.02 * u, -0.28 * u], [0.06 * u, -0.17 * u]], p);
      ctx.beginPath(); ctx.ellipse(0, 0, 0.23 * u, 0.18 * u, 0, Math.PI * 0.5, Math.PI * 1.5); ctx.closePath();
      ctx.fillStyle = s; ctx.fill();
      ctx.beginPath(); ctx.ellipse(0, 0, 0.23 * u, 0.18 * u, 0, -Math.PI * 0.5, Math.PI * 0.5); ctx.closePath();
      ctx.fillStyle = p; ctx.fill();
      ctx.beginPath(); ctx.ellipse(0, 0, 0.23 * u, 0.18 * u, 0, 0, Math.PI * 2);
      ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();
      inkLine(0, -0.18 * u, 0, 0.18 * u, ink, lw);
      inkedOval(-0.10 * u, -0.06 * u, 0.020 * u, 0.020 * u, '#5EC8E8', ink, lw * 0.7);
      inkedOval(-0.10 * u, 0.05 * u, 0.020 * u, 0.020 * u, '#5EC8E8', ink, lw * 0.7);
      inkedOval(0.10 * u, -0.05 * u, 0.048 * u, 0.052 * u, '#FFFFFF');
      inkedOval(0.115 * u, -0.05 * u, 0.018 * u, 0.022 * u, ink, null);
      inkedOval(0.23 * u, 0.03 * u, 0.036 * u, 0.024 * u, '#F78FB3');
      inkedOval(0.23 * u, 0.065 * u, 0.036 * u, 0.024 * u, '#F78FB3');
      inkLine(-0.04 * u, 0.13 * u, 0.16 * u, 0.22 * u, '#8A99AD', lw * 1.8);
      inkedOval(0.24 * u, 0.22 * u, 0.13 * u, 0.032 * u, '#FFFFFF');
      inkedPoly([[0.17 * u, 0.21 * u], [0.31 * u, 0.21 * u], [0.24 * u, 0.12 * u]], a);
      break;
    }
    case 'monsterCheese': {
      for (const side of [-1, 1]) {
        for (let k = 0; k < 4; k++) {
          const ly = (-0.06 + k * 0.065) * u, wag = Math.sin(phase * 1.8 + k) * 0.02 * u;
          inkedPoly([[side * 0.18 * u, ly], [side * 0.33 * u, ly - 0.04 * u + wag], [side * 0.39 * u, ly + 0.09 * u + wag]], null, s, false, lw * 2.2);
          inkedPoly([[side * 0.18 * u, ly], [side * 0.33 * u, ly - 0.04 * u + wag], [side * 0.39 * u, ly + 0.09 * u + wag]], null, ink, false, lw * 0.75);
        }
      }
      inkedRRect(-0.21 * u, -0.14 * u, 0.42 * u, 0.30 * u, 0.06 * u, '#B87328');
      inkedPoly([[-0.22 * u, -0.05 * u], [0.22 * u, -0.05 * u], [0.24 * u, 0.08 * u], [0.14 * u, 0.18 * u], [0.04 * u, 0.11 * u], [-0.06 * u, 0.19 * u], [-0.18 * u, 0.12 * u], [-0.24 * u, 0.05 * u]], s);
      inkedRRect(-0.20 * u, -0.18 * u, 0.40 * u, 0.27 * u, 0.065 * u, p);
      inkedOval(-0.08 * u, -0.07 * u, 0.065 * u, 0.068 * u, a);
      inkedOval(0.08 * u, -0.07 * u, 0.065 * u, 0.068 * u, a);
      inkedOval(-0.07 * u, -0.07 * u, 0.022 * u, 0.025 * u, ink, null);
      inkedOval(0.09 * u, -0.07 * u, 0.022 * u, 0.025 * u, ink, null);
      inkedRRect(-0.14 * u, 0.01 * u, 0.28 * u, 0.10 * u, 0.03 * u, '#5A1818');
      for (const fx of [-0.10, -0.03, 0.04, 0.11]) {
        inkedPoly([[fx * u - 0.02 * u, 0.01 * u], [fx * u + 0.02 * u, 0.01 * u], [fx * u, 0.065 * u]], '#FFFFFF');
      }
      break;
    }
    case 'frogzilla': {
      for (const [sy, sx] of [[-0.26, -0.14], [-0.14, -0.21], [-0.01, -0.22], [0.12, -0.19]]) {
        inkedPoly([[sx * u, (sy - 0.05) * u], [(sx - 0.12) * u, sy * u], [sx * u, (sy + 0.05) * u]], s);
      }
      inkedPoly([[-0.14 * u, 0.18 * u], [-0.32 * u, 0.26 * u], [-0.14 * u, 0.27 * u]], p);
      inkedOval(-0.06 * u, 0.30 * u, 0.09 * u, 0.04 * u, p);
      inkedOval(0.11 * u, 0.30 * u, 0.09 * u, 0.04 * u, p);
      inkedOval(-0.01 * u, 0.03 * u, 0.21 * u, 0.26 * u, p);
      inkedOval(0.05 * u, 0.07 * u, 0.12 * u, 0.17 * u, a, null);
      inkedOval(-0.05 * u, -0.23 * u, 0.062 * u, 0.066 * u, '#FFFFFF');
      inkedOval(0.09 * u, -0.23 * u, 0.062 * u, 0.066 * u, '#FFFFFF');
      inkedOval(-0.035 * u, -0.23 * u, 0.022 * u, 0.026 * u, ink, null);
      inkedOval(0.105 * u, -0.23 * u, 0.022 * u, 0.026 * u, ink, null);
      inkedRRect(0.01 * u, -0.13 * u, 0.19 * u, 0.09 * u, 0.025 * u, '#7A1E24');
      for (const tx of [0.04, 0.10, 0.16]) {
        inkedPoly([[tx * u - 0.018 * u, -0.13 * u], [tx * u + 0.018 * u, -0.13 * u], [tx * u, -0.09 * u]], '#FFFFFF');
      }
      inkLine(0.14 * u, -0.01 * u, 0.26 * u, -0.06 * u, ink, lw * 1.6);
      inkedRRect(0.22 * u, 0.14 * u, 0.11 * u, 0.18 * u, 0.01 * u, s);
      drawLabelUpright('BOX', 0.275 * u, 0.23 * u, 0.055 * u, ink);
      break;
    }
    case 'fluffyCloud': {
      for (const [rx, col] of [[-0.08, '#FF8FAB'], [0, '#FFD166'], [0.08, a]]) {
        inkLine(rx * u, 0.14 * u, (rx - 0.03) * u, 0.28 * u, col, lw * 1.8);
      }
      ctx.beginPath();
      ctx.moveTo(-0.16 * u, 0.125 * u);
      ctx.arc(-0.16 * u, 0.02 * u, 0.105 * u, Math.PI * 0.5, Math.PI * 1.45);
      ctx.arc(-0.07 * u, -0.10 * u, 0.12 * u, Math.PI * 0.95, Math.PI * 1.85);
      ctx.arc(0.08 * u, -0.09 * u, 0.125 * u, Math.PI * 1.15, Math.PI * 1.95);
      ctx.arc(0.18 * u, 0.02 * u, 0.105 * u, -Math.PI * 0.35, Math.PI * 0.5);
      ctx.closePath();
      ctx.fillStyle = p; ctx.fill(); ctx.strokeStyle = ink; ctx.lineWidth = lw; ctx.stroke();
      inkedOval(-0.11 * u, 0.02 * u, 0.036 * u, 0.022 * u, s, null);
      inkedOval(0.12 * u, 0.02 * u, 0.036 * u, 0.022 * u, s, null);
      pilkeyEye(-0.055 * u, -0.03 * u, 0.055 * u);
      pilkeyEye(0.065 * u, -0.03 * u, 0.055 * u);
      ctx.strokeStyle = ink; ctx.lineWidth = lw;
      ctx.beginPath(); ctx.arc(0.005 * u, 0.01 * u, 0.05 * u, 0.15, Math.PI - 0.15); ctx.stroke();
      break;
    }
    case 'mechaMolly': {
      inkedOval(-0.10 * u, 0.33 * u, 0.04 * u, 0.055 * u, '#62D4F5', ink, lw * 0.8);
      inkedOval(0.10 * u, 0.33 * u, 0.04 * u, 0.055 * u, '#62D4F5', ink, lw * 0.8);
      inkedRRect(-0.14 * u, 0.14 * u, 0.08 * u, 0.13 * u, 0.02 * u, s);
      inkedRRect(0.06 * u, 0.14 * u, 0.08 * u, 0.13 * u, 0.02 * u, s);
      inkedRRect(-0.16 * u, 0.24 * u, 0.12 * u, 0.06 * u, 0.02 * u, p);
      inkedRRect(0.04 * u, 0.24 * u, 0.12 * u, 0.06 * u, 0.02 * u, p);
      inkLine(-0.20 * u, -0.02 * u, -0.31 * u, 0.05 * u, s, lw * 2.4);
      inkLine(-0.20 * u, -0.02 * u, -0.31 * u, 0.05 * u, ink, lw * 0.8);
      inkLine(0.20 * u, -0.02 * u, 0.31 * u, -0.08 * u, s, lw * 2.4);
      inkLine(0.20 * u, -0.02 * u, 0.31 * u, -0.08 * u, ink, lw * 0.8);
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 1.2;
      ctx.beginPath(); ctx.arc(-0.33 * u, 0.07 * u, 0.036 * u, 0.4, Math.PI * 1.6); ctx.stroke();
      ctx.beginPath(); ctx.arc(0.33 * u, -0.10 * u, 0.036 * u, -0.6, Math.PI * 0.9); ctx.stroke();
      inkedPoly([[-0.14 * u, -0.25 * u], [-0.18 * u, -0.36 * u], [-0.07 * u, -0.28 * u]], p);
      inkedPoly([[0.07 * u, -0.28 * u], [0.18 * u, -0.36 * u], [0.14 * u, -0.25 * u]], p);
      inkedRRect(-0.20 * u, -0.10 * u, 0.40 * u, 0.26 * u, 0.07 * u, p);
      inkedRRect(-0.13 * u, 0.02 * u, 0.26 * u, 0.10 * u, 0.03 * u, s);
      inkedOval(0, -0.15 * u, 0.17 * u, 0.15 * u, 'rgba(195, 240, 255, 0.78)');
      inkedOval(0.01 * u, -0.14 * u, 0.095 * u, 0.085 * u, a);
      inkedOval(-0.02 * u, -0.17 * u, 0.026 * u, 0.028 * u, '#FFFFFF');
      inkedOval(0.045 * u, -0.17 * u, 0.026 * u, 0.028 * u, '#FFFFFF');
      inkedOval(-0.015 * u, -0.17 * u, 0.010 * u, 0.012 * u, ink, null);
      inkedOval(0.05 * u, -0.17 * u, 0.010 * u, 0.012 * u, ink, null);
      ctx.strokeStyle = ink; ctx.lineWidth = lw * 0.8;
      ctx.beginPath(); ctx.arc(0.015 * u, -0.125 * u, 0.038 * u, 0.15, Math.PI - 0.15); ctx.stroke();
      break;
    }
  }
}

function drawArchetype(sp, u, phase, facingRight = true) {
  if (sp.biome === 'dogMan') {
    drawDogManCharacter(sp, u, phase, facingRight);
    return;
  }
  if (sp.biome === 'moana') {
    drawMoanaCharacter(sp, u, phase);
    return;
  }
  if (sp.biome === 'catKidClub') {
    drawCatKidCharacter(sp, u, phase, facingRight);
    return;
  }
  const { p, s, a, arch } = sp;
  switch (arch) {
    case 'giraffe':
      legs(-0.22*u, 0.14*u, 0.08*u, 0.09*u, 0.34*u, p); oval(0, 0.05*u, 0.31*u, 0.17*u, p);
      tri(0.12*u, -0.02*u, 0.31*u, -0.66*u, 0.43*u, -0.62*u, p); tri(0.12*u, -0.02*u, 0.43*u, -0.62*u, 0.26*u, 0.06*u, p);
      oval(-0.10*u, 0.02*u, 0.06*u, 0.05*u, s); oval(0.08*u, 0.01*u, 0.05*u, 0.05*u, s); oval(0.26*u, -0.32*u, 0.045*u, 0.05*u, s);
      oval(0.41*u, -0.68*u, 0.13*u, 0.08*u, p); oval(0.36*u, -0.82*u, 0.03*u, 0.03*u, s); eye(0.45*u, -0.69*u, 0.026*u);
      break;

    case 'elephant':
      legs(-0.30*u, 0.12*u, 0.10*u, 0.15*u, 0.32*u, p); oval(-0.04*u, 0, 0.40*u, 0.27*u, p); oval(0.34*u, -0.13*u, 0.19*u, 0.19*u, p);
      ctx.strokeStyle = p; ctx.lineWidth = 0.11 * u; ctx.lineCap = 'round';
      ctx.beginPath(); ctx.moveTo(0.46*u, -0.10*u); ctx.quadraticCurveTo(0.62*u, 0.05*u, 0.56*u, 0.24*u); ctx.stroke();
      oval(0.20*u, -0.14*u, 0.12*u, 0.16*u, s);
      ctx.strokeStyle = a; ctx.lineWidth = 0.045 * u;
      ctx.beginPath(); ctx.moveTo(0.42*u, -0.02*u); ctx.quadraticCurveTo(0.50*u, 0.05*u, 0.57*u, -0.04*u); ctx.stroke();
      eye(0.42*u, -0.17*u, 0.028*u);
      break;

    case 'lion':
      legs(-0.28*u, 0.12*u, 0.10*u, 0.11*u, 0.28*u, p); oval(-0.05*u, 0.02*u, 0.35*u, 0.19*u, p);
      oval(0.30*u, -0.13*u, 0.23*u, 0.23*u, s); oval(0.34*u, -0.13*u, 0.16*u, 0.15*u, p); eye(0.40*u, -0.16*u, 0.026*u);
      break;

    case 'zebra':
      legs(-0.25*u, 0.14*u, 0.10*u, 0.09*u, 0.30*u, p); oval(-0.02*u, 0.02*u, 0.34*u, 0.18*u, p);
      oval(0.27*u, -0.20*u, 0.11*u, 0.17*u, p); oval(0.37*u, -0.34*u, 0.13*u, 0.09*u, p);
      ctx.fillStyle = s; [-0.20, -0.08, 0.04, 0.16].forEach(ox => ctx.fillRect(ox*u, -0.13*u, 0.045*u, 0.27*u));
      eye(0.41*u, -0.35*u, 0.025*u);
      break;

    case 'meerkat':
      oval(0, 0.05*u, 0.14*u, 0.31*u, p); oval(0.02*u, 0.06*u, 0.09*u, 0.22*u, s); oval(0.02*u, -0.31*u, 0.14*u, 0.12*u, p); eye(0.08*u, -0.32*u, 0.025*u);
      break;

    case 'tallBird':
    case 'pheasant':
      legs(-0.06*u, 0.04*u, 0.08*u, 0.036*u, arch === 'pheasant' ? 0.22*u : 0.36*u, s);
      if (arch === 'pheasant') tri(-0.20*u, -0.02*u, -0.68*u, -0.16*u, -0.18*u, 0.08*u, a);
      oval(0, 0, 0.25*u, 0.16*u, p);
      if (arch === 'pheasant') {
        oval(0.24*u, -0.18*u, 0.10*u, 0.09*u, s); eye(0.28*u, -0.19*u, 0.022*u);
      } else {
        ctx.strokeStyle = p; ctx.lineWidth = 0.07*u; ctx.beginPath(); ctx.moveTo(0.16*u, -0.05*u); ctx.quadraticCurveTo(0.32*u, -0.24*u, 0.25*u, -0.46*u); ctx.stroke();
        oval(0.27*u, -0.48*u, 0.09*u, 0.08*u, p); oval(0.36*u, -0.47*u, 0.06*u, 0.035*u, a); eye(0.29*u, -0.49*u, 0.022*u);
      }
      break;

    case 'roundBird':
    case 'cardinal':
    case 'witchOwl':
      oval(0, 0, 0.20*u, 0.24*u, p); oval(0.03*u, 0.04*u, 0.13*u, 0.16*u, s); oval(0.02*u, -0.22*u, 0.15*u, 0.13*u, p);
      if (arch === 'cardinal') {
        tri(-0.08*u, -0.32*u, 0, -0.48*u, 0.09*u, -0.32*u, p); tri(0.14*u, -0.26*u, 0.26*u, -0.22*u, 0.14*u, -0.18*u, a);
      } else if (arch === 'witchOwl') {
        ctx.fillStyle = s; ctx.fillRect(-0.18*u, -0.36*u, 0.38*u, 0.05*u);
        tri(-0.12*u, -0.34*u, 0.01*u, -0.64*u, 0.14*u, -0.34*u, s);
      }
      eye(0.08*u, -0.23*u, 0.025*u);
      break;

    case 'fish':
    case 'stripedFish':
    case 'whaleShark':
    case 'flippy': {
      if (arch === 'flippy') {
        ctx.strokeStyle = a; ctx.lineWidth = 0.04*u;
        ctx.beginPath(); ctx.ellipse(0, 0, 0.56*u, 0.32*u, 0, 0, Math.PI * 2); ctx.stroke();
      }
      const swing = Math.sin(phase * 2.3) * 0.05 * u;
      tri(-0.30*u, 0, -0.54*u, -0.20*u + swing, -0.54*u, 0.20*u + swing, arch === 'fish' ? a : p);
      oval(0.02*u, 0, 0.38*u, 0.20*u, p);
      if (arch === 'stripedFish') {
        ctx.fillStyle = s; ctx.fillRect(-0.06*u, -0.17*u, 0.09*u, 0.34*u); ctx.fillRect(0.14*u, -0.15*u, 0.07*u, 0.30*u);
      } else if (arch === 'whaleShark') {
        [-0.16, -0.02, 0.12].forEach(dx => oval(dx*u, -0.05*u, 0.025*u, 0.025*u, s));
      } else if (arch === 'flippy') {
        oval(0.16*u, -0.06*u, 0.16*u, 0.11*u, s);
      }
      eye(0.25*u, -0.04*u, 0.03*u);
      break;
    }

    case 'turtle':
      oval(0.14*u, 0.18*u, 0.11*u, 0.14*u, a); oval(-0.22*u, 0.16*u, 0.09*u, 0.10*u, a); oval(0.39*u, -0.02*u, 0.12*u, 0.09*u, a);
      oval(0, -0.02*u, 0.35*u, 0.21*u, p); oval(0, -0.03*u, 0.23*u, 0.12*u, s); eye(0.44*u, -0.03*u, 0.025*u);
      break;

    case 'manta': {
      const flap = Math.sin(phase * 1.6) * 0.08 * u;
      ctx.fillStyle = p;
      ctx.beginPath(); ctx.moveTo(0.42*u, 0); ctx.quadraticCurveTo(0.18*u, -0.28*u, -0.05*u, -0.42*u + flap); ctx.quadraticCurveTo(-0.22*u, -0.10*u, -0.36*u, 0); ctx.quadraticCurveTo(-0.22*u, 0.10*u, -0.05*u, 0.42*u - flap); ctx.closePath(); ctx.fill();
      oval(0.05*u, 0, 0.18*u, 0.09*u, s); eye(0.28*u, -0.05*u, 0.024*u, '#FFFFFF');
      break;
    }

    case 'seahorse':
      oval(0, 0, 0.12*u, 0.19*u, p); oval(0.04*u, -0.28*u, 0.12*u, 0.11*u, p); ctx.fillStyle = p; ctx.fillRect(0.10*u, -0.31*u, 0.14*u, 0.06*u);
      ctx.strokeStyle = p; ctx.lineWidth = 0.07*u; ctx.beginPath(); ctx.moveTo(0, 0.16*u); ctx.quadraticCurveTo(-0.10*u, 0.36*u, 0.12*u, 0.34*u); ctx.stroke();
      eye(0.07*u, -0.29*u, 0.024*u);
      break;

    case 'octopus':
      oval(0, -0.14*u, 0.22*u, 0.20*u, p); ctx.strokeStyle = s; ctx.lineWidth = 0.07*u; ctx.lineCap = 'round';
      for (let i = -2; i <= 2; i++) { const xo = i * 0.10 * u; ctx.beginPath(); ctx.moveTo(xo, 0); ctx.quadraticCurveTo(xo + Math.sin(phase + i)*0.06*u, 0.18*u, xo*1.4, 0.28*u); ctx.stroke(); }
      eye(0.09*u, -0.14*u, 0.028*u);
      break;

    case 'starfish':
      ctx.fillStyle = p; ctx.beginPath();
      for (let i = 0; i < 10; i++) { const ang = (i * Math.PI / 5) - Math.PI / 2, rad = (i % 2 === 0) ? 0.34*u : 0.15*u; const x = Math.cos(ang)*rad, y = Math.sin(ang)*rad; if (i === 0) ctx.moveTo(x, y); else ctx.lineTo(x, y); }
      ctx.closePath(); ctx.fill(); oval(0, 0, 0.06*u, 0.06*u, s);
      break;

    case 'crab':
      oval(0, 0.02*u, 0.26*u, 0.16*u, p); oval(0.26*u, -0.18*u, 0.08*u, 0.08*u, s); oval(-0.26*u, -0.18*u, 0.08*u, 0.08*u, s);
      eye(0.09*u, -0.10*u, 0.024*u); eye(-0.09*u, -0.10*u, 0.024*u);
      break;

    case 'foxLike':
    case 'kitsune':
    case 'acornSquirrel':
    case 'eevee':
    case 'zuzu':
      if (arch === 'kitsune') {
        [-0.16, -0.04, 0.09].forEach(yo => { oval(-0.44*u, yo*u, 0.18*u, 0.07*u, p); oval(-0.58*u, yo*u, 0.05*u, 0.05*u, a); });
      } else if (arch === 'zuzu') {
        oval(-0.37*u, -0.07*u, 0.09*u, 0.09*u, p);
      } else {
        oval(-0.40*u, -0.06*u, 0.17*u, 0.12*u, p); oval(-0.52*u, -0.06*u, 0.06*u, 0.07*u, s);
      }
      legs(-0.20*u, 0.10*u, 0.10*u, 0.08*u, 0.24*u, (arch === 'eevee' || arch === 'zuzu') ? p : a);
      oval(-0.02*u, 0.02*u, 0.28*u, 0.16*u, p);
      if (arch === 'eevee') oval(0.16*u, -0.06*u, 0.14*u, 0.12*u, s);
      oval(0.27*u, -0.15*u, 0.14*u, 0.12*u, p);
      if (arch === 'zuzu') {
        oval(0.19*u, -0.13*u, 0.07*u, 0.10*u, s); oval(0.27*u, -0.29*u, 0.05*u, 0.04*u, a);
      } else {
        tri(0.18*u, -0.23*u, 0.24*u, arch === 'eevee' ? -0.48*u : -0.40*u, 0.31*u, -0.23*u, p);
      }
      if (arch === 'acornSquirrel') {
        oval(0.42*u, 0.04*u, 0.09*u, 0.10*u, s); ctx.fillStyle = '#4A2E16'; ctx.fillRect(0.33*u, -0.09*u, 0.18*u, 0.06*u);
      }
      eye(0.32*u, -0.17*u, 0.025*u);
      break;

    case 'deer':
    case 'moose':
    case 'reindeer':
    case 'redNoseReindeer':
      legs(-0.25*u, 0.14*u, 0.08*u, 0.08*u, 0.32*u, p); oval(-0.02*u, 0.01*u, 0.34*u, 0.17*u, p); oval(0.30*u, -0.22*u, 0.14*u, 0.12*u, p);
      if (arch === 'moose') oval(0.22*u, -0.42*u, 0.14*u, 0.10*u, s);
      else if (arch === 'deer') [-0.14, 0.0, 0.10].forEach(dx => oval(dx*u, -0.02*u, 0.028*u, 0.028*u, s));
      else {
        ctx.strokeStyle = s; ctx.lineWidth = 0.04*u; ctx.lineCap = 'round';
        ctx.beginPath(); ctx.moveTo(0.25*u, -0.32*u); ctx.lineTo(0.17*u, -0.56*u); ctx.moveTo(0.21*u, -0.44*u); ctx.lineTo(0.30*u, -0.51*u); ctx.stroke();
        ctx.fillStyle = a; ctx.fillRect(0.15*u, -0.14*u, 0.12*u, 0.055*u);
        if (arch === 'redNoseReindeer') { oval(0.45*u, -0.21*u, 0.08*u, 0.08*u, 'rgba(255,59,59,0.35)'); oval(0.45*u, -0.21*u, 0.045*u, 0.045*u, a); }
      }
      eye(0.35*u, -0.24*u, 0.025*u);
      break;

    case 'rabbit':
    case 'jackalope':
      oval(0.20*u, -0.38*u, 0.04*u, 0.14*u, p); oval(0.27*u, -0.36*u, 0.04*u, 0.13*u, a); oval(-0.34*u, 0.04*u, 0.07*u, 0.07*u, s);
      if (arch === 'jackalope') { ctx.strokeStyle = a; ctx.lineWidth = 0.035*u; ctx.beginPath(); ctx.moveTo(0.26*u, -0.26*u); ctx.lineTo(0.35*u, -0.52*u); ctx.stroke(); }
      oval(-0.02*u, 0.04*u, 0.30*u, 0.20*u, p); oval(0.25*u, -0.12*u, 0.14*u, 0.13*u, p); eye(0.30*u, -0.14*u, 0.026*u);
      break;

    case 'bear':
    case 'polarBear':
      legs(-0.24*u, 0.10*u, 0.12*u, 0.12*u, 0.24*u, p); oval(-0.02*u, 0.02*u, 0.34*u, 0.21*u, p); oval(0.26*u, -0.13*u, 0.15*u, 0.14*u, p); oval(0.22*u, -0.26*u, 0.05*u, 0.05*u, p);
      if (arch === 'polarBear') { ctx.fillStyle = s; ctx.fillRect(0.12*u, -0.06*u, 0.16*u, 0.08*u); ctx.fillStyle = a; ctx.fillRect(0.15*u, 0.01*u, 0.07*u, 0.16*u); }
      else oval(0.35*u, -0.11*u, 0.07*u, 0.06*u, s);
      eye(0.31*u, -0.15*u, 0.025*u);
      break;

    case 'moth':
    case 'moonSprite':
    case 'fruitBat': {
      const fl = Math.sin(phase * 3.0) * 0.05 * u;
      if (arch === 'moonSprite') oval(0, 0, 0.34*u, 0.34*u, 'rgba(255,234,166,0.28)');
      oval(-0.14*u, fl, 0.18*u, 0.20*u, arch === 'moonSprite' ? s : p);
      oval(0.14*u, -fl, 0.18*u, 0.20*u, s);
      oval(0.0, 0, 0.08*u, 0.16*u, arch === 'moonSprite' ? p : p);
      if (arch === 'fruitBat') { eye(-0.03*u, -0.05*u, 0.02*u, a); eye(0.04*u, -0.05*u, 0.02*u, a); }
      break;
    }

    // --- PREHISTORIC & CHARMANDER / LAPRAS ---
    case 'brachiosaurus':
      legs(-0.26*u, 0.12*u, 0.08*u, 0.13*u, 0.32*u, p); tri(-0.32*u, -0.04*u, -0.66*u, 0.16*u, -0.28*u, 0.14*u, p); oval(-0.03*u, 0.02*u, 0.33*u, 0.20*u, p);
      ctx.strokeStyle = p; ctx.lineWidth = 0.13*u; ctx.lineCap = 'round'; ctx.beginPath(); ctx.moveTo(0.18*u, -0.04*u); ctx.quadraticCurveTo(0.28*u, -0.38*u, 0.34*u, -0.68*u); ctx.stroke();
      oval(0.40*u, -0.70*u, 0.12*u, 0.08*u, p); oval(0.38*u, -0.77*u, 0.055*u, 0.045*u, s); eye(0.45*u, -0.70*u, 0.025*u);
      break;

    case 'triceratops':
      legs(-0.28*u, 0.10*u, 0.10*u, 0.12*u, 0.28*u, p); tri(-0.34*u, -0.04*u, -0.58*u, 0.12*u, -0.30*u, 0.14*u, p); oval(-0.03*u, 0.01*u, 0.35*u, 0.21*u, p);
      oval(0.20*u, -0.16*u, 0.13*u, 0.19*u, s); oval(0.33*u, -0.11*u, 0.16*u, 0.13*u, p);
      tri(0.35*u, -0.20*u, 0.56*u, -0.33*u, 0.39*u, -0.13*u, a); tri(0.44*u, -0.13*u, 0.55*u, -0.19*u, 0.47*u, -0.07*u, a); eye(0.36*u, -0.13*u, 0.025*u);
      break;

    case 'stegosaurus':
    case 'ankylosaurus':
    case 'spinosaurus':
      legs(-0.26*u, 0.10*u, 0.10*u, 0.11*u, 0.26*u, p);
      if (arch === 'spinosaurus') oval(-0.03*u, -0.22*u, 0.25*u, 0.19*u, s);
      else [-0.22, -0.08, 0.05, 0.17].forEach(dx => tri((dx - 0.06)*u, -0.15*u, dx*u, -0.36*u, (dx + 0.06)*u, -0.15*u, s));
      oval(-0.03*u, 0, 0.35*u, 0.19*u, p); tri(-0.34*u, -0.05*u, -0.64*u, 0.04*u, -0.32*u, 0.10*u, p);
      if (arch === 'ankylosaurus') oval(-0.64*u, 0.04*u, 0.07*u, 0.06*u, s);
      oval(0.36*u, -0.08*u, 0.13*u, 0.10*u, p); eye(0.41*u, -0.10*u, 0.024*u);
      break;

    case 'trex':
    case 'bipedDino':
    case 'parasaur':
    case 'charmander':
      legs(-0.10*u, 0.06*u, 0.10*u, 0.10*u, 0.30*u, p); tri(-0.22*u, -0.10*u, -0.62*u, 0.04*u, -0.18*u, 0.12*u, p);
      if (arch === 'charmander') oval(-0.64*u, -0.02*u, 0.08*u, 0.11*u, a);
      oval(0, -0.03*u, 0.26*u, 0.19*u, p); oval(0.04*u, 0.02*u, 0.16*u, 0.11*u, s);
      oval(0.26*u, -0.27*u, arch === 'trex' ? 0.18*u : 0.14*u, arch === 'trex' ? 0.13*u : 0.11*u, p);
      if (arch === 'parasaur') { ctx.strokeStyle = s; ctx.lineWidth = 0.065*u; ctx.lineCap = 'round'; ctx.beginPath(); ctx.moveTo(0.22*u, -0.33*u); ctx.lineTo(-0.04*u, -0.50*u); ctx.stroke(); }
      ctx.fillStyle = p; ctx.fillRect(0.18*u, -0.10*u, 0.11*u, 0.045*u); eye(0.31*u, -0.30*u, 0.026*u);
      break;

    case 'pterosaur': {
      const flap = Math.sin(phase * 1.8) * 0.10 * u;
      tri(0.05*u, 0, -0.36*u, -0.44*u + flap, -0.24*u, 0.08*u, p); tri(0.05*u, 0, -0.22*u, 0.38*u - flap, 0.22*u, 0.06*u, s);
      oval(0.01*u, 0, 0.19*u, 0.10*u, p); tri(0.16*u, -0.13*u, -0.05*u, -0.25*u, 0.24*u, -0.04*u, s); tri(0.18*u, -0.13*u, 0.56*u, -0.05*u, 0.18*u, 0.01*u, a);
      eye(0.24*u, -0.07*u, 0.024*u);
      break;
    }

    case 'plesiosaur':
    case 'hippocamp':
    case 'lapras':
      oval(-0.05*u, 0.05*u, 0.29*u, 0.15*u, p);
      if (arch === 'lapras') oval(-0.08*u, -0.10*u, 0.22*u, 0.13*u, s);
      oval(-0.12*u, 0.16*u, 0.10*u, 0.06*u, arch === 'lapras' ? p : s);
      oval(0.12*u, 0.16*u, 0.11*u, 0.06*u, arch === 'lapras' ? p : s);
      ctx.strokeStyle = p; ctx.lineWidth = 0.10*u; ctx.lineCap = 'round'; ctx.beginPath(); ctx.moveTo(0.16*u, -0.01*u); ctx.quadraticCurveTo(0.30*u, -0.20*u, 0.32*u, -0.42*u); ctx.stroke();
      oval(0.36*u, -0.44*u, 0.12*u, 0.08*u, p);
      if (arch === 'hippocamp') { ctx.strokeStyle = a; ctx.lineWidth = 0.08*u; ctx.beginPath(); ctx.moveTo(-0.32*u, 0.03*u); ctx.quadraticCurveTo(-0.56*u, 0.15*u, -0.52*u, -0.16*u); ctx.stroke(); }
      eye(0.40*u, -0.45*u, 0.024*u);
      break;

    // --- MYTHICAL, CHARIZARD & HALLOWEEN STEED ---
    case 'unicorn':
    case 'pegasus':
    case 'pumpkinSteed':
      oval(-0.41*u, -0.05*u, 0.13*u, 0.09*u, arch === 'pumpkinSteed' ? p : s);
      legs(-0.25*u, 0.14*u, 0.10*u, 0.085*u, 0.30*u, p);
      if (arch === 'pegasus') oval(-0.03*u, -0.28*u + Math.sin(phase * 1.9)*0.08*u, 0.19*u, 0.18*u, s);
      oval(-0.03*u, 0.01*u, 0.33*u, 0.17*u, p); oval(0.24*u, -0.22*u, 0.10*u, 0.16*u, p); oval(0.35*u, -0.35*u, 0.13*u, 0.09*u, p);
      if (arch === 'unicorn') {
        oval(0.16*u, -0.24*u, 0.05*u, 0.13*u, s); tri(0.35*u, -0.41*u, 0.52*u, -0.63*u, 0.43*u, -0.37*u, a);
      } else if (arch === 'pumpkinSteed') {
        tri(-0.18*u, -0.14*u, -0.02*u, -0.54*u, 0.12*u, -0.14*u, p);
        oval(0.16*u, -0.52*u, 0.11*u, 0.10*u, s); oval(0.18*u, -0.53*u, 0.03*u, 0.03*u, a);
      }
      eye(0.39*u, -0.36*u, 0.025*u, arch === 'pumpkinSteed' ? a : '#1A181C');
      break;

    case 'dragon':
    case 'griffin':
    case 'charizard': {
      const flap = Math.sin(phase * 1.7) * 0.08 * u;
      tri(-0.06*u, -0.10*u, -0.32*u, -0.56*u + flap, 0.18*u, -0.24*u, s);
      legs(-0.26*u, 0.12*u, 0.10*u, 0.11*u, 0.28*u, p); tri(-0.32*u, -0.04*u, -0.64*u, 0.08*u, -0.28*u, 0.12*u, p);
      if (arch === 'charizard') oval(-0.66*u, 0.04*u, 0.08*u, 0.11*u, a);
      oval(-0.02*u, 0.01*u, 0.34*u, 0.19*u, p); oval(0.32*u, -0.23*u, 0.14*u, 0.12*u, arch === 'griffin' ? s : p);
      if (arch === 'dragon') { tri(0.22*u, -0.31*u, 0.12*u, -0.49*u, 0.30*u, -0.31*u, a); oval(0.53*u, -0.21*u, 0.036*u, 0.036*u, a); }
      else if (arch === 'griffin') tri(0.42*u, -0.27*u, 0.54*u, -0.20*u, 0.42*u, -0.16*u, a);
      eye(0.36*u, -0.25*u, 0.026*u);
      break;
    }

    case 'phoenix': {
      const flap = Math.sin(phase * 2.1) * 0.09 * u;
      [-0.06, 0.03, 0.12].forEach(dy => oval(-0.42*u, dy*u, 0.19*u, 0.045*u, s));
      oval(-0.01*u, -0.26*u + flap, 0.21*u, 0.18*u, p); oval(0.01*u, 0, 0.25*u, 0.16*u, p); oval(0.26*u, -0.17*u, 0.12*u, 0.11*u, s);
      tri(0.35*u, -0.21*u, 0.47*u, -0.16*u, 0.35*u, -0.12*u, a); eye(0.30*u, -0.19*u, 0.024*u);
      break;
    }

    // --- CHRISTMAS, HALLOWEEN & THANKSGIVING ---
    case 'snowman':
      oval(0, 0.20*u, 0.26*u, 0.20*u, p); oval(0, -0.11*u, 0.20*u, 0.17*u, p); oval(0, -0.38*u, 0.15*u, 0.14*u, p);
      ctx.fillStyle = '#22262E'; ctx.fillRect(-0.18*u, -0.55*u, 0.36*u, 0.05*u); ctx.fillRect(-0.12*u, -0.73*u, 0.24*u, 0.19*u);
      ctx.fillStyle = s; ctx.fillRect(-0.16*u, -0.28*u, 0.32*u, 0.075*u); ctx.fillRect(0.04*u, -0.23*u, 0.075*u, 0.18*u);
      tri(0.08*u, -0.41*u, 0.27*u, -0.37*u, 0.08*u, -0.33*u, a); eye(0.05*u, -0.42*u, 0.024*u);
      break;

    case 'gingerbread':
      legs(-0.16*u, 0.04*u, 0.10*u, 0.12*u, 0.26*u, p); ctx.fillStyle = p; ctx.fillRect(-0.34*u, -0.16*u, 0.68*u, 0.12*u);
      oval(0, -0.03*u, 0.18*u, 0.19*u, p); oval(0, -0.35*u, 0.17*u, 0.15*u, p); oval(0, -0.08*u, 0.04*u, 0.04*u, a); oval(0, 0.04*u, 0.04*u, 0.04*u, s);
      eye(-0.05*u, -0.37*u, 0.024*u, s); eye(0.06*u, -0.37*u, 0.024*u, s);
      break;

    case 'penguin':
      oval(0, 0.04*u, 0.22*u, 0.30*u, p); oval(0.02*u, 0.06*u, 0.15*u, 0.22*u, s); ctx.fillStyle = a; ctx.fillRect(-0.18*u, -0.21*u, 0.36*u, 0.075*u);
      tri(0.15*u, -0.31*u, 0.28*u, -0.27*u, 0.15*u, -0.23*u, '#F59E28'); eye(0.09*u, -0.31*u, 0.024*u, '#FFFFFF');
      break;

    case 'elf':
    case 'nutcracker':
    case 'scarecrow':
    case 'skeleton':
    case 'chief':
    case 'reporter':
      legs(-0.14*u, 0.04*u, 0.12*u, 0.10*u, 0.26*u, arch === 'skeleton' ? p : s);
      if (arch === 'scarecrow') { ctx.fillStyle = p; ctx.fillRect(-0.38*u, -0.18*u, 0.76*u, 0.10*u); }
      ctx.fillStyle = arch === 'scarecrow' ? s : p;
      ctx.fillRect(-0.18*u, -0.22*u, 0.36*u, 0.38*u);
      if (arch === 'skeleton') {
        ctx.fillStyle = '#262136';
        [-0.14, -0.04, 0.06].forEach(ry => ctx.fillRect(-0.14*u, ry*u, 0.28*u, 0.04*u));
        oval(0, -0.20*u, 0.07*u, 0.04*u, a);
      }
      oval(0, -0.33*u, 0.15*u, 0.13*u, (arch === 'nutcracker') ? '#F5D5B8' : (arch === 'scarecrow' || arch === 'skeleton') ? p : s);
      if (arch === 'elf') {
        tri(-0.17*u, -0.43*u, -0.04*u, -0.74*u, 0.16*u, -0.43*u, p); oval(-0.04*u, -0.76*u, 0.045*u, 0.045*u, '#F5C842');
      } else if (arch === 'nutcracker') {
        ctx.fillStyle = s; ctx.fillRect(-0.16*u, -0.73*u, 0.32*u, 0.29*u); oval(0, -0.09*u, 0.036*u, 0.036*u, a); oval(0, 0.03*u, 0.036*u, 0.036*u, a);
      } else if (arch === 'scarecrow') {
        ctx.fillStyle = a; ctx.fillRect(-0.24*u, -0.46*u, 0.48*u, 0.055*u); tri(-0.16*u, -0.44*u, 0, -0.72*u, 0.16*u, -0.44*u, a);
      } else if (arch === 'chief') {
        ctx.fillStyle = p; ctx.fillRect(-0.17*u, -0.53*u, 0.36*u, 0.11*u);
        ctx.fillStyle = '#241C18'; ctx.fillRect(0.01*u, -0.29*u, 0.13*u, 0.045*u);
        ctx.fillStyle = a; ctx.fillRect(-0.03*u, -0.18*u, 0.06*u, 0.19*u);
      } else if (arch === 'reporter') {
        oval(-0.05*u, -0.40*u, 0.13*u, 0.10*u, a);
        ctx.fillStyle = '#333640'; ctx.fillRect(0.22*u, -0.16*u, 0.055*u, 0.15*u); oval(0.25*u, -0.19*u, 0.05*u, 0.05*u, '#57A8F2');
      }
      eye(0.06*u, -0.34*u, 0.023*u);
      break;

    case 'sleigh':
      ctx.strokeStyle = s; ctx.lineWidth = 0.05*u; ctx.lineCap = 'round';
      ctx.beginPath(); ctx.moveTo(-0.46*u, 0.18*u); ctx.lineTo(0.34*u, 0.18*u); ctx.quadraticCurveTo(0.48*u, 0.18*u, 0.50*u, -0.04*u); ctx.stroke();
      oval(-0.21*u, -0.12*u, 0.17*u, 0.16*u, a); ctx.fillStyle = p; ctx.fillRect(-0.42*u, -0.12*u, 0.76*u, 0.24*u);
      oval(0.28*u, -0.09*u, 0.12*u, 0.13*u, p); ctx.fillStyle = s; ctx.fillRect(-0.38*u, -0.04*u, 0.66*u, 0.045*u);
      break;

    case 'jackOLantern':
    case 'harvestGourd':
      ctx.fillStyle = a; ctx.fillRect(-0.05*u, -0.34*u, 0.10*u, 0.14*u);
      oval(0, 0.02*u, 0.32*u, 0.24*u, p);
      if (arch === 'jackOLantern') {
        tri(-0.16*u, -0.03*u, -0.09*u, -0.13*u, -0.02*u, -0.03*u, s);
        tri(0.04*u, -0.03*u, 0.11*u, -0.13*u, 0.18*u, -0.03*u, s);
        oval(0.01*u, 0.09*u, 0.15*u, 0.055*u, s);
      } else {
        oval(0.22*u, 0.09*u, 0.15*u, 0.17*u, s);
      }
      break;

    case 'ghost':
      oval(0, -0.05*u, 0.24*u, 0.28*u, p);
      [-0.14, 0, 0.14].forEach(wx => oval(wx*u, 0.20*u, 0.07*u, 0.08*u, p));
      eye(-0.02*u, -0.11*u, 0.03*u, a); eye(0.11*u, -0.11*u, 0.03*u, a);
      break;

    case 'candyCorn':
    case 'pumpkinPie':
      if (arch === 'candyCorn') {
        tri(-0.26*u, 0.24*u, 0, -0.36*u, 0.26*u, 0.24*u, s);
        tri(-0.18*u, 0.06*u, 0, -0.36*u, 0.18*u, 0.06*u, p);
        tri(-0.09*u, -0.15*u, 0, -0.36*u, 0.09*u, -0.15*u, a);
        eye(-0.05*u, 0.03*u, 0.022*u); eye(0.06*u, 0.03*u, 0.022*u);
      } else {
        ctx.fillStyle = s; ctx.fillRect(-0.32*u, -0.15*u, 0.10*u, 0.35*u);
        tri(-0.24*u, -0.14*u, 0.34*u, 0.06*u, -0.24*u, 0.20*u, p);
        oval(0, -0.06*u, 0.09*u, 0.08*u, a); eye(0.09*u, 0.04*u, 0.022*u);
      }
      break;

    case 'moonWitch':
      ctx.strokeStyle = s; ctx.lineWidth = 0.05*u; ctx.lineCap = 'round';
      ctx.beginPath(); ctx.moveTo(-0.52*u, 0.12*u); ctx.lineTo(0.44*u, -0.04*u); ctx.stroke();
      tri(-0.46*u, 0.10*u, -0.70*u, 0, -0.66*u, 0.24*u, a);
      tri(-0.14*u, 0.08*u, 0.02*u, -0.32*u, 0.18*u, 0.04*u, p);
      oval(0.04*u, -0.35*u, 0.09*u, 0.09*u, a);
      tri(-0.14*u, -0.42*u, 0.02*u, -0.70*u, 0.18*u, -0.42*u, p);
      break;

    case 'turkey':
    case 'paradeTurkey':
      oval(-0.10*u, -0.10*u, 0.34*u, 0.31*u, s); oval(-0.10*u, -0.09*u, 0.24*u, 0.22*u, p);
      legs(-0.08*u, 0.06*u, 0.14*u, 0.04*u, 0.20*u, '#E69D35');
      oval(0.01*u, 0.04*u, 0.23*u, 0.18*u, p); oval(0.23*u, -0.21*u, 0.11*u, 0.11*u, p);
      oval(0.30*u, -0.15*u, 0.04*u, 0.065*u, '#E03E3E');
      if (arch === 'paradeTurkey') {
        ctx.fillStyle = a; ctx.fillRect(0.08*u, -0.34*u, 0.30*u, 0.05*u); ctx.fillRect(0.13*u, -0.52*u, 0.20*u, 0.19*u);
      }
      eye(0.26*u, -0.24*u, 0.024*u);
      break;

    case 'cornucopia':
      tri(0.18*u, -0.24*u, -0.52*u, -0.04*u, 0.18*u, 0.22*u, p);
      oval(0.19*u, -0.01*u, 0.13*u, 0.23*u, p); oval(0.28*u, 0.02*u, 0.12*u, 0.12*u, s); oval(0.36*u, 0.10*u, 0.08*u, 0.08*u, a);
      break;

    // --- POKÉMON MEADOW ---
    case 'pikachu':
      tri(-0.22*u, 0.04*u, -0.56*u, -0.30*u, -0.34*u, -0.06*u, p);
      legs(-0.18*u, 0.06*u, 0.14*u, 0.10*u, 0.18*u, p);
      oval(0, 0.03*u, 0.24*u, 0.19*u, p); oval(0.01*u, -0.26*u, 0.19*u, 0.16*u, p);
      tri(-0.14*u, -0.36*u, -0.25*u, -0.70*u, -0.02*u, -0.38*u, p);
      tri(0.04*u, -0.38*u, 0.20*u, -0.70*u, 0.16*u, -0.36*u, p);
      oval(-0.23*u, -0.68*u, 0.04*u, 0.04*u, s); oval(0.19*u, -0.68*u, 0.04*u, 0.04*u, s);
      oval(0.10*u, -0.21*u, 0.045*u, 0.045*u, a); eye(0.08*u, -0.29*u, 0.026*u);
      break;

    case 'bulbasaur':
      legs(-0.24*u, 0.10*u, 0.10*u, 0.12*u, 0.22*u, p);
      oval(-0.08*u, -0.20*u, 0.22*u, 0.17*u, s);
      oval(0, 0.01*u, 0.28*u, 0.17*u, p); oval(0.22*u, -0.11*u, 0.14*u, 0.12*u, p);
      eye(0.28*u, -0.13*u, 0.028*u, a);
      break;

    case 'squirtle':
      oval(-0.35*u, 0.05*u, 0.11*u, 0.11*u, p);
      legs(-0.16*u, 0.04*u, 0.12*u, 0.10*u, 0.22*u, p);
      oval(-0.08*u, -0.01*u, 0.20*u, 0.21*u, s); oval(0, 0, 0.16*u, 0.18*u, a);
      oval(0.10*u, -0.28*u, 0.14*u, 0.13*u, p); eye(0.15*u, -0.30*u, 0.026*u);
      break;

    case 'jigglypuff':
      tri(-0.22*u, -0.16*u, -0.28*u, -0.42*u, -0.06*u, -0.26*u, p);
      tri(0.06*u, -0.26*u, 0.28*u, -0.42*u, 0.22*u, -0.16*u, p);
      oval(0, 0, 0.28*u, 0.27*u, p);
      eye(-0.05*u, -0.05*u, 0.045*u, s); eye(0.12*u, -0.05*u, 0.045*u, s);
      break;

    case 'snorlax':
      oval(0, 0.04*u, 0.40*u, 0.30*u, p); oval(0, 0.06*u, 0.28*u, 0.22*u, s);
      oval(0, -0.32*u, 0.22*u, 0.16*u, p); oval(0, -0.31*u, 0.14*u, 0.11*u, s);
      tri(-0.20*u, -0.42*u, -0.14*u, -0.56*u, -0.06*u, -0.42*u, p);
      tri(0.06*u, -0.42*u, 0.14*u, -0.56*u, 0.20*u, -0.42*u, p);
      ctx.fillStyle = a; ctx.fillRect(-0.08*u, -0.32*u, 0.06*u, 0.025*u); ctx.fillRect(0.03*u, -0.32*u, 0.06*u, 0.025*u);
      break;

    case 'gengar':
      tri(-0.26*u, -0.18*u, -0.34*u, -0.48*u, -0.08*u, -0.28*u, p);
      tri(0.08*u, -0.28*u, 0.32*u, -0.48*u, 0.26*u, -0.18*u, p);
      oval(0, 0, 0.32*u, 0.30*u, p); oval(0.02*u, 0.06*u, 0.16*u, 0.06*u, s);
      eye(-0.05*u, -0.10*u, 0.03*u, a); eye(0.12*u, -0.10*u, 0.03*u, a);
      break;

    case 'togepi':
      [-0.14, 0, 0.14].forEach(sx => tri((sx - 0.07)*u, -0.22*u, sx*u, -0.44*u, (sx + 0.07)*u, -0.22*u, s));
      oval(0, -0.13*u, 0.22*u, 0.17*u, s); oval(0, 0.09*u, 0.26*u, 0.21*u, p);
      tri(-0.10*u, 0.12*u, -0.03*u, 0.01*u, 0.04*u, 0.12*u, a);
      eye(-0.05*u, -0.17*u, 0.022*u); eye(0.07*u, -0.17*u, 0.022*u);
      break;

    case 'mew':
      ctx.strokeStyle = p; ctx.lineWidth = 0.045*u; ctx.lineCap = 'round';
      ctx.beginPath(); ctx.moveTo(-0.14*u, 0.06*u); ctx.quadraticCurveTo(-0.52*u, 0.10*u, -0.46*u, -0.34*u); ctx.stroke();
      oval(-0.46*u, -0.36*u, 0.055*u, 0.045*u, p);
      oval(0, 0.06*u, 0.17*u, 0.18*u, p); oval(0.03*u, -0.22*u, 0.15*u, 0.13*u, p);
      eye(0.08*u, -0.23*u, 0.032*u, s);
      break;

    // --- DOG MAN PATROL ---
    case 'dogManHero':
    case 'barkKnight':
      if (arch === 'barkKnight') tri(-0.06*u, -0.22*u, -0.56*u, 0.18*u, -0.04*u, 0.16*u, s);
      legs(-0.14*u, 0.04*u, 0.12*u, 0.10*u, 0.24*u, s);
      ctx.fillStyle = s; ctx.fillRect(-0.18*u, -0.22*u, 0.36*u, 0.36*u);
      oval(0.06*u, -0.09*u, 0.045*u, 0.05*u, a);
      oval(0, -0.34*u, 0.16*u, 0.14*u, p); oval(0.17*u, -0.30*u, 0.11*u, 0.08*u, p);
      oval(0.26*u, -0.33*u, 0.035*u, 0.03*u, '#1E1A18');
      oval(-0.12*u, -0.29*u, 0.055*u, 0.11*u, '#8F5B28');
      ctx.fillStyle = s; ctx.fillRect(-0.16*u, -0.54*u, 0.34*u, 0.09*u);
      oval(0.01*u, -0.50*u, 0.03*u, 0.03*u, a);
      eye(0.06*u, -0.37*u, 0.024*u);
      break;

    case 'lilPetey':
    case 'catKid':
    case 'blackCat':
      if (arch === 'catKid') tri(-0.06*u, -0.18*u, -0.48*u, 0.16*u, -0.04*u, 0.14*u, s);
      ctx.strokeStyle = p; ctx.lineWidth = 0.07*u; ctx.lineCap = 'round';
      ctx.beginPath(); ctx.moveTo(-0.18*u, 0.08*u); ctx.quadraticCurveTo(-0.38*u, 0.12*u, -0.42*u, -0.16*u); ctx.stroke();
      legs(-0.14*u, 0.04*u, 0.12*u, 0.09*u, 0.22*u, p);
      oval(0, -0.02*u, 0.18*u, 0.18*u, p); oval(0, -0.31*u, 0.18*u, 0.15*u, p);
      tri(-0.16*u, -0.40*u, -0.18*u, -0.60*u, -0.02*u, -0.43*u, p);
      tri(0.02*u, -0.43*u, 0.18*u, -0.60*u, 0.16*u, -0.40*u, p);
      if (arch === 'blackCat') {
        ctx.fillStyle = s; ctx.fillRect(-0.18*u, -0.48*u, 0.36*u, 0.045*u);
        tri(-0.11*u, -0.47*u, 0, -0.73*u, 0.11*u, -0.47*u, s);
        eye(0.08*u, -0.31*u, 0.028*u, a);
      } else {
        ctx.fillStyle = arch === 'catKid' ? a : s;
        ctx.fillRect(-0.13*u, -0.08*u, 0.26*u, 0.038*u); ctx.fillRect(-0.13*u, 0.01*u, 0.26*u, 0.038*u);
        if (arch === 'catKid') ctx.fillRect(-0.10*u, -0.36*u, 0.25*u, 0.075*u);
        eye(0.08*u, -0.32*u, 0.024*u, arch === 'catKid' ? '#FFFFFF' : '#1A181C');
      }
      break;

    case 'eightyHD':
    case 'lightningDude':
      if (arch === 'lightningDude') tri(-0.10*u, -0.22*u, -0.54*u, 0.18*u, -0.06*u, 0.14*u, s);
      legs(-0.14*u, 0.04*u, 0.14*u, 0.10*u, 0.22*u, s);
      ctx.fillStyle = p; ctx.fillRect(-0.22*u, -0.24*u, 0.44*u, 0.40*u);
      oval(0, -0.34*u, 0.18*u, 0.14*u, p);
      ctx.fillStyle = s; ctx.fillRect(-0.02*u, -0.60*u, 0.04*u, 0.14*u);
      oval(0, -0.61*u, 0.05*u, 0.05*u, a);
      ctx.fillStyle = '#1D2733'; ctx.fillRect(-0.08*u, -0.38*u, 0.22*u, 0.08*u);
      oval(0.07*u, -0.34*u, 0.026*u, 0.026*u, a);
      if (arch === 'lightningDude') tri(-0.04*u, -0.14*u, 0.08*u, -0.04*u, -0.02*u, 0.08*u, a);
      break;

    case 'supaCopter':
      ctx.fillStyle = s; ctx.fillRect(-0.48*u, -0.42*u, 0.96*u, 0.045*u);
      ctx.fillRect(-0.03*u, -0.38*u, 0.06*u, 0.12*u);
      tri(-0.34*u, -0.14*u, 0, -0.32*u, 0.34*u, -0.14*u, s);
      ctx.fillStyle = p; ctx.fillRect(-0.28*u, -0.14*u, 0.56*u, 0.34*u);
      oval(0.13*u, 0.06*u, 0.09*u, 0.12*u, '#261C14');
      oval(-0.10*u, 0.0*u, 0.055*u, 0.06*u, a);
      break;

    // --- DEEP SPACE & DEFAULTS ---
    case 'ringedPlanet':
      oval(0, 0, 0.26*u, 0.26*u, p); ctx.strokeStyle = a; ctx.lineWidth = 0.06*u;
      ctx.beginPath(); ctx.ellipse(0, 0, 0.52*u, 0.10*u, -0.18, 0, Math.PI * 2); ctx.stroke();
      break;

    case 'galaxy':
      oval(0, 0, 0.44*u, 0.26*u, p + '66'); oval(0, 0, 0.30*u, 0.17*u, s + '99'); oval(0, 0, 0.13*u, 0.10*u, a);
      break;

    case 'comet':
      tri(0.18*u, -0.06*u, -0.56*u, 0.16*u, 0.18*u, 0.08*u, s + '88'); oval(0.20*u, 0, 0.14*u, 0.14*u, p); oval(0.20*u, 0, 0.08*u, 0.08*u, a);
      break;

    case 'astronaut':
      ctx.fillStyle = a; ctx.fillRect(-0.22*u, -0.12*u, 0.14*u, 0.28*u); oval(0, 0.05*u, 0.17*u, 0.21*u, p); oval(0.01*u, -0.24*u, 0.16*u, 0.15*u, p); oval(0.06*u, -0.24*u, 0.10*u, 0.09*u, s);
      break;

    case 'station':
      ctx.fillStyle = s; ctx.fillRect(-0.48*u, -0.12*u, 0.28*u, 0.24*u); ctx.fillRect(0.20*u, -0.12*u, 0.28*u, 0.24*u); oval(0, 0, 0.18*u, 0.18*u, p); oval(0, 0, 0.07*u, 0.07*u, a);
      break;

    case 'cluster':
      [[-0.16, -0.08, 0.07], [0.12, -0.12, 0.09], [0.04, 0.12, 0.08], [-0.08, 0.13, 0.06]].forEach(([dx, dy, r]) => oval(dx*u, dy*u, r*u, r*u, p));
      break;

    case 'orb':
      oval(0, 0, 0.24*u, 0.24*u, p); oval(-0.05*u, -0.06*u, 0.06*u, 0.06*u, s); oval(0.08*u, 0.06*u, 0.045*u, 0.045*u, s);
      break;

    case 'wizardToad':
    case 'orchardHedgehog':
      oval(-0.02*u, 0.04*u, 0.32*u, 0.20*u, p);
      if (arch === 'orchardHedgehog') oval(-0.06*u, -0.20*u, 0.11*u, 0.10*u, a);
      oval(0.26*u, -0.12*u, 0.14*u, 0.13*u, arch === 'orchardHedgehog' ? s : p);
      if (arch === 'wizardToad') tri(0.12*u, -0.22*u, 0.26*u, -0.54*u, 0.40*u, -0.22*u, s);
      eye(0.32*u, -0.14*u, 0.025*u);
      break;

    case 'barnMouse':
    case 'mummyPup':
      legs(-0.24*u, 0.12*u, 0.10*u, 0.10*u, 0.24*u, p);
      oval(-0.02*u, 0.02*u, 0.34*u, 0.20*u, p);
      oval(0.28*u, -0.14*u, 0.14*u, 0.13*u, p);
      if (arch === 'barnMouse') {
        oval(0.24*u, -0.28*u, 0.07*u, 0.07*u, a); oval(0.46*u, -0.09*u, 0.07*u, 0.035*u, s);
      } else {
        ctx.fillStyle = s; [-0.20, -0.04, 0.10].forEach(sx => ctx.fillRect(sx*u, -0.16*u, 0.045*u, 0.34*u));
        ctx.fillStyle = a; ctx.fillRect(0.16*u, -0.10*u, 0.12*u, 0.055*u);
      }
      eye(0.34*u, -0.16*u, 0.026*u);
      break;

    default:
      legs(-0.24*u, 0.12*u, 0.10*u, 0.10*u, 0.24*u, p);
      oval(-0.02*u, 0.02*u, 0.34*u, 0.20*u, p);
      oval(0.28*u, -0.14*u, 0.14*u, 0.13*u, arch === 'roundCritter' ? s : p);
      eye(0.34*u, -0.16*u, 0.026*u);
      break;
  }
}

function drawWeatherHaze(style, intensity, w, h, clock) {
  if (style === 'dustyHarmattan') {
    ctx.fillStyle = `rgba(212, 155, 84, ${(0.52 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(232, 190, 130, ${(0.42 * intensity).toFixed(2)})`, clock, 44);
  } else if (style === 'murkySilt') {
    ctx.fillStyle = `rgba(22, 78, 84, ${(0.58 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(78, 140, 138, ${(0.38 * intensity).toFixed(2)})`, clock, 30);
  } else if (style === 'woodlandFog') {
    ctx.fillStyle = `rgba(206, 217, 210, ${(0.54 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(255, 255, 255, ${(0.46 * intensity).toFixed(2)})`, clock, 22);
  } else if (style === 'cosmicStatic') {
    ctx.fillStyle = `rgba(36, 27, 69, ${(0.54 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    ctx.fillStyle = `rgba(140, 224, 255, ${(0.18 * intensity).toFixed(2)})`;
    for (let b = 0; b < 14; b++) ctx.fillRect(0, ((b / 14 + clock * 0.09) % 1.0) * h, w, 4);
  } else if (style === 'prehistoricMist') {
    ctx.fillStyle = `rgba(184, 196, 180, ${(0.56 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(230, 237, 226, ${(0.46 * intensity).toFixed(2)})`, clock, 24);
  } else if (style === 'enchantedShimmerFog') {
    ctx.fillStyle = `rgba(115, 82, 158, ${(0.54 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(224, 194, 255, ${(0.42 * intensity).toFixed(2)})`, clock, 22);
  } else if (style === 'christmasBlizzard') {
    ctx.fillStyle = `rgba(220, 234, 247, ${(0.60 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(255, 255, 255, ${(0.52 * intensity).toFixed(2)})`, clock, 54);
    ctx.strokeStyle = `rgba(255, 255, 255, ${(0.68 * intensity).toFixed(2)})`; ctx.lineWidth = 2.6; ctx.lineCap = 'round';
    for (let s = 0; s < 26; s++) {
      const sx = (clock * 230 + s * 73) % w, sy = h * (s / 26);
      ctx.beginPath(); ctx.moveTo(sx, sy); ctx.lineTo(sx + 28, sy + 9); ctx.stroke();
    }
  } else if (style === 'spookyCobwebFog') {
    ctx.fillStyle = `rgba(56, 32, 77, ${(0.58 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(124, 217, 146, ${(0.34 * intensity).toFixed(2)})`, clock, 28);
  } else if (style === 'autumnGust') {
    ctx.fillStyle = `rgba(201, 130, 66, ${(0.50 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(240, 186, 117, ${(0.40 * intensity).toFixed(2)})`, clock, 48);
  } else if (style === 'tallGrassRustle') {
    ctx.fillStyle = `rgba(109, 184, 120, ${(0.50 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(255, 240, 138, ${(0.40 * intensity).toFixed(2)})`, clock, 44);
  } else if (style === 'comicChaosCloud') {
    ctx.fillStyle = `rgba(214, 207, 194, ${(0.56 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(255, 255, 255, ${(0.50 * intensity).toFixed(2)})`, clock, 50);
  } else if (style === 'tropicalSquall') {
    ctx.fillStyle = `rgba(40, 120, 140, ${(0.54 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(184, 242, 250, ${(0.45 * intensity).toFixed(2)})`, clock, 54);
  } else if (style === 'paperAirplaneStorm') {
    ctx.fillStyle = `rgba(234, 226, 204, ${(0.54 * intensity).toFixed(2)})`; ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(255, 255, 255, ${(0.48 * intensity).toFixed(2)})`, clock, 46);
    ctx.fillStyle = `rgba(255, 255, 255, ${(0.76 * intensity).toFixed(2)})`;
    for (let pg = 0; pg < 12; pg++) {
      const px = (clock * 160 + pg * 97) % w, py = h * (0.10 + (pg % 6) * 0.14);
      ctx.fillRect(px, py, 22, 16);
    }
  }
}

function drawClouds(w, h, color, clock, speed) {
  ctx.fillStyle = color;
  const span = w + 360;
  for (let i = 0; i < 6; i++) {
    const x = ((clock * speed + i * 210) % span) - 240;
    const y = h * (0.16 + (i % 4) * 0.21);
    ctx.beginPath();
    ctx.ellipse(x + 150, y, 180, 66, 0, 0, Math.PI * 2);
    ctx.fill();
  }
}

// ============================================================================
// UI Rendering & Event Wiring
// ============================================================================
function renderBiomeTabs() {
  const wrap = document.getElementById('biomeTabs');
  wrap.innerHTML = '';
  Object.values(BIOMES).forEach(b => {
    const active = state.biome === b.id;
    const count = state.herds[b.id].filter(c => !c.isFleeing).length;
    const btn = document.createElement('button');
    btn.type = 'button';
    btn.role = 'tab';
    btn.ariaSelected = String(active);
    btn.className = active ? 'biome-pill active' : 'biome-pill';
    btn.innerHTML = `<span>${b.icon}</span><span>${b.title}</span>${count > 0 ? `<span class="mono">(${count})</span>` : ''}`;
    btn.onclick = e => {
      e.stopPropagation();
      if (state.biome === b.id) return;
      state.biome = b.id;
      saveSettings();
      resetSpawnTimerForBiome();
      renderBiomeTabs();
      updateWelcomeBadge();
    };
    wrap.appendChild(btn);
  });
  updateWelcomeBadge();
}

function updateWelcomeBadge() {
  const b = BIOMES[state.biome];
  document.getElementById('welcomeBiomeBadge').textContent = `${b.icon} ${b.title}`;
}

function renderPresetsAndSettings() {
  const welcomeWrap = document.getElementById('welcomePresets');
  const settingsWrap = document.getElementById('settingsPresetList');
  welcomeWrap.innerHTML = '';
  settingsWrap.innerHTML = '';

  PRESETS.forEach(pr => {
    const active = state.preset === pr.id;
    const chip = document.createElement('button');
    chip.type = 'button';
    chip.className = active ? 'preset-chip active' : 'preset-chip';
    chip.textContent = `${pr.icon} ${pr.title}`;
    chip.onclick = () => applyPreset(pr);
    welcomeWrap.appendChild(chip);

    const row = document.createElement('button');
    row.type = 'button';
    row.className = active ? 'option-row selected' : 'option-row';
    row.innerHTML = `
      <div>
        <div class="option-title">${pr.icon} ${pr.title}</div>
        <div class="option-sub">${pr.desc}</div>
      </div>
      <span class="check-dot"></span>
    `;
    row.onclick = () => applyPreset(pr);
    settingsWrap.appendChild(row);
  });

  document.querySelectorAll('.behavior-option').forEach(btn => {
    const sel = btn.dataset.behavior === state.tooLoudBehavior;
    btn.className = sel ? 'option-row behavior-option selected' : 'option-row behavior-option';
    btn.onclick = () => {
      state.tooLoudBehavior = btn.dataset.behavior;
      saveSettings();
      renderPresetsAndSettings();
    };
  });

  document.getElementById('thresholdSlider').value = Math.round(state.threshold * 100);
  document.getElementById('paceSelect').value = String(state.spawnInterval);
  document.getElementById('calBadgeText').textContent = state.calibration.isCalibrated ? 'Calibrated ✓' : 'Optional';
}

function applyPreset(pr) {
  state.preset = pr.id;
  state.threshold = pr.threshold;
  saveSettings();
  renderPresetsAndSettings();
}

function syncDemoControls() {
  document.getElementById('toggleDemoMode').checked = state.useDemoMode;
  const demoBar = document.getElementById('demoBar');
  if (state.isListening && state.useDemoMode) {
    demoBar.classList.remove('hidden');
  } else {
    demoBar.classList.add('hidden');
  }
  document.getElementById('micSourceLabel').textContent = state.useDemoMode
    ? 'Demo Room Slider'
    : (analyser ? 'Live Microphone' : 'Microphone Ready');
}

function updateCollectionBadges() {
  document.getElementById('spottedCountLabel').textContent = `${state.spotted.size}/${SPECIES.length}`;
  renderBiomeTabs();
  if (!document.getElementById('collectionModal').classList.contains('hidden')) {
    renderCollectionModal();
  }
}

function renderCollectionModal() {
  const tabsWrap = document.getElementById('collectionBiomeTabs');
  const grid = document.getElementById('collectionGrid');
  tabsWrap.innerHTML = '';
  grid.innerHTML = '';

  Object.values(BIOMES).forEach(b => {
    const active = state.collectionBiomeFilter === b.id;
    const tab = document.createElement('button');
    tab.type = 'button';
    tab.className = active ? 'sub-tab active' : 'sub-tab';
    const biomeList = SPECIES.filter(s => s.biome === b.id);
    const spottedHere = biomeList.filter(s => state.spotted.has(s.id)).length;
    tab.textContent = `${b.icon} ${b.title} (${spottedHere}/${biomeList.length})`;
    tab.onclick = () => {
      state.collectionBiomeFilter = b.id;
      renderCollectionModal();
    };
    tabsWrap.appendChild(tab);
  });

  const list = SPECIES.filter(s => s.biome === state.collectionBiomeFilter);
  list.forEach(sp => {
    const found = state.spotted.has(sp.id);
    const card = document.createElement('div');
    card.className = found ? 'species-card' : 'species-card unspotted';
    card.innerHTML = `
      <div class="species-head">
        <div class="species-name-wrap">
          <span class="species-swatch" style="background:${found ? sp.p : 'rgba(255,255,255,0.22)'}"></span>
          <span class="species-name">${found ? sp.name : 'Shy Mystery Friend'}</span>
        </div>
        <span class="rarity-tag rarity-${sp.rarity}">${sp.rarity}</span>
      </div>
      <p class="species-fact">${found ? sp.fact : `Stay calm and quiet in ${BIOMES[sp.biome].title} to spot this visitor.`}</p>
    `;
    grid.appendChild(card);
  });
}

function updateCalibrationModalUI() {
  const pill = document.getElementById('calStepPill');
  const center = document.getElementById('calCountdownText');
  const copy = document.getElementById('calInstructionText');
  const arc = document.getElementById('calProgressArc');
  const circ = 314.16;

  if (state.calPhase === 'silence') {
    const prog = 1 - Math.max(0, Math.min(1, state.calRemaining / 5.0));
    pill.textContent = 'Step 1 of 2 • Quiet Room';
    center.textContent = `${Math.ceil(state.calRemaining)}s`;
    copy.textContent = 'Shhh… let the room rest quietly so HushHabitat learns your background hum.';
    arc.setAttribute('stroke', '#5ec98f');
    arc.setAttribute('stroke-dashoffset', (circ * (1 - prog)).toFixed(2));
  } else if (state.calPhase === 'talking') {
    const prog = 1 - Math.max(0, Math.min(1, state.calRemaining / 5.0));
    pill.textContent = 'Step 2 of 2 • Normal Indoor Voice';
    center.textContent = `${Math.ceil(state.calRemaining)}s`;
    copy.textContent = 'Now chat or count out loud in a normal indoor family conversation voice!';
    arc.setAttribute('stroke', '#f5a638');
    arc.setAttribute('stroke-dashoffset', (circ * (1 - prog)).toFixed(2));
  } else if (state.calPhase === 'done' || state.calibration.isCalibrated) {
    pill.textContent = 'Room Calibrated ✓';
    center.textContent = '✓';
    copy.textContent = `Quiet room floor: ${Math.round(state.calibration.silenceDB)} dB • Normal voice: ${Math.round(state.calibration.talkingDB)} dB`;
    arc.setAttribute('stroke', '#5ec98f');
    arc.setAttribute('stroke-dashoffset', '0');
    document.getElementById('calBadgeText').textContent = 'Calibrated ✓';
  } else {
    pill.textContent = '10-Second Tuning';
    center.textContent = '🎙️';
    copy.textContent = 'Five seconds of silence and five seconds of normal indoor talking teach HushHabitat what your home and microphone sound like.';
    arc.setAttribute('stroke-dashoffset', String(circ));
  }
}

function updateLiveHUD() {
  const resting = state.herds[state.biome].filter(c => !c.isFleeing).length;
  document.getElementById('visitorCountText').textContent = `${resting} ${resting === 1 ? 'friend' : 'friends'} visiting`;

  const target = state.hasSpawnedFirst ? state.spawnInterval : state.firstSpawnTarget;
  const prog = Math.min(1, Math.max(0, state.quietProgress / Math.max(1, target)));
  document.getElementById('spawnRingArc').setAttribute('stroke-dashoffset', (56.55 * (1 - prog)).toFixed(2));

  const toastEl = document.getElementById('sceneToast');
  if (state.isListening && state.isTooLoud) {
    toastEl.textContent = BIOMES[state.biome].tooLoudMsg;
    toastEl.classList.remove('hidden');
  } else if (state.toastText && state.elapsed < state.toastUntil) {
    toastEl.textContent = state.toastText;
    toastEl.classList.remove('hidden');
  } else {
    toastEl.classList.add('hidden');
  }

  const pct = Math.round(state.smoothedLevel * 100);
  const goalPct = Math.round(state.threshold * 100);
  const fill = document.getElementById('parentMeterFill');
  fill.style.width = `${Math.max(2, pct)}%`;
  fill.style.background = state.smoothedLevel > state.threshold ? 'var(--warn)' : 'var(--accent)';
  document.getElementById('parentMeterLine').style.left = `${goalPct}%`;
  document.getElementById('goalPctLabel').textContent = `${goalPct}%`;

  const hazePct = Math.round(weatherHazeIntensity() * 100);
  document.getElementById('parentMeterStatus').textContent = state.isTooLoud
    ? (state.tooLoudBehavior === 'pauseScene' ? `Paused in Haze (${hazePct}%)` : `Too Loud • Haze ${hazePct}%`)
    : (state.overageAcc > 0.05 ? `Filtering Spike (${Math.round(state.overageAcc * 100)}%)` : `Calm • Haze 0%`);
}

async function beginSession(demo) {
  state.useDemoMode = demo;
  if (!demo) {
    await startRealMicrophone();
  } else {
    stopRealMicrophone();
  }
  // Always start a fresh quiet game with 0 leftover animals from prior runs
  resetQuietGame(false);
  state.isListening = true;
  state.chromeHidden = false;
  document.getElementById('topBar').classList.remove('chrome-hidden');
  document.getElementById('bottomBar').classList.remove('chrome-hidden');
  document.getElementById('welcomeCardWrap').classList.add('hidden');
  document.getElementById('bottomBar').classList.remove('hidden');
  syncDemoControls();
  requestWakeLock();
}

function endSession() {
  state.isListening = false;
  state.chromeHidden = false;
  stopRealMicrophone();
  releaseWakeLock();
  // Clear active visitors when ending a run so animals never persist into the next game
  resetQuietGame(false);
  document.getElementById('topBar').classList.remove('chrome-hidden');
  document.getElementById('bottomBar').classList.remove('chrome-hidden');
  document.getElementById('bottomBar').classList.add('hidden');
  document.getElementById('welcomeCardWrap').classList.remove('hidden');
}

// ============================================================================
// DOM Event Bindings
// ============================================================================
document.getElementById('btnStartMic').onclick = () => beginSession(false);
document.getElementById('btnStartDemo').onclick = () => {
  state.spawnInterval = 6.0;
  document.getElementById('paceSelect').value = '6';
  beginSession(true);
};
document.getElementById('btnResetGame').onclick = e => {
  e.stopPropagation();
  resetQuietGame(true);
};
document.getElementById('btnEndSession').onclick = e => {
  e.stopPropagation();
  endSession();
};

document.getElementById('habitatCanvas').addEventListener('click', () => {
  if (!state.isListening) return;
  state.chromeHidden = !state.chromeHidden;
  document.getElementById('topBar').classList.toggle('chrome-hidden', state.chromeHidden);
  document.getElementById('bottomBar').classList.toggle('chrome-hidden', state.chromeHidden);
});

document.getElementById('demoSlider').oninput = e => {
  const v = Number(e.target.value) / 100;
  state.demoLevel = v;
  const label = v < 0.25 ? 'Calm Whisper' : v < 0.55 ? 'Indoor Voices' : 'Loud Talking!';
  document.getElementById('demoReadout').textContent = `${Math.round(v * 100)}% (${label})`;
};

document.getElementById('btnDoorKnock').onclick = e => {
  e.stopPropagation();
  const prev = state.demoLevel;
  state.demoLevel = Math.min(0.96, state.threshold + 0.42);
  document.getElementById('demoSlider').value = Math.round(state.demoLevel * 100);
  document.getElementById('demoReadout').textContent = `${Math.round(state.demoLevel * 100)}% (Door Knock!)`;
  showToast('Brief spike (<1s) ignored — shy friends stay calm!', 3.4);
  setTimeout(() => {
    state.demoLevel = prev;
    document.getElementById('demoSlider').value = Math.round(prev * 100);
    document.getElementById('demoReadout').textContent = `${Math.round(prev * 100)}% (Calm Whisper)`;
  }, 450);
};

document.getElementById('btnInviteNow').onclick = e => {
  e.stopPropagation();
  if (state.isListening) spawnVisitor();
};

function openModal(id) {
  document.getElementById(id).classList.remove('hidden');
}
function closeModal(id) {
  document.getElementById(id).classList.add('hidden');
}

document.getElementById('btnSettings').onclick = e => {
  e.stopPropagation();
  renderPresetsAndSettings();
  syncDemoControls();
  openModal('settingsModal');
};

document.getElementById('btnCollection').onclick = e => {
  e.stopPropagation();
  state.collectionBiomeFilter = state.biome;
  renderCollectionModal();
  openModal('collectionModal');
};

document.querySelectorAll('[data-close]').forEach(btn => {
  btn.onclick = () => closeModal(btn.dataset.close);
});

document.querySelectorAll('.modal-backdrop').forEach(backdrop => {
  backdrop.addEventListener('click', e => {
    if (e.target === backdrop) {
      if (backdrop.id === 'calibrationModal' && (state.calPhase === 'silence' || state.calPhase === 'talking')) {
        state.calPhase = 'idle';
      }
      backdrop.classList.add('hidden');
    }
  });
});

document.getElementById('thresholdSlider').oninput = e => {
  state.threshold = Number(e.target.value) / 100;
  state.preset = 'custom';
  saveSettings();
  renderPresetsAndSettings();
};

document.getElementById('paceSelect').onchange = e => {
  state.spawnInterval = Number(e.target.value);
  saveSettings();
};

document.getElementById('toggleDemoMode').onchange = async e => {
  const wantDemo = e.target.checked;
  state.useDemoMode = wantDemo;
  if (state.isListening) {
    if (wantDemo) stopRealMicrophone();
    else await startRealMicrophone();
  }
  syncDemoControls();
};

document.getElementById('btnResetScene').onclick = () => {
  resetQuietGame(true);
  closeModal('settingsModal');
};

document.getElementById('btnResetSpottedSettings').onclick = () => {
  resetSpottedCollection();
  closeModal('settingsModal');
};

document.getElementById('btnResetSpottedModal').onclick = () => {
  resetSpottedCollection();
};

document.getElementById('btnOpenCalibration').onclick = () => {
  closeModal('settingsModal');
  state.calPhase = state.calibration.isCalibrated ? 'done' : 'idle';
  updateCalibrationModalUI();
  openModal('calibrationModal');
};

document.getElementById('btnCloseCalibration').onclick = () => {
  if (state.calPhase === 'silence' || state.calPhase === 'talking') {
    state.calPhase = 'idle';
    if (!state.isListening) stopRealMicrophone();
  }
  closeModal('calibrationModal');
};

document.getElementById('btnBeginCalibration').onclick = async () => {
  if (!state.useDemoMode && !analyser) {
    await startRealMicrophone();
  }
  state.calSilenceSamples = [];
  state.calTalkSamples = [];
  state.calPhase = 'silence';
  state.calRemaining = 5.0;
  updateCalibrationModalUI();
};

document.getElementById('btnResetCalibration').onclick = () => {
  state.calibration = { silenceDB: -54.0, talkingDB: -18.0, isCalibrated: false };
  state.calPhase = 'idle';
  saveSettings();
  updateCalibrationModalUI();
  renderPresetsAndSettings();
};

if ('serviceWorker' in navigator) {
  window.addEventListener('load', () => {
    navigator.serviceWorker.register('./sw.js').catch(() => {});
  });
}

// ============================================================================
// Boot & 60fps Loop
// ============================================================================
loadPersisted();
resizeCanvas();
renderBiomeTabs();
renderPresetsAndSettings();
updateCollectionBadges();
syncDemoControls();

let prevMs = performance.now();
function loop(nowMs) {
  const dt = Math.min(0.1, Math.max(0.004, (nowMs - prevMs) / 1000));
  prevMs = nowMs;
  stepEngine(dt);
  drawHabitat(nowMs / 1000);
  updateLiveHUD();
  requestAnimationFrame(loop);
}
requestAnimationFrame(loop);
