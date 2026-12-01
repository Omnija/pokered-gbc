;=============================================================================
; Move Tutor Move IDs (1..32):
;  1: HEADBUTT        9: THUNDERPUNCH   17: NIGHT_SLASH    25: METEOR_MASH
;  2: BULLET_PUNCH   10: SHADOW_PUNCH   18: CONFUSE_RAY    26: LIGHT_SCREEN
;  3: ICICLE_CRASH   11: MOONBLAST      19: X_SCISSOR      27: FLAMETHROWER
;  4: HAZE           12: PLAY_ROUGH     20: SIGNAL_BEAM    28: DRAGON_PULSE
;  5: WATERFALL      13: RAZOR_LEAF     21: POISON_JAB     29: EXTREME_SPEED
;  6: ICE_PUNCH      14: LEAF_BLADE     22: SLUDGE_BOMB    30: FIRE_PUNCH
;  7: LOW_KICK       15: SHADOW_BALL    23: AURORA_BEAM    31: HYDRO_PUMP
;  8: AGILITY        16: DARK_PULSE     24: FLASH_CANNON   32: POWER_GEM
;=============================================================================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
MoveTutorLearnsets::
	tutor_flags ; 0: Padding
	tutor_flags 1, 7, 9, 10, 6, 30, 21, 32 ; 1: RHYDON
	tutor_flags 1, 7, 6, 9, 30, 5, 15 ; 2: KANGASKHAN
	tutor_flags ; 3: NIDORAN_M
	tutor_flags ; 4: CLEFAIRY
	tutor_flags ; 5: SPEAROW
	tutor_flags ; 6: VOLTORB
	tutor_flags 1, 7, 9, 10, 6, 30, 21, 22, 27, 31 ; 7: NIDOKING
	tutor_flags 5, 4, 6, 30, 27, 15, 26, 31 ; 8: SLOWBRO
	tutor_flags ; 9: IVYSAUR
	tutor_flags 1, 13, 14, 22, 15, 26 ; 10: EXEGGUTOR
	tutor_flags ; 11: LICKITUNG
	tutor_flags ; 12: EXEGGCUTE
	tutor_flags ; 13: GRIMER
	tutor_flags 15, 16, 17, 18, 21, 22, 6, 9, 30, 10 ; 14: GENGAR
	tutor_flags ; 15: NIDORAN_F
	tutor_flags 1, 7, 9, 10, 6, 30, 21, 22, 27, 31 ; 16: NIDOQUEEN
	tutor_flags ; 17: CUBONE
	tutor_flags ; 18: RHYHORN
	tutor_flags 5, 31, 3, 23, 4, 28, 26 ; 19: LAPRAS
	tutor_flags 27, 30, 29, 12, 28, 16, 17 ; 20: ARCANINE
	tutor_flags 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32 ; 21: MEW
	tutor_flags 1,5, 31, 28, 27, 6, 32 ; 22: GYARADOS
	tutor_flags ; 23: SHELLDER
	tutor_flags ; 24: TENTACOOL
	tutor_flags ; 25: GASTLY
	tutor_flags ; 26: SCYTHER
	tutor_flags ; 27: STARYU
	tutor_flags 5, 31, 4, 6, 23, 24, 25 ; 28: BLASTOISE
	tutor_flags 19, 20, 7, 2, 17, 32 ; 29: PINSIR
	tutor_flags ; 30: TANGELA
	tutor_flags 1, 7, 6, 9, 30, 10, 32 ; 31: LICKILONG
	tutor_flags 4, 8, 15, 16, 17, 18, 21, 22 ; 32: CROBAT
	tutor_flags ; 33: GROWLITHE
	tutor_flags ; 34: ONIX
	tutor_flags 8, 17, 29 ; 35: FEAROW
	tutor_flags ; 36: PIDGEY
	tutor_flags ; 37: SLOWPOKE
	tutor_flags ; 38: KADABRA
	tutor_flags ; 39: GRAVELER
	tutor_flags ; 40: CHANSEY
	tutor_flags ; 41: MACHOKE
	tutor_flags ; 42: MR_MIME
	tutor_flags 7, 8, 1, 29, 30, 9 ; 43: HITMONLEE
	tutor_flags 2, 6, 9, 30, 10, 2, 25 ; 44: HITMONCHAN
	tutor_flags ; 45: ARBOK
	tutor_flags 19, 20, 13, 14, 22, 26 ; 46: PARASECT
	tutor_flags ; 47: PSYDUCK
	tutor_flags ; 48: DROWZEE
	tutor_flags 1, 7, 30, 9, 25, 32 ; 49: GOLEM
	tutor_flags 1, 8, 14, 29 ; 50: SWANDOE
	tutor_flags ; 51: MAGMAR
	tutor_flags 1, 2, 24, 25, 28, 32 ; 52: STEELIX
	tutor_flags ; 53: ELECTABUZZ
	tutor_flags 24, 25, 26, 20, 8, 32 ; 54: MAGNETON
	tutor_flags ; 55: KOFFING
	tutor_flags 5, 31, 4, 23, 28, 24 ; 56: KINGDRA
	tutor_flags ; 57: MANKEY
	tutor_flags ; 58: SEEL
	tutor_flags ; 59: DIGLETT
	tutor_flags 1, 29, 27, 9, 6, 16 ; 60: TAUROS
	tutor_flags 2, 8, 19, 20, 24, 25 ; 61: SCIZOR
	tutor_flags 1, 13, 14, 22, 21, 32 ; 62: TANGALINE
	tutor_flags 1, 5, 31, 4, 6, 27, 30, 15, 26 ; 63: SLOWKING
	tutor_flags ; 64: FARFETCHD
	tutor_flags ; 65: VENONAT
	tutor_flags 28, 27, 29, 30, 9, 6, 8, 5, 31 ; 66: DRAGONITE
	tutor_flags 1, 5, 31, 24, 25, 4, 8 ; 67: MURMUDER
	tutor_flags 5, 31, 4, 6, 23, 11, 12 ; 68: POLITOED
	tutor_flags 1, 26, 6, 9, 30, 15, 27 ; 69: BLISSEY
	tutor_flags ; 70: DODUO
	tutor_flags ; 71: POLIWAG
	tutor_flags 3, 23, 6, 15, 26 ; 72: JYNX
	tutor_flags 27, 30, 8, 26, 32 ; 73: MOLTRES
	tutor_flags 3, 23, 4, 8, 26, 20 ; 74: ARTICUNO
	tutor_flags 9, 8, 26, 20, 24 ; 75: ZAPDOS
	tutor_flags ; 76: DITTO
	tutor_flags ; 77: MEOWTH
	tutor_flags ; 78: KRABBY
	tutor_flags 13, 14, 8, 19, 29 ; 79: LEAFEON
	tutor_flags 29  ; 80: ESPEON
	tutor_flags 16, 17, 15, 18, 26, 29  ; 81: UMBREON
	tutor_flags ; 82: VULPIX
	tutor_flags ; 83: NINETALES
	tutor_flags ; 84: PIKACHU
	tutor_flags ; 85: RAICHU
	tutor_flags 23, 3, 15, 29  ; 86: GLACEON
	tutor_flags 1, 11, 12, 26, 29, 15  ; 87: SYLVEON
	tutor_flags ; 88: DRATINI
	tutor_flags ; 89: DRAGONAIR
	tutor_flags ; 90: KABUTO
	tutor_flags 5, 31, 19, 17, 2, 32 ; 91: KABUTOPS
	tutor_flags ; 92: HORSEA
	tutor_flags ; 93: SEADRA
	tutor_flags ; 94: HITMON
	tutor_flags 7, 8, 1, 2, 29 ; 95: HITMONTOP
	tutor_flags ; 96: SANDSHREW
	tutor_flags ; 97: SANDSLASH
	tutor_flags ; 98: OMANYTE
	tutor_flags 5, 31, 23, 4, 24, 32 ; 99: OMASTAR
	tutor_flags ; 100: JIGGLYPUFF
	tutor_flags 11, 12, 26, 6, 9, 30, 15, 27 ; 101: WIGGLYTUFF
	tutor_flags ; 102: EEVEE
	tutor_flags 27, 30, 1,29  ; 103: FLAREON
	tutor_flags 29 ; 104: JOLTEON
	tutor_flags 5, 31, 4, 1, 29 ; 105: VAPOREON
	tutor_flags ; 106: MACHOP
	tutor_flags ; 107: ZUBAT
	tutor_flags ; 108: EKANS
	tutor_flags ; 109: PARAS
	tutor_flags ; 110: POLIWHIRL
	tutor_flags 5, 31, 4, 6, 23, 7, 10 ; 111: POLIWRATH
	tutor_flags ; 112: WEEDLE
	tutor_flags ; 113: KAKUNA
	tutor_flags 8, 19, 21 ; 114: BEEDRILL
	tutor_flags ; 115: MANBOO
	tutor_flags ; 116: DODRIO
	tutor_flags 7, 1, 9, 6, 30, 10, 17, 8 ; 117: PRIMEAPE
	tutor_flags 8, 17 ; 118: DUGTRIO
	tutor_flags 20, 22, 21, 8, 18 ; 119: VENOMOTH
	tutor_flags 3, 23, 4, 5, 31, 20 ; 120: DEWGONG
	tutor_flags ; 121: SANKOR
	tutor_flags 1, 5, 15, 16, 17, 18 ; 122: GROTESQUE
	tutor_flags ; 123: CATERPIE
	tutor_flags ; 124: METAPOD
	tutor_flags ; 125: BUTTERFREE
	tutor_flags 7, 1, 6, 9, 30, 10, 2, 25 ; 126: MACHAMP
	tutor_flags 13, 14, 22, 21 ; 127: DROSERASAUR
	tutor_flags 5, 31, 4, 6, 23, 26, 15 ; 128: GOLDUCK
	tutor_flags 15, 26, 6, 9, 30, 10 ; 129: HYPNO
	tutor_flags ; 130: GOLBAT
	tutor_flags 4, 15, 23, 26 ; 131: MEWTWO
	tutor_flags 1, 7, 6, 9, 30, 10, 27, 31, 15 ; 132: SNORLAX
	tutor_flags ; 133: MAGIKARP
	tutor_flags 1, 28, 27, 30, 17 ; 134: CHARILISK
	tutor_flags 5, 31, 28, 4, 23, 26 ; 135: SPIRITOISE
	tutor_flags ; 136: MUK
	tutor_flags 1, 5, 7, 31 ; 137: POLIKING
	tutor_flags ; 138: KINGLER
	tutor_flags 3, 23, 4, 5, 31, 20, 21, 24, 32 ; 139: CLOYSTER
	tutor_flags 1, 8, 17, 19, 20, 32 ; 140: KLEAVOR
	tutor_flags 26, 20, 8, 24 ; 141: ELECTRODE
	tutor_flags 11, 12, 26 ; 142: CLEFABLE
	tutor_flags 22, 21, 27, 15, 16, 4 ; 143: WEEZING
	tutor_flags 8, 12, 17, 16 ; 144: PERSIAN
	tutor_flags ; 145: MAROWAK
	tutor_flags 11, 13, 14, 26, 22 ; 146: BELLOSSOM
	tutor_flags ; 147: HAUNTER
	tutor_flags ; 148: ABRA
	tutor_flags 15, 26, 20, 6, 9, 30 ; 149: ALAKAZAM
	tutor_flags ; 150: PIDGEOTTO
	tutor_flags ; 151: PIDGEOT
	tutor_flags 5, 31, 23, 26, 20, 32, 24 ; 152: STARMIE
	tutor_flags ; 153: BULBASAUR
	tutor_flags 13, 14, 22, 21 ; 154: VENUSAUR
	tutor_flags 5, 31, 4, 22, 21, 23 ; 155: TENTACRUEL
	tutor_flags 1, 7, 6, 9, 30, 12, 26 ; 156: MILTANK
	tutor_flags ; 157: GOLDEEN
	tutor_flags 5, 31, 4, 8, 21, 1, 23 ; 158: SEAKING
	tutor_flags ; 159: MOLAEE
	tutor_flags 1, 5, 4, 6, 23, 31, 32 ; 160: MOLAUGG
	tutor_flags 5, 31, 24, 2, 17, 3 ; 161: SHARPOON
	tutor_flags 1, 7, 9, 10, 6, 30, 15, 17 ; 162: ANNIHILAPE
	tutor_flags ; 163: PONYTA
	tutor_flags 27, 8, 29, 21, 12 ; 164: RAPIDASH
	tutor_flags ; 165: RATTATA
	tutor_flags ; 166: RATICATE
	tutor_flags ; 167: NIDORINO
	tutor_flags ; 168: NIDORINA
	tutor_flags ; 169: GEODUDE
	tutor_flags ; 170: PORYGON
	tutor_flags 28, 27, 8, 17, 32 ; 171: AERODACTYL
	tutor_flags 1, 7, 6, 9, 30, 10, 17, 32 ; 172: RIBCLOBBER
	tutor_flags ; 173: MAGNEMITE
	tutor_flags ; 174: GRUBLET
	tutor_flags ; 175: SIRPUPA
	tutor_flags ; 176: CHARMANDER
	tutor_flags ; 177: SQUIRTLE
	tutor_flags ; 178: CHARMELEON
	tutor_flags ; 179: WARTORTLE
	tutor_flags 27, 30, 28, 17, 10, 7 ; 180: CHARIZARD
	tutor_flags 19, 20, 21, 22, 17, 8 ; 181: BARONSECT
	tutor_flags ; 182: FOSSIL_KABUTOPS
	tutor_flags ; 183: FOSSIL_AERODACTYL
	tutor_flags ; 184: MON_GHOST
	tutor_flags ; 185: ODDISH
	tutor_flags ; 186: GLOOM
	tutor_flags 13, 14, 22, 21, 11 ; 187: VILEPLUME
	tutor_flags ; 188: BELLSPROUT
	tutor_flags ; 189: WEEPINBELL
	tutor_flags 13, 14, 22, 21 ; 190: VICTREEBEL
	; Additional pokemon
	tutor_flags ; 191: HOPNEKO
	tutor_flags ; 192: SKIPNEKO
	tutor_flags 1, 8, 13, 14, 17, 12, 29 ; 193: LEAPNEKO
	tutor_flags ; 194: PORYGON2
	tutor_flags 20, 15, 16, 23, 24, 26 ; 195: PORYGONZ
	tutor_flags 27, 30, 9, 7, 22, 16, 32 ; 196: MAGMORTAR
	tutor_flags 9, 7, 6, 30, 10, 26, 24 ; 197: ELECTIVIRE
	tutor_flags 1, 28, 27, 31, 5, 32 ; 198: MOGURADOS
	tutor_flags ; 199: SNOPUP
	tutor_flags 1, 3, 4, 23, 6, 29, 16, 17 ; 200: HAILHOWL
	tutor_flags ; 201: SNUBBULL
	tutor_flags 1, 7, 9, 6, 30, 12, 11, 16, 17 ; 202: GRANBULL
	tutor_flags ; 203: PINPAN
	tutor_flags 15, 16, 17, 18, 7, 10, 26 ; 204: PANHEX
	