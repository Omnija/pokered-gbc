# Poké AURA

<p align="center">
  <img src="docs/boxart/aurared.jpg" alt="Pokémon AURA Red Version" width="350">
  <img src="docs/boxart/aurablue.jpg" alt="Pokémon AURA Blue Version" width="350">
</p>

---

A custom *Pokémon Red* ROM hack built on the [`pokered-gbc`](https://github.com/dannye/pokered-gbc) fork by **dannye** (based on [`pret/pokered`](https://github.com/pret/pokered)). **Pokémon AURA** expands the classic Kanto experience with an enlarged roster—including beta Pokémon and custom recreations—modernized battle mechanics, updated animation and visual grapihics. Designed to be both beginner friendly for newcomers and rewarding for veterans, it introduces a suite of quality-of-life features while staying true to the authentic Game Boy experience.

---

## ✨ Key Features

### 🧬 Expanded Pokémon Roster
* **Cross-Generational Evolutions:** Includes later-generation evolutions for classic Kanto lines (e.g., Crobat, Steelix, Scizor, Kingdra, Umbreon, Espeon, and more).
* **Restored Beta Pokémon:** Features iconic cut designs from Generation 1 development, including beta Charizard and beta Blastoise.
* **Evolution System:** Supports a variety of evolution methods including **day/night** evolutions, **location/map-based** evolutions in specific areas, **move-based** evolutions upon leveling up knowing a signature move, and an in-game **tradeback** mechanic so traditional trade evolutions can be completed solo without a link cable.

### 🌗 Dynamic Day/Night & Nighttime Danger System
* **30-Minute Time Cycle:** Features a continuous 30-minute day and night cycle that dynamically shifts overworld lighting without requiring a hardware Real-Time Clock (RTC).
* **Start Menu Time Indicator:** Displays the current time of day directly in the Start Menu for quick tracking while exploring Kanto.
* **Dangerous Nighttime Encounters:** Traveling after dark significantly increases the danger, wild Pokémon encounters at night have a chance to feature much higher-level, more aggressive Pokémon, rewarding cautious nocturnal exploration.
* **Time-Based Wild Shifts:** Nocturnal species appear after dark, with higher encounter rates and distinct encounter pools compared to the daytime.

### ⚡ Modern Gen II–IV Mechanics
* **Modern Battle System** — Includes the Physical/Special split, Gen II+ move priority brackets, and the **Fairy, Steel, and Dark** types.
* **Modernized EV System (252 / 504 Cap)** — Replaces Gen 1's Stat Experience with a modern 252-per-stat (504 total) EV system, updating stats upon level-up.
* **Expanded Customization & Breeding** — Play as a male or female trainer, hunt Shiny Pokémon with custom GBC palettes, breed Pokémon at the Daycare, customize movesets via infinite-use TMs, a Move Deleter/Relearner, and city-wide Move Tutors.
* **Richer World & Replayability** — Features Running Shoes (plus faster Bike/Surf by holding `B`), trainer rematches, and post-Champion Gym Leader rematches.
* **Gen II–IV** — Adds Pokémon genders, individual trainer names/DVs/movesets, learning moves upon evolution, GSC-style menu, item descriptions, and Gen IV overworld poison survival (stops at 1 HP).

### ✨ Quality of Life Highlights
* **Key Items & HMs Separated from Bag Space** — Key Items and HMs no longer take up regular inventory slots, and HMs can be used directly from the bag or teach them to use it in the overworld instead.
* **Quick Shortcuts & Fishing QoL** — Hold `SELECT + A` for the Bicycle, `SELECT + B` to fish, and immediately re-cast if nothing bites.
* **Auto-Repel & Bulk Shopping** — Automatic Repel reuse pop-ups when a Repel wears off, plus `+10` / `-10` quantity increments when buying or tossing items.
* **Expanded Pokédex Pages** — View base stats, full level-up learnsets, and evolution requirements directly inside the Pokédex.
* **Built-In DV & EV Viewer** — Hold `START` or `SELECT` on the Stats screen to view labeled DV and EV spreads.
* **Smart PC & Box Alerts** — Displays current box counts, warns you when a box is half-full or full and adds a Bill's PC directly inside the Daycare.
* **Battle & UI Upgrades** — Move Power, Accuracy, and type-effectiveness indicators in battle, toggleable `EXP.ALL`, bag auto-sorting (`START`), and current map locations shown on the Start Menu and Save screen.
* **Bug Fixes:** Resolves classic Gen 1 quirks, including dual-type effectiveness text/damage bugs and focus energy glitches.

### 🌟 And More!

*... plenty of other secrets, tweaks, and surprises left for you to discover in-game! **Pokémon AURA** is actively in development, and we will continue refining the experience and add new content in future updates.*

---

## 📸 Screenshots

| Title Screen | Start Menu & Location | Day / Night Overworld |
| :---: | :---: | :---: |
| <img src="docs/screenshots/title.png" width="240" alt="Title Screen"> | <img src="docs/screenshots/menu_start.png" width="240" alt="Start Menu"> | <img src="docs/screenshots/system_night.png" width="240" alt="Night Time System"> |
| **Battle Menu (Power & Acc)** | **Battle Animations I** | **Battle Animations II** |
| <img src="docs/screenshots/battle_menu.png" width="240" alt="Battle Menu"> | <img src="docs/screenshots/battle_animations1.png" width="240" alt="Battle Animations 1"> | <img src="docs/screenshots/battle_animations2.png" width="240" alt="Battle Animations 2"> |
| **Usable Key Items (Bag)** | **Progression Key Items** | **Overworld / Bag HMs** |
| <img src="docs/screenshots/key_bag.png" width="240" alt="Key Items Bag"> | <img src="docs/screenshots/key_progression.png" width="240" alt="Key Items Progression"> | <img src="docs/screenshots/system_hm.png" width="240" alt="HM System"> |
| **Extra Stats / Pokédex I** | **Extra Evo / Pokédex II** | **Extra Moves / Pokédex III** |
| <img src="docs/screenshots/system_extra1.png" width="240" alt="Extra System 1"> | <img src="docs/screenshots/system_extra2.png" width="240" alt="Extra System 2"> | <img src="docs/screenshots/system_extra3.png" width="240" alt="Extra System 3"> |
| | **Options Menu** | |
| | <img src="docs/screenshots/system_options.png" width="240" alt="Options Menu"> | |

---

## 📚 Documentation

| Document | Description |
| :--- | :--- |
| **[FEATURES.md](docs/FEATURES.md)** | Full breakdown of roster expansions, mechanics, and QoL upgrades. |
| **[TO-DO.md](docs/TO-DO.md)** | Active development roadmap, planned tweaks, and upcoming features. |
| **[CREDITS.md](docs/CREDITS.md)** | Acknowledgments for disassemblies, tools, palettes, and contributors. |

---

## 🛠️ Building from Source

To compile the ROM yourself, follow the standard `pokered` build instructions using [**rgbds**](https://rgbds.gbdev.io/):

1. **Install RGBDS:** Ensure you have the required version of `rgbds` installed and added to your system `PATH`.
2. **Clone the repository:**
   ```bash
   git clone [https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git](https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git)
   cd YOUR_REPO_NAME
   