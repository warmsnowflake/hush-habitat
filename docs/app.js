// ============================================================================
// HushHabitat — Full-Screen Installable iPhone, iPad & Mac Web App (PWA)
// Mirrors the native SwiftUI audio engine, 4 biomes, and 48 shy creatures 1:1.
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
  { id: 'for_bear', biome: 'woodlandForest', name: 'Sleepy Black Bear', rarity: 'Rare', zone: 'ground', arch: 'roundCritter', scale: 1.24, p: '#2D2B30', s: '#9C7A5B', a: '#17161A', fact: 'Black bears pad quietly along pine-needle trails before curling up in deep winter dens.' },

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
  { id: 'spc_nebula', biome: 'deepSpace', name: 'Glowing Ring Nebula', rarity: 'Rare', zone: 'sky', arch: 'galaxy', scale: 1.26, p: '#5CE1E6', s: '#FF85B3', a: '#FFF7D6', fact: 'Nebulae are giant pastel star-nurseries where brand-new suns and planets gently form.' }
];

const PRESETS = [
  { id: 'bedtime', title: 'Bedtime Wind-Down', icon: '🌙', threshold: 0.24, desc: 'Library hush & sleepy whispers' },
  { id: 'homework', title: 'Homework & Reading', icon: '📖', threshold: 0.40, desc: 'Soft whispers & page turning' },
  { id: 'quietPlay', title: 'Quiet Play', icon: '🧩', threshold: 0.58, desc: 'Calm indoor voices for puzzles or drawing' }
];

const RARITY_WEIGHT = { Common: 62, Uncommon: 28, Rare: 10 };

// ============================================================================
// Persistent State
// ============================================================================
const state = {
  biome: 'savanna',
  collectionBiomeFilter: 'savanna',
  preset: 'homework',
  threshold: 0.40,
  tooLoudBehavior: 'runAway',
  spawnInterval: 60.0,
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
  firstSpawnTarget: 12.0,
  quietProgress: 0.0,
  loudSustained: 0.0,
  runawayWave: 0,

  herds: { savanna: [], coralReef: [], woodlandForest: [], deepSpace: [] },
  spotted: new Set(),

  toastText: '',
  toastUntil: 0,

  calPhase: 'idle',
  calRemaining: 0,
  calSilenceSamples: [],
  calTalkSamples: []
};

