# List of Features

## Graphics and version features

[Version Differences]

	- Start/Swim as Red/Blue or Green
	- Starting locations
	- Rival Text
	- Added trade only pokemon to the wild
		- Red  - Lickitung &  Mr.Mime [Route 12/21 & 13]
		- Blue - Farfetch'd & Jynx [Route 12/21 & 13]
		
[Graphic updates and changes]

	- Version title
	- Sprites + Overworld Sprite
	- Pokedex Menu
	- Status Screen
	- Trainer Card
	- Bill's PC
	- Restored Japanese Town Map
	- Restored Celadon Hotel invisible PC
	- Redesigned Red/Green faceless design
	- Running Animation Sprites
	- New Gym Leader Sprites

## Quality of Life Features

[New Qol Features]

	- Fishing QoL
		- Fish again if you didn't get a bite
		- Shortcut with HOLD (SELECT + B)
	- Bicycle Shortcut HOLD (SELECT + A)
	- Extra Stats Menu
		- Hold (Start + Stats)  = Pokemon DVs
		- Hold (Select + Stats) = Pokemon EVs
		- Each page is labeled (EV or DV)
	- Item Bag auto sort (Start)
	- Automatic Repel [Pop up]
	- Location indicator on Save and Continue info boxes
	- Bill's PC displays current PKMN box count (main menu)
	- PC box selection menu redesign
		- display current PKMN box count
		- ! mark when box is full
	- PKMN captures will notified you at half and full box
	- Allow renaming traded pokemon [Disabled 1OTID Check]
	- HMs have been modified
		- Use Cut, Surf, Strength and Flash from the Overworld (tought to pokemon)
		- HMs in the bag can now be directly used (without teaching to pokemon)
	- EXP.ALL is now toggleable
	- Quantity item increments +10 or -10
	- Super/Not effective in battle move indicators
	- Power and Accuracy added to move details
	- Pokedex Extra Display page
		- Base stats
		- Level up moves
		- Evolutions list
	- Added Bill's PC to daycare
	- Key items are not items
		- Key Items and HM's do not use item space
		- Key Items have 2 seperate sections
			- Usable key items are located in the BAG
			- Progression key items are located in the player info
				- Shows how many have been acquired
				- Press A to show which ones have been obtained
		- Temp key items are still items
			- Oak's Parcel, Bike Voucher, Fossils
	- Map location displayed in start menu

[Debug Mode Features]

	- Push B in wild battle to move cursor to Run [Debug Mode]
	- Shiny pokedex status screen [Debug Mode]
		- Hold (Select + data)
	- Pokedex remembers your last position

## Upgrades to new & existing features

[Upgraded Features]

	- Pokemon trade back NPC in Celedon Mart 1 (Allows ONLY ev_trade pkmn)
	- RNG state on boot is initialized to a random number
	- Expand Dex Entries (for more details + pages)
	- Improved Fishing Rod Encounters
	- Fishing rods are now upgradable
		- You will not have 3 rods anymore
		- You will need the previous one to upgrade
	- Overworld Face the Trainers when seen
	- Skipping move-learned on multi level-up
	- Learn multiple moves at the same level
	- Improve the Catching System
	- Independent Party Menu Icons
	- SLP cannot last longer then 6 turns
	- FRZ pokemon have a 20% chance of thawing
	- When awakened or thawed can attack same turn
	- Crystal Audio Engine & songs
	- Instant Text option
	- Display Quantity of items owned in shops

## Features from different generations

