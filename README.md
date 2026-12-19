# HushHabitat — Quiet-Time Animal Companion for iPhone, iPad & Mac

**HushHabitat** is a native SwiftUI universal app (iOS 17+, iPadOS 17+, and macOS 14+) inspired by [Shy Safari](https://www.shysafari.com/), thoughtfully tailored for **parents and kids at home** during quiet play, homework, reading, and bedtime wind-down.

Instead of showing a bouncing noise meter that turns being loud into a game, HushHabitat displays a peaceful, living scene where shy creatures gradually emerge and stay while the room stays calm.

---

## Highlights

- **11 Layered Procedural Biomes & 132 Collectible Visitors**
  - **Golden Savanna**: Meerkats, Zebras, Giraffes, Flamingos, Sleepy Lions & Elephants (*swirling dusty Harmattan haze when too loud*).
  - **Coral Reef**: Clownfish, Seahorses, Green Sea Turtles, Daydream Octopuses, Giant Manta Rays & Whale Sharks (*murky silt swirl when too loud*).
  - **Woodland Forest**: Hedgehogs, Red Foxes, Spotted Fawns, Barn Owls, Moose & Black Bears (*rolling silver woodland fog when too loud*).
  - **Deep Space**: Wishing Stars, Voyager Probes, Ringed Giants, Ice Comets, Spacewalkers, Spiral Galaxies & Ring Nebulae (*cosmic static interference when too loud*).
  - **Prehistoric Valley**: Triceratops, Stegosaurus, Ankylosaurus, Brachiosaurus, Crested Pteranodons, Sleepy Tyrannosaurus & Quetzalcoatlus (*steamy river mist & volcanic haze when too loud*).
  - **Mythical Realm**: Starlight Unicorns, Winged Pegasus, Fledgling Griffins, Cloud Kitsune, Radiant Phoenixes & Slumbering Star Dragons (*enchanted lavender shimmer fog when too loud*).
  - **Christmas Village**: Jolly Snowmen, Gingerbread Friends, Scarf Penguins, Toyshop Elves, Cozy Polar Bears, Red-Nosed Reindeer & Santa's Starlight Sleigh under the Aurora Borealis (*blowing winter snow squall when too loud*).
  - **Halloween Hollow**: Smiling Jack-o'-Lanterns, Shy Sheet Ghosts, Witch's Midnight Cats, Candy Corn Sprites, Bowtie Skeletons & Moonlight Broom Gliders (*eerie green-violet cauldron mist when too loud*).
  - **Thanksgiving Harvest**: Acorn Squirrels, Orchard Apple Hedgehogs, Plumed Tom Turkeys, Warm Pumpkin Pie, Golden Cornucopias & Grand Parade Gobblers (*blustery autumn leaf gust when too loud*).
  - **Pokémon Meadow**: Pikachu, Eevee, Bulbasaur, Charmander, Squirtle, Jigglypuff, Snorlax, Gengar, Lapras, Charizard & Mythical Mew (*rustling tall-grass static when too loud*).
  - **Dog Man Patrol**: Dog Man, Li'l Petey, 80-HD, Chief, Zuzu, Petey the Cat, The Bark Knight, Cat Kid, Flippy & the Supa Doghouse Copter (*swirling comic-book dust cloud when too loud*).
- **Clean Game Reset**: Ending or starting a quiet game automatically clears active visitors from the previous run, with a one-tap **Reset** button right on the live HUD and an optional **Reset Spotted Friends Collection** control.
- **Core Shy Safari Sustained-Noise Mechanics**
  - **Anti-Spike Filtering**: Brief sounds like a dropped book, cough, or door knock never scare animals away.
  - **Sustained Threshold Curves**: Slightly over the goal requires **~6 seconds** to cloud over; much louder noise clouds over in **~1 second**; calming back down clears the weather within **~3 seconds**.
  - **Two Too-Loud Modes**: **Shy Animals Run Away** (1 animal leaves, then 1–2 more every 5 seconds) or **Gentle Pause** (animals freeze in place and wait with zero penalty—great for younger kids and bedtime).
  - **10-Second Guided Room Calibration**: 5 seconds of quiet room + 5 seconds of normal indoor talking tunes the dBFS floor and ceiling to your home and microphone.
- **Privacy-First On-Device Audio**: Uses `AVAudioEngine` moment-by-moment scalar RMS measurement. Audio is never recorded, saved, or transmitted anywhere.
- **Simulator / Demo Room Slider**: Built-in simulated loudness slider and "Door Knock Spike" test button when running in Xcode Simulator or without a microphone.

---

## Building & Running in Xcode

1. Open `HushHabitat.xcodeproj` in **Xcode 15.4 or newer** (including Xcode 16+).
2. Select your run destination in the Xcode toolbar:
   - **My Mac** (native macOS app with sandboxed audio-input entitlement)
   - **iPhone / iPad** (physical device or iOS Simulator)
3. Under **Signing & Capabilities**, choose your Personal Team / Apple Developer Team if deploying to a physical iPhone or iPad.
4. Press **⌘R** to build and run, or **⌘U** to run the `HushHabitatTests` unit test suite.

---

## Live Web App & PWA (iPhone, iPad & Mac)

**Live on GitHub Pages:** https://warmsnowflake.github.io/hush-habitat/

- **iPhone / iPad (Safari):** Open the link above → tap **Share** → **Add to Home Screen** for a full-screen standalone app with real on-device microphone metering and Screen Wake Lock.
- **Mac (Safari):** Open the link above → **File → Add to Dock…** to run HushHabitat as a standalone Mac app directly from your Dock.
- Source files live in `docs/` (`index.html`, `styles.css`, `app.js`, `manifest.webmanifest`, `sw.js`).