function loadPersisted() {
  try {
    const rawSet = localStorage.getItem(STORAGE_SETTINGS_KEY);
    if (rawSet) {
      const parsed = JSON.parse(rawSet);
      if (parsed.biome && BIOMES[parsed.biome]) state.biome = parsed.biome;
      if (parsed.preset) state.preset = parsed.preset;
      if (typeof parsed.threshold === 'number') state.threshold = parsed.threshold;
      if (parsed.tooLoudBehavior) state.tooLoudBehavior = parsed.tooLoudBehavior;
      if (typeof parsed.spawnInterval === 'number') state.spawnInterval = parsed.spawnInterval;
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
// Sustained-Noise DSP State Machine & Pacing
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
  state.firstSpawnTarget = state.useDemoMode ? 6.5 : (10.5 + Math.random() * 4.5);
}

function stepEngine(dt) {
  state.elapsed += dt;

  // 1. Update 10-second calibration wizard if active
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

  // 2. Measure & smooth current loudness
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
    const requiredSec = 6.0 - severity * 5.0; // ~6.0s slightly over -> ~1.0s much louder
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

  // 3. Quiet progress toward next shy animal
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

  // 4. Prune finished runaway animations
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
// Layered 60fps Canvas Vector Scene & 48 Creatures
// ============================================================================
const canvas = document.getElementById('habitatCanvas');
const ctx = canvas.getContext('2d');

function resizeCanvas() {
  const dpr = Math.min(window.devicePixelRatio || 1, 2);
  canvas.width = Math.max(320, Math.floor(window.innerWidth * dpr));
  canvas.height = Math.max(320, Math.floor(window.innerHeight * dpr));
}
window.addEventListener('resize', resizeCanvas);

function drawHabitat(nowSec) {
  const w = canvas.width;
  const h = canvas.height;
  const b = BIOMES[state.biome];
  const isPausedFreeze = state.isTooLoud && state.tooLoudBehavior === 'pauseScene';
  const clock = isPausedFreeze ? state.loudSustained : nowSec;

  // 1. Sky / Water / Cosmos Gradient
  const grad = ctx.createLinearGradient(0, 0, 0, h * 0.78);
  grad.addColorStop(0, b.skyTop);
  grad.addColorStop(1, b.skyBottom);
  ctx.fillStyle = grad;
  ctx.fillRect(0, 0, w, h);

  if (state.biome === 'savanna') {
    ctx.fillStyle = 'rgba(255, 242, 194, 0.72)';
    ctx.beginPath();
    ctx.arc(w * 0.76, h * 0.28, Math.min(w, h) * 0.13, 0, Math.PI * 2);
    ctx.fill();
  } else if (state.biome === 'coralReef') {
    ctx.fillStyle = 'rgba(255,255,255,0.07)';
    for (let i = 0; i < 5; i++) {
      const xb = w * (0.14 + i * 0.19) + Math.sin(clock * 0.45 + i) * 20;
      ctx.beginPath();
      ctx.moveTo(xb, 0);
      ctx.lineTo(xb + w * 0.06, 0);
      ctx.lineTo(xb + w * 0.14, h * 0.82);
      ctx.lineTo(xb - w * 0.03, h * 0.82);
      ctx.closePath();
      ctx.fill();
    }
  } else if (state.biome === 'woodlandForest') {
    ctx.fillStyle = 'rgba(247, 232, 164, 0.08)';
    for (let i = 0; i < 4; i++) {
      const xb = w * (0.16 + i * 0.22);
      ctx.beginPath();
      ctx.moveTo(xb, 0);
      ctx.lineTo(xb + w * 0.07, 0);
      ctx.lineTo(xb + w * 0.17, h * 0.80);
      ctx.lineTo(xb + w * 0.02, h * 0.80);
      ctx.closePath();
      ctx.fill();
    }
  } else if (state.biome === 'deepSpace') {
    for (let i = 0; i < 64; i++) {
      const seed = i * 97 + 13;
      const sx = (Math.sin(seed) * 0.5 + 0.5) * w;
      const sy = (Math.cos(seed * 1.7) * 0.5 + 0.5) * h * 0.86;
      const tw = 0.30 + 0.70 * (0.5 + 0.5 * Math.sin(clock * (1.2 + (i % 5) * 0.35) + seed));
      ctx.fillStyle = `rgba(255,255,255,${tw.toFixed(2)})`;
      ctx.beginPath();
      ctx.arc(sx, sy, (i % 7 === 0) ? 2.6 : 1.5, 0, Math.PI * 2);
      ctx.fill();
    }
  }

  // 2. Rolling Ground / Seabed / Horizon
  ctx.fillStyle = b.ground;
  ctx.beginPath();
  ctx.moveTo(0, h * 0.64);
  ctx.quadraticCurveTo(w * 0.25, h * 0.57, w * 0.52, h * 0.62);
  ctx.quadraticCurveTo(w * 0.78, h * 0.68, w, h * 0.64);
  ctx.lineTo(w, h);
  ctx.lineTo(0, h);
  ctx.closePath();
  ctx.fill();

  if (state.biome === 'savanna') {
    ctx.fillStyle = 'rgba(103, 168, 189, 0.72)';
    ctx.beginPath();
    ctx.ellipse(w * 0.72, h * 0.78, w * 0.17, h * 0.055, 0, 0, Math.PI * 2);
    ctx.fill();

    const tx = w * 0.18, ty = h * 0.44;
    ctx.strokeStyle = '#4A321F';
    ctx.lineWidth = Math.max(5, w * 0.008);
    ctx.lineCap = 'round';
    ctx.beginPath();
    ctx.moveTo(tx, h * 0.63);
    ctx.lineTo(tx + 8, ty);
    ctx.stroke();

    ctx.fillStyle = 'rgba(94, 69, 38, 0.90)';
    ctx.beginPath();
    ctx.ellipse(tx + 6, ty - 8, w * 0.095, h * 0.032, 0, 0, Math.PI * 2);
    ctx.fill();
  } else if (state.biome === 'coralReef') {
    ctx.fillStyle = 'rgba(217, 107, 120, 0.65)';
    ctx.beginPath();
    ctx.ellipse(w * 0.16, h * 0.65, w * 0.11, h * 0.09, 0, 0, Math.PI * 2);
    ctx.fill();
    ctx.fillStyle = 'rgba(138, 95, 184, 0.60)';
    ctx.beginPath();
    ctx.ellipse(w * 0.84, h * 0.66, w * 0.10, h * 0.08, 0, 0, Math.PI * 2);
    ctx.fill();

    ctx.strokeStyle = 'rgba(255,255,255,0.38)';
    ctx.lineWidth = 1.5;
    for (let i = 0; i < 14; i++) {
      const bx = w * (0.08 + i * 0.068) + Math.sin(clock + i) * 7;
      const prog = (clock * 0.075 + i * 0.19) % 1.0;
      const by = h * (0.86 - prog * 0.75);
      ctx.beginPath();
      ctx.arc(bx, by, 3.8, 0, Math.PI * 2);
      ctx.stroke();
    }
  } else if (state.biome === 'woodlandForest') {
    [0.09, 0.25, 0.78, 0.91].forEach(tf => {
      const x = w * tf;
      ctx.fillStyle = 'rgba(38, 59, 45, 0.68)';
      ctx.fillRect(x - w * 0.014, h * 0.18, w * 0.028, h * 0.47);
      ctx.fillStyle = 'rgba(30, 56, 41, 0.82)';
      ctx.beginPath();
      ctx.ellipse(x, h * 0.18, w * 0.075, h * 0.11, 0, 0, Math.PI * 2);
      ctx.fill();
    });
    for (let f = 0; f < 12; f++) {
      const fx = w * (0.10 + f * 0.075) + Math.sin(clock * 0.9 + f) * 14;
      const fy = h * (0.40 + (f % 3) * 0.11) + Math.cos(clock * 1.1 + f) * 9;
      const glow = 0.3 + 0.7 * (0.5 + 0.5 * Math.sin(clock * 2.4 + f));
      ctx.fillStyle = `rgba(245, 233, 126, ${(glow * 0.85).toFixed(2)})`;
      ctx.beginPath();
      ctx.arc(fx, fy, 3.8, 0, Math.PI * 2);
      ctx.fill();
    }
  } else if (state.biome === 'deepSpace') {
    ctx.fillStyle = 'rgba(106, 63, 160, 0.22)';
    ctx.beginPath();
    ctx.ellipse(w * 0.30, h * 0.24, w * 0.18, h * 0.11, -0.2, 0, Math.PI * 2);
    ctx.fill();
    ctx.fillStyle = 'rgba(47, 111, 163, 0.20)';
    ctx.beginPath();
    ctx.ellipse(w * 0.68, h * 0.30, w * 0.16, h * 0.10, 0.2, 0, Math.PI * 2);
    ctx.fill();
  }

  // 3. Depth-Sorted Shy Creatures
  const herd = [...state.herds[state.biome]].sort((a, b) => a.y - b.y);
  for (const c of herd) {
    drawCreature(c, w, h, isPausedFreeze);
  }

  // 4. Foreground Grass / Kelp / Fern Blades
  if (state.biome !== 'deepSpace') {
    ctx.strokeStyle = state.biome === 'savanna'
      ? 'rgba(168, 120, 40, 0.55)'
      : state.biome === 'coralReef'
        ? 'rgba(47, 143, 109, 0.55)'
        : 'rgba(30, 54, 36, 0.62)';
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
  const entrance = Math.min(1.0, Math.max(0.0, (state.elapsed - c.spawnedAt) / 1.3));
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
      py += Math.sin(phase * 1.1) * (u * 0.12);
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

  if ((state.biome === 'savanna' || state.biome === 'woodlandForest') && sp.zone !== 'sky') {
    ctx.fillStyle = 'rgba(0,0,0,0.18)';
    ctx.beginPath();
    ctx.ellipse(0, u * 0.42, u * 0.46, u * 0.09, 0, 0, Math.PI * 2);
    ctx.fill();
  }

  drawArchetype(sp, u, phase);
  ctx.restore();
}

function oval(x, y, rx, ry, color) {
  ctx.fillStyle = color;
  ctx.beginPath();
  ctx.ellipse(x, y, Math.max(1, rx), Math.max(1, ry), 0, 0, Math.PI * 2);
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

function drawArchetype(sp, u, phase) {
  const { p, s, a, arch } = sp;
  switch (arch) {
    case 'giraffe':
      legs(-0.22*u, 0.14*u, 0.08*u, 0.09*u, 0.34*u, p);
      oval(0, 0.05*u, 0.31*u, 0.17*u, p);
      ctx.fillStyle = p;
      ctx.beginPath();
      ctx.moveTo(0.12*u, -0.02*u);
      ctx.lineTo(0.31*u, -0.66*u);
      ctx.lineTo(0.43*u, -0.62*u);
      ctx.lineTo(0.26*u, 0.06*u);
      ctx.closePath();
      ctx.fill();
      oval(-0.10*u, 0.02*u, 0.06*u, 0.05*u, s);
      oval(0.08*u, 0.01*u, 0.05*u, 0.05*u, s);
      oval(0.26*u, -0.32*u, 0.045*u, 0.05*u, s);
      oval(0.41*u, -0.68*u, 0.13*u, 0.08*u, p);
      oval(0.36*u, -0.82*u, 0.03*u, 0.03*u, s);
      eye(0.45*u, -0.69*u, 0.026*u);
      break;

    case 'elephant':
      legs(-0.30*u, 0.12*u, 0.10*u, 0.15*u, 0.32*u, p);
      oval(-0.04*u, 0, 0.40*u, 0.27*u, p);
      oval(0.34*u, -0.13*u, 0.19*u, 0.19*u, p);
      ctx.strokeStyle = p;
      ctx.lineWidth = 0.11 * u;
      ctx.lineCap = 'round';
      ctx.beginPath();
      ctx.moveTo(0.46*u, -0.10*u);
      ctx.quadraticCurveTo(0.62*u, 0.05*u, 0.56*u, 0.24*u);
      ctx.stroke();
      oval(0.20*u, -0.14*u, 0.12*u, 0.16*u, s);
      ctx.strokeStyle = a;
      ctx.lineWidth = 0.045 * u;
      ctx.beginPath();
      ctx.moveTo(0.42*u, -0.02*u);
      ctx.quadraticCurveTo(0.50*u, 0.05*u, 0.57*u, -0.04*u);
      ctx.stroke();
      eye(0.42*u, -0.17*u, 0.028*u);
      break;

    case 'lion':
      legs(-0.28*u, 0.12*u, 0.10*u, 0.11*u, 0.28*u, p);
      oval(-0.05*u, 0.02*u, 0.35*u, 0.19*u, p);
      oval(0.30*u, -0.13*u, 0.23*u, 0.23*u, s);
      oval(0.34*u, -0.13*u, 0.16*u, 0.15*u, p);
      eye(0.40*u, -0.16*u, 0.026*u);
      break;

    case 'zebra':
      legs(-0.25*u, 0.14*u, 0.10*u, 0.09*u, 0.30*u, p);
      oval(-0.02*u, 0.02*u, 0.34*u, 0.18*u, p);
      oval(0.27*u, -0.20*u, 0.11*u, 0.17*u, p);
      oval(0.37*u, -0.34*u, 0.13*u, 0.09*u, p);
      ctx.fillStyle = s;
      [-0.20, -0.08, 0.04, 0.16].forEach(ox => ctx.fillRect(ox*u, -0.13*u, 0.045*u, 0.27*u));
      eye(0.41*u, -0.35*u, 0.025*u);
      break;

    case 'meerkat':
      oval(0, 0.05*u, 0.14*u, 0.31*u, p);
      oval(0.02*u, 0.06*u, 0.09*u, 0.22*u, s);
      oval(0.02*u, -0.31*u, 0.14*u, 0.12*u, p);
      eye(0.08*u, -0.32*u, 0.025*u);
      break;

    case 'tallBird':
      legs(-0.06*u, 0.04*u, 0.08*u, 0.036*u, 0.36*u, s);
      oval(0, 0, 0.25*u, 0.16*u, p);
      ctx.strokeStyle = p;
      ctx.lineWidth = 0.07*u;
      ctx.beginPath();
      ctx.moveTo(0.16*u, -0.05*u);
      ctx.quadraticCurveTo(0.32*u, -0.24*u, 0.25*u, -0.46*u);
      ctx.stroke();
      oval(0.27*u, -0.48*u, 0.09*u, 0.08*u, p);
      oval(0.36*u, -0.47*u, 0.06*u, 0.035*u, a);
      eye(0.29*u, -0.49*u, 0.022*u);
      break;

    case 'roundBird':
      oval(0, 0, 0.20*u, 0.24*u, p);
      oval(0.03*u, 0.04*u, 0.13*u, 0.16*u, s);
      oval(0.02*u, -0.22*u, 0.15*u, 0.13*u, p);
      eye(0.08*u, -0.23*u, 0.025*u);
      break;

    case 'fish':
    case 'stripedFish':
    case 'whaleShark': {
      const swing = Math.sin(phase * 2.3) * 0.05 * u;
      ctx.fillStyle = arch === 'fish' ? a : p;
      ctx.beginPath();
      ctx.moveTo(-0.30*u, 0);
      ctx.lineTo(-0.54*u, -0.20*u + swing);
      ctx.lineTo(-0.54*u, 0.20*u + swing);
      ctx.closePath();
      ctx.fill();
      oval(0.02*u, 0, 0.38*u, 0.20*u, p);
      if (arch === 'stripedFish') {
        ctx.fillStyle = s;
        ctx.fillRect(-0.06*u, -0.17*u, 0.09*u, 0.34*u);
        ctx.fillRect(0.14*u, -0.15*u, 0.07*u, 0.30*u);
      } else if (arch === 'whaleShark') {
        [-0.16, -0.02, 0.12].forEach(dx => oval(dx*u, -0.05*u, 0.025*u, 0.025*u, s));
      }
      eye(0.25*u, -0.04*u, 0.03*u);
      break;
    }

    case 'turtle':
      oval(0.14*u, 0.18*u, 0.11*u, 0.14*u, a);
      oval(-0.22*u, 0.16*u, 0.09*u, 0.10*u, a);
      oval(0.39*u, -0.02*u, 0.12*u, 0.09*u, a);
      oval(0, -0.02*u, 0.35*u, 0.21*u, p);
      oval(0, -0.03*u, 0.23*u, 0.12*u, s);
      eye(0.44*u, -0.03*u, 0.025*u);
      break;

    case 'manta': {
      const flap = Math.sin(phase * 1.6) * 0.08 * u;
      ctx.fillStyle = p;
      ctx.beginPath();
      ctx.moveTo(0.42*u, 0);
      ctx.quadraticCurveTo(0.18*u, -0.28*u, -0.05*u, -0.42*u + flap);
      ctx.quadraticCurveTo(-0.22*u, -0.10*u, -0.36*u, 0);
      ctx.quadraticCurveTo(-0.22*u, 0.10*u, -0.05*u, 0.42*u - flap);
      ctx.closePath();
      ctx.fill();
      oval(0.05*u, 0, 0.18*u, 0.09*u, s);
      eye(0.28*u, -0.05*u, 0.024*u, '#FFFFFF');
      break;
    }

    case 'seahorse':
      oval(0, 0, 0.12*u, 0.19*u, p);
      oval(0.04*u, -0.28*u, 0.12*u, 0.11*u, p);
      ctx.fillStyle = p;
      ctx.fillRect(0.10*u, -0.31*u, 0.14*u, 0.06*u);
      ctx.strokeStyle = p;
      ctx.lineWidth = 0.07*u;
      ctx.beginPath();
      ctx.moveTo(0, 0.16*u);
      ctx.quadraticCurveTo(-0.10*u, 0.36*u, 0.12*u, 0.34*u);
      ctx.stroke();
      eye(0.07*u, -0.29*u, 0.024*u);
      break;

    case 'octopus':
      oval(0, -0.14*u, 0.22*u, 0.20*u, p);
      ctx.strokeStyle = s;
      ctx.lineWidth = 0.07*u;
      ctx.lineCap = 'round';
      for (let i = -2; i <= 2; i++) {
        const xo = i * 0.10 * u;
        ctx.beginPath();
        ctx.moveTo(xo, 0);
        ctx.quadraticCurveTo(xo + Math.sin(phase + i)*0.06*u, 0.18*u, xo*1.4, 0.28*u);
        ctx.stroke();
      }
      eye(0.09*u, -0.14*u, 0.028*u);
      break;

    case 'starfish':
      ctx.fillStyle = p;
      ctx.beginPath();
      for (let i = 0; i < 10; i++) {
        const ang = (i * Math.PI / 5) - Math.PI / 2;
        const rad = (i % 2 === 0) ? 0.34*u : 0.15*u;
        const x = Math.cos(ang) * rad, y = Math.sin(ang) * rad;
        if (i === 0) ctx.moveTo(x, y); else ctx.lineTo(x, y);
      }
      ctx.closePath();
      ctx.fill();
      oval(0, 0, 0.06*u, 0.06*u, s);
      break;

    case 'crab':
      oval(0, 0.02*u, 0.26*u, 0.16*u, p);
      oval(0.26*u, -0.18*u, 0.08*u, 0.08*u, s);
      oval(-0.26*u, -0.18*u, 0.08*u, 0.08*u, s);
      eye(0.09*u, -0.10*u, 0.024*u);
      eye(-0.09*u, -0.10*u, 0.024*u);
      break;

    case 'foxLike':
      oval(-0.40*u, -0.04*u, 0.17*u, 0.10*u, p);
      oval(-0.52*u, -0.04*u, 0.06*u, 0.07*u, s);
      legs(-0.20*u, 0.10*u, 0.10*u, 0.08*u, 0.24*u, a);
      oval(-0.02*u, 0.02*u, 0.28*u, 0.16*u, p);
      oval(0.27*u, -0.15*u, 0.14*u, 0.12*u, p);
      oval(0.33*u, -0.11*u, 0.09*u, 0.06*u, s);
      eye(0.32*u, -0.17*u, 0.025*u);
      break;

    case 'deer':
    case 'moose':
      legs(-0.25*u, 0.14*u, 0.08*u, 0.08*u, 0.32*u, p);
      oval(-0.02*u, 0.01*u, 0.34*u, 0.17*u, p);
      oval(0.30*u, -0.22*u, 0.14*u, 0.12*u, p);
      if (arch === 'moose') oval(0.22*u, -0.42*u, 0.14*u, 0.10*u, s);
      else [-0.14, 0.0, 0.10].forEach(dx => oval(dx*u, -0.02*u, 0.028*u, 0.028*u, s));
      eye(0.35*u, -0.24*u, 0.025*u);
      break;

    case 'rabbit':
      oval(0.20*u, -0.38*u, 0.04*u, 0.14*u, p);
      oval(0.27*u, -0.36*u, 0.04*u, 0.13*u, a);
      oval(-0.34*u, 0.04*u, 0.07*u, 0.07*u, s);
      oval(-0.02*u, 0.04*u, 0.30*u, 0.20*u, p);
      oval(0.25*u, -0.12*u, 0.14*u, 0.13*u, p);
      eye(0.30*u, -0.14*u, 0.026*u);
      break;

    case 'moth': {
      const fl = Math.sin(phase * 3.0) * 0.05 * u;
      oval(-0.10*u, fl, 0.17*u, 0.22*u, p);
      oval(0.12*u, -fl, 0.17*u, 0.22*u, s);
      oval(0.01*u, 0, 0.05*u, 0.17*u, a);
      break;
    }

    case 'ringedPlanet':
      oval(0, 0, 0.26*u, 0.26*u, p);
      ctx.strokeStyle = a;
      ctx.lineWidth = 0.06*u;
      ctx.beginPath();
      ctx.ellipse(0, 0, 0.52*u, 0.10*u, -0.18, 0, Math.PI * 2);
      ctx.stroke();
      break;

    case 'galaxy':
      oval(0, 0, 0.44*u, 0.26*u, p + '66');
      oval(0, 0, 0.30*u, 0.17*u, s + '99');
      oval(0, 0, 0.13*u, 0.10*u, a);
      break;

    case 'comet':
      ctx.fillStyle = s + '88';
      ctx.beginPath();
      ctx.moveTo(0.18*u, -0.06*u);
      ctx.lineTo(-0.56*u, 0.16*u);
      ctx.lineTo(0.18*u, 0.08*u);
      ctx.closePath();
      ctx.fill();
      oval(0.20*u, 0, 0.14*u, 0.14*u, p);
      oval(0.20*u, 0, 0.08*u, 0.08*u, a);
      break;

    case 'astronaut':
      ctx.fillStyle = a;
      ctx.fillRect(-0.22*u, -0.12*u, 0.14*u, 0.28*u);
      oval(0, 0.05*u, 0.17*u, 0.21*u, p);
      oval(0.01*u, -0.24*u, 0.16*u, 0.15*u, p);
      oval(0.06*u, -0.24*u, 0.10*u, 0.09*u, s);
      break;

    case 'station':
      ctx.fillStyle = s;
      ctx.fillRect(-0.48*u, -0.12*u, 0.28*u, 0.24*u);
      ctx.fillRect(0.20*u, -0.12*u, 0.28*u, 0.24*u);
      oval(0, 0, 0.18*u, 0.18*u, p);
      oval(0, 0, 0.07*u, 0.07*u, a);
      break;

    case 'cluster':
      [[-0.16, -0.08, 0.07], [0.12, -0.12, 0.09], [0.04, 0.12, 0.08], [-0.08, 0.13, 0.06]].forEach(([dx, dy, r]) => {
        oval(dx*u, dy*u, r*u, r*u, p);
      });
      break;

    case 'orb':
      oval(0, 0, 0.24*u, 0.24*u, p);
      oval(-0.05*u, -0.06*u, 0.06*u, 0.06*u, s);
      oval(0.08*u, 0.06*u, 0.045*u, 0.045*u, s);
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
    ctx.fillStyle = `rgba(212, 155, 84, ${(0.52 * intensity).toFixed(2)})`;
    ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(232, 190, 130, ${(0.42 * intensity).toFixed(2)})`, clock, 44);
  } else if (style === 'murkySilt') {
    ctx.fillStyle = `rgba(22, 78, 84, ${(0.58 * intensity).toFixed(2)})`;
    ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(78, 140, 138, ${(0.38 * intensity).toFixed(2)})`, clock, 30);
  } else if (style === 'woodlandFog') {
    ctx.fillStyle = `rgba(206, 217, 210, ${(0.54 * intensity).toFixed(2)})`;
    ctx.fillRect(0, 0, w, h);
    drawClouds(w, h, `rgba(255, 255, 255, ${(0.46 * intensity).toFixed(2)})`, clock, 22);
  } else if (style === 'cosmicStatic') {
    ctx.fillStyle = `rgba(36, 27, 69, ${(0.54 * intensity).toFixed(2)})`;
    ctx.fillRect(0, 0, w, h);
    ctx.fillStyle = `rgba(140, 224, 255, ${(0.18 * intensity).toFixed(2)})`;
    for (let b = 0; b < 14; b++) {
      const y = ((b / 14 + clock * 0.09) % 1.0) * h;
      ctx.fillRect(0, y, w, 4);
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
  document.getElementById('spottedCountLabel').textContent = `${state.spotted.size}/48`;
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
  // Bottom session HUD
  const resting = state.herds[state.biome].filter(c => !c.isFleeing).length;
  document.getElementById('visitorCountText').textContent = `${resting} ${resting === 1 ? 'friend' : 'friends'} visiting`;

  const target = state.hasSpawnedFirst ? state.spawnInterval : state.firstSpawnTarget;
  const prog = Math.min(1, Math.max(0, state.quietProgress / Math.max(1, target)));
  document.getElementById('spawnRingArc').setAttribute('stroke-dashoffset', (56.55 * (1 - prog)).toFixed(2));

  // Toast overlay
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

  // Parent settings live meter (only computed cleanly for Settings modal)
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
  state.isListening = true;
  state.chromeHidden = false;
  document.getElementById('topBar').classList.remove('chrome-hidden');
  document.getElementById('bottomBar').classList.remove('chrome-hidden');
  document.getElementById('welcomeCardWrap').classList.add('hidden');
  document.getElementById('bottomBar').classList.remove('hidden');
  resetSpawnTimerForBiome();
  syncDemoControls();
  requestWakeLock();
}

function endSession() {
  state.isListening = false;
  state.chromeHidden = false;
  stopRealMicrophone();
  releaseWakeLock();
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
  state.spawnInterval = 9.0; // Convenient lively preview pace in Demo Mode
  document.getElementById('paceSelect').value = '9';
  beginSession(true);
};
document.getElementById('btnEndSession').onclick = e => {
  e.stopPropagation();
  endSession();
};

// Tap empty canvas while running to toggle immersive full-screen frame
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

// Modals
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
  state.herds[state.biome] = [];
  resetSpawnTimerForBiome();
  renderBiomeTabs();
  closeModal('settingsModal');
};

// Calibration Modal Events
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

// Register Offline PWA Service Worker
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