[Generation II - IV]

	- Female playable character [FR/LF & Green JP]
	- Running Shoes and faster Bike/Surf by Holding (B)
	- Pokemon Genders
	- Shiny Pokemon + Shiny Palettes
	- Trainers have individual name [OT Labels]
	- Trainer individual [DV's/ Names/ Levels/ Movesets]
	- Trainer rematches + Step Counter
	- Post-Champion Gym Leader rematches
	- Daycare Breeding System + Step Counter 
	- Physical/Special split moves
	- New Types - Fairy/Steel/Dark
	- Experience System & Exp. All Enhancements
	- Start menu descriptions (gsc)
	- Infinite TM uses
	- Info option in bag Menu
	- Item Descriptions
	- Move priority system
	- Overworld poison stops at 1HP then status removed (Gen IV)
	- Day/Night system with night encounters
		- Day/Night indicator in battle
		- Beware!! night time can be dangerous
		- Wild pokemon evolve differently then nurtured pokemon
	- Day/Night system evolutions
	- Move/Map system evolutions
	- Learn moves on evolution
	- Converted gen 1 (Stat Exp) system to modernized (EV system)
		- 252 per stat limit
		- 504 total limit
		- Stat increase only show after a level up
	- Deleter/Relearner
	- City wide MOVE Tutors ⚠️
		- Pewter: HEADBUTT, BULLET_PUNCH
		- Cerulean: ICICLE_CRASH, HAZE, WATERFALL, ICE_PUNCH
		- Vermilion: LOW_KICK, AGILITY, THUNDERPUNCH, SHADOW_PUNCH
		- Celadon: MOONBLAST, PLAY_ROUGH, RAZOR_LEAF, LEAF_BLADE
		- Lavender: SHADOW_BALL, DARK_PULSE, NIGHT_SLASH, CONFUSE_RAY
		- Fuchsia: X_SCISSOR, SIGNAL_BEAM, POISON_JAB, SLUDGE_BOMB
		- Saffron: AURORA_BEAM, FLASH_CANNON, METEOR_MASH, LIGHT_SCREEN
		- Cinnabar: FLAMETHROWER, DRAGON_PULSE, EXTREME_SPEED, FIRE_PUNCH
		- Indigo Plateau: HYDRO_PUMP, POWER_GEM

## Additional changes and features

[In-game changes or fixes]

	- Mew under the truck
	- Added the whole eeveelution to bill's pc
	- Corrected pkmn over leveling evolution freeze
	- Added Seaform Island (B1-4F) icy palettes
	- Skip if move accuracy is 100%	
	- Left Shore can spawn Pokémon - missingno fix
	- Restored Gym leader names on trainer card
	- Daycare exp = 1/2 your level per step
	- Plenty of under the hood generic bugs fixes amongst those below
		- Status fixes
			- Infinite FRZ status
			- Badly PSN status
			- BRN/PAR re-apply stats down fix?
			- Badges re-apply stats fix
		- Ai leaders/trainer bug fixes
			- Blaine / Cooltrainer super effective fix
			- Lorelei's Dewgong glitch fix
			- Sabrina's Alakazam glitch fix
			- Trainer potion fix
		- Move fixes
			- Focus Energy crit fix
			- REST clears badly poison fix
			- Psywave desyncs link cable fix
			- Dual type move effectiveness fix
			- HP draining moves substitution break/miss fix
			- Bide link cable host status fix
			- Fly/Dig Invulnerable status fix
		- Item fixes
			- Dire Hit cit fix

	- Key item changes (end battle aquired and not pick ups)
		- Secret Key dropped by the scientist
		- Card Key dropped by the rocket grunt
		- Lift Key dropped by rocket grunt
		- Silph Scope is now dropped by Giovanni

	- Animation move changes
		- Agility
		- Acid Armour
		- Double Edge [Enemy fix]
		- Tri Attacks with fire,ice and lightning effects
			- Applies 20% status BRN/FRZ/PAR

	- Fixed Typing
		- Ghost super effective Psychic 
		- Poison not very effective Bug
		- Ghost is now special
		- Dark is now physical

	- Struggle is now using [Unused Neutral] type [BIRD]
		- Transform copying move now becomes Struggle

	- Mart changes
		- Moon stone [Celedon Mart f4]
		- Elixir and Ether added to some marts

[New Items]

	- Pokeballs (Net and Dusk)
	- Everstone [toggleable]

[New Trainers]

	- Swimmer ♀ Trainer 
		- Trainer [UNUSED_JUGGLER]
		- Overworld Sprite [UNUSED_GAMEBOY_KID]
	- Rocket ♀ Trainer 
		- Trainer [NEW]
		- Overworld Sprite [UNUSED_GUARD]

[New Evolutions]

		- Slowpoke Evolution
			- Slowking [Trade]
		- Lickitung Evolution
			- Lickilong [Move - Body Slam]
		- Golbat Evolution
			- Crobat    [Night Time]
		- Farfetch'd Evolution
			- Swandoe   [Lvl 32]
		- Onix Evolution
			- Steelix   [Trade]
		- Seadra Evolution
			- Kingdra   [Trade]
		- Tangela Evolution
			- Tangaline [Move - Growth]
		- Shellder Evolution
			- Murmuder  [SEAFOAM_ISLANDS_(1F)] & [Disabled CERULEAN_CAVE_1F/B1F]
		- Chansey Evolution
			- Blissey 	[Move - Softboiled]
		- Eevee Evolutions
			- Leafeon	[Leaf Stone]
			- Espeon	[Day Time]
			- Umbreon	[Night Time]
			- Glaceon	[Seafoam Island B1F/B4F]
			- Sylveon	[Trade]
		- Hitmon Evolution
			- Hitmonlee  [Move - MEGA KICK]
			- Hitmonchan [Move - MEGA PUNCH]
			- Hitmontop  [Move - COUNTER]
		- Ivysaur Evolution
			- Droserasor	[Moon Stone]
		- Charmeleon Evolution
			- Charilisk		[Moon Stone]
		- Wartortle Evolution	
			- Spiritoise 	[Moon Stone]
		- Poliwhirl Evolution	
			- Politoed 		[Trade]
			- Poliking	 	[Moon Stone]
		- Scyther Evolution	
			- Scizor   		[Trade]
			- Kleavor		[Rock Tunnel 1F/B1F]
		- Gloom Evolution
			- Bellossom		[Moon Stone]
		- Marowak
			- Ribclobber	[Level 38]
		- Porygon
			- Porygon2 		[Trade level 28]
			- PorygonZ		[Trade Level 42]
		- Electabuzz
			- Electivire	[Trade level 38]
		- Magmar
			- Magmortar	[Trade level 38]
		- Magikarp
			- Gyarados	[Day Time]
			- Mogurados [Night Time]

[New Pokemons]	

		- Miltank [Safari zone]
		- Manbo beta [Group 8 & 9] Super Rod
			- Sunmola
				- Moonola	[ Level 20 - Night Time]
					- Cosmola [ Level 36]			
				- Sankor	[ Level 20 - Day Time]
					- Sharpoon	[Level 36 - Day Time]
					- Grotesque	[Level 36 - Night Time]
		- Grublet beta [Wild night time]
			- Sirpupa	[level 14]
				- Baronsect [level 26]
		- Hopneko beta	[Wild night time]
			-Skipneko	[Level 18]
				Leapneko	[Level 27]
		- Snopup [Wild night time]
			- Hailhowl [Level 30]
		- Snubbull [Wild night time]
			- Granbull	[Level 23]
		- Pinpan	[Wild night time and spooky places]
			- Panhex	[Level 30 - Night Time]

[New TYPE Moves]

	[Steel]
		- Metal Claw
		- Bullet Punch
		- Flash Cannon
		- Meteor Mash

	[Dark]
		- Crunch
		- Dark Pulse
		- Feint Attack
		- Night Slash

	[Fairy]
		- Play Rough
		- Moonblast
		- Draining Kiss
		- Disarming Voice

	[Normal]
		- Extreme Speed

	[Ice]
		- Ice Fang
		- Icicle Crash

	[Grass]
		- Leaf Blade

	[Ghost]
		- Shadow Ball
		- Shadow Punch

	[Bug]
		- X-Scissor
		- Signal Beam

	[Poison]
		- Poison Jab
		- Sludge Bomb

	[Dragon]
		- Dragon Claw
		- Dragon Pulse

	[Rock]
		- Power Gem
	
	[Yellow Features]
		- Bulbasaur, Charmander, and Squirtle: NPC gifts (like Yellow)
		- Sprites [Yellow & Crystal]
			- Chansey in Pokecenters
			- Officer Jenny

## Removed or disabled features

	[Removed]

		- Save Delay
		- Poke Center Healing Delay
		- Unused Codes/Triggers/GFX

	[Disabled]

		- Soldier Trainer [Vermillion Gym]
			- Trainer [New]
			- Overworld [Replace any UNUSED]
		- Thrown pokeballs have individual colours & redesigned

### [ Authors ]
	- Omnija
	- Sotaeko

### [ Credits ]
	- Dannye + FroggestSpirit + Drenn
	- Rangi42
	- TheFakeMateo
	- Jojobear13
	- Mayze
	- Pret Community
	- Forgotten others for resources or ideas
