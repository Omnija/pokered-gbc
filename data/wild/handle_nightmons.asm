;=======================================
; Adding Day and night cycle
; Modified version of Mayze's system
;=======================================
HandleNightMons:
	ld hl, NightWildMonPointers
	ld a, [wCurMap]
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a       ; hl now points to wild data for current map

	ld de, wGrassMons
	ld b, 10      ; wGrassMons holds 10 slots (confirmed: $14 bytes = 20 bytes = 10 pairs)
.replaceLoop
	ld a, [hli]   ; level
	cp $ff
	ret z
	ld [de], a
	inc de
	ld a, [hli]   ; species
	ld [de], a
	inc de
	dec b
	jr nz, .replaceLoop
	ret

NightWildMonPointers:
	dw NoNightMons      ; $00 PALLET_TOWN
	dw NoNightMons      ; $01 VIRIDIAN_CITY
	dw NoNightMons      ; $02 PEWTER_CITY
	dw NoNightMons      ; $03 CERULEAN_CITY
	dw NoNightMons      ; $04 LAVENDER_TOWN
	dw NoNightMons      ; $05 VERMILION_CITY
	dw NoNightMons      ; $06 CELADON_CITY
	dw NoNightMons      ; $07 FUCHSIA_CITY
	dw NoNightMons      ; $08 CINNABAR_ISLAND
	dw NoNightMons      ; $09 INDIGO_PLATEAU
	dw NoNightMons      ; $0A SAFFRON_CITY
	dw NoNightMons      ; $0B UNUSED_MAP

	dw Route1NightMons  ; $0C ROUTE_1
	dw Route2NightMons  ; $0D ROUTE_2
	dw Route3NightMons  ; $0E ROUTE_3
	dw Route4NightMons  ; $0F ROUTE_4
	dw Route5NightMons  ; $10 ROUTE_5
	dw Route6NightMons  ; $11 ROUTE_6
	dw Route7NightMons  ; $12 ROUTE_7
	dw Route8NightMons  ; $13 ROUTE_8
	dw Route9NightMons  ; $14 ROUTE_9
	dw Route10NightMons ; $15 ROUTE_10
	dw Route11NightMons ; $16 ROUTE_11
	dw Route12NightMons ; $17 ROUTE_12
	dw Route13NightMons ; $18 ROUTE_13
	dw Route14NightMons ; $19 ROUTE_14
	dw Route15NightMons ; $1A ROUTE_15
	dw Route16NightMons ; $1B ROUTE_16
	dw Route17NightMons ; $1C ROUTE_17
	dw Route18NightMons ; $1D ROUTE_18

	dw NoNightMons      ; $1E ROUTE_19
	dw NoNightMons      ; $1F ROUTE_20

	dw Route21NightMons ; $20 ROUTE_21
	dw Route22NightMons ; $21 ROUTE_22
	dw Route23NightMons ; $22 ROUTE_23
	dw Route24NightMons ; $23 ROUTE_24
	dw Route25NightMons ; $24 ROUTE_25

	dw NoNightMons      ; $25 REDS_HOUSE_1F
	dw NoNightMons      ; $26 REDS_HOUSE_2F
	dw NoNightMons      ; $27 BLUES_HOUSE
	dw NoNightMons      ; $28 OAKS_LAB
	dw NoNightMons      ; $29 VIRIDIAN_POKECENTER
	dw NoNightMons      ; $2A VIRIDIAN_MART
	dw NoNightMons      ; $2B VIRIDIAN_SCHOOL_HOUSE
	dw NoNightMons      ; $2C VIRIDIAN_NICKNAME_HOUSE
	dw NoNightMons      ; $2D VIRIDIAN_GYM
	dw NoNightMons      ; $2E DIGLETTS_CAVE_ROUTE_2
	dw NoNightMons      ; $2F VIRIDIAN_FOREST_NORTH_GATE
	dw NoNightMons      ; $30 ROUTE_2_TRADE_HOUSE
	dw NoNightMons      ; $31 ROUTE_2_GATE
	dw NoNightMons      ; $32 VIRIDIAN_FOREST_SOUTH_GATE

	dw ForestNightMons  ; $33 VIRIDIAN_FOREST

	dw NoNightMons      ; $34 MUSEUM_1F
	dw NoNightMons      ; $35 MUSEUM_2F
	dw NoNightMons      ; $36 PEWTER_GYM
	dw NoNightMons      ; $37 PEWTER_NIDORAN_HOUSE
	dw NoNightMons      ; $38 PEWTER_MART
	dw NoNightMons      ; $39 PEWTER_SPEECH_HOUSE
	dw NoNightMons      ; $3A PEWTER_POKECENTER

	dw NoNightMons      ; $3B MT_MOON_1F
	dw NoNightMons      ; $3C MT_MOON_B1F
	dw NoNightMons      ; $3D MT_MOON_B2F

	dw NoNightMons      ; $3E CERULEAN_TRASHED_HOUSE
	dw NoNightMons      ; $3F CERULEAN_TRADE_HOUSE
	dw NoNightMons      ; $40 CERULEAN_POKECENTER
	dw NoNightMons      ; $41 CERULEAN_GYM
	dw NoNightMons      ; $42 BIKE_SHOP
	dw NoNightMons      ; $43 CERULEAN_MART
	dw NoNightMons      ; $44 MT_MOON_POKECENTER
	dw NoNightMons      ; $45 CERULEAN_TRASHED_HOUSE_COPY

	dw NoNightMons      ; $46 ROUTE_5_GATE
	dw NoNightMons      ; $47 UNDERGROUND_PATH_ROUTE_5
	dw NoNightMons      ; $48 DAYCARE

	dw NoNightMons      ; $49 ROUTE_6_GATE
	dw NoNightMons      ; $4A UNDERGROUND_PATH_ROUTE_6
	dw NoNightMons      ; $4B UNDERGROUND_PATH_ROUTE_6_COPY

	dw NoNightMons      ; $4C ROUTE_7_GATE
	dw NoNightMons      ; $4D UNDERGROUND_PATH_ROUTE_7
	dw NoNightMons      ; $4E UNDERGROUND_PATH_ROUTE_7_COPY

	dw NoNightMons      ; $4F ROUTE_8_GATE
	dw NoNightMons      ; $50 UNDERGROUND_PATH_ROUTE_8

	dw NoNightMons      ; $51 ROCK_TUNNEL_POKECENTER
	dw NoNightMons      ; $52 ROCK_TUNNEL_1F
	dw NoNightMons      ; $53 POWER_PLANT

	dw NoNightMons      ; $54 ROUTE_11_GATE_1F
	dw NoNightMons      ; $55 DIGLETTS_CAVE_ROUTE_11
	dw NoNightMons      ; $56 ROUTE_11_GATE_2F
	dw NoNightMons      ; $57 ROUTE_12_GATE_1F
	dw NoNightMons      ; $58 BILLS_HOUSE

	dw NoNightMons      ; $59 VERMILION_POKECENTER
	dw NoNightMons      ; $5A POKEMON_FAN_CLUB
	dw NoNightMons      ; $5B VERMILION_MART
	dw NoNightMons      ; $5C VERMILION_GYM
	dw NoNightMons      ; $5D VERMILION_PIDGEY_HOUSE
	dw NoNightMons      ; $5E VERMILION_DOCK

	dw NoNightMons      ; $5F SS_ANNE_1F
	dw NoNightMons      ; $60 SS_ANNE_2F
	dw NoNightMons      ; $61 SS_ANNE_3F
	dw NoNightMons      ; $62 SS_ANNE_B1F
	dw NoNightMons      ; $63 SS_ANNE_BOW
	dw NoNightMons      ; $64 SS_ANNE_KITCHEN
	dw NoNightMons      ; $65 SS_ANNE_CAPTAINS_ROOM
	dw NoNightMons      ; $66 SS_ANNE_1F_ROOMS
	dw NoNightMons      ; $67 SS_ANNE_2F_ROOMS
	dw NoNightMons      ; $68 SS_ANNE_B1F_ROOMS

	dw NoNightMons      ; $69 UNUSED_MAP_69
	dw NoNightMons      ; $6A UNUSED_MAP_6A
	dw NoNightMons      ; $6B UNUSED_MAP_6B

	dw NoNightMons      ; $6C VICTORY_ROAD_1F

	dw NoNightMons      ; $6D UNUSED_MAP_6D
	dw NoNightMons      ; $6E UNUSED_MAP_6E
	dw NoNightMons      ; $6F UNUSED_MAP_6F
	dw NoNightMons      ; $70 UNUSED_MAP_70

	dw NoNightMons      ; $71 LANCES_ROOM

	dw NoNightMons      ; $72 UNUSED_MAP_72
	dw NoNightMons      ; $73 UNUSED_MAP_73
	dw NoNightMons      ; $74 UNUSED_MAP_74
	dw NoNightMons      ; $75 UNUSED_MAP_75

	dw NoNightMons      ; $76 HALL_OF_FAME
	dw NoNightMons      ; $77 UNDERGROUND_PATH_NORTH_SOUTH
	dw NoNightMons      ; $78 CHAMPIONS_ROOM
	dw NoNightMons      ; $79 UNDERGROUND_PATH_WEST_EAST

	dw NoNightMons      ; $7A CELADON_MART_1F
	dw NoNightMons      ; $7B CELADON_MART_2F
	dw NoNightMons      ; $7C CELADON_MART_3F
	dw NoNightMons      ; $7D CELADON_MART_4F
	dw NoNightMons      ; $7E CELADON_MART_ROOF
	dw NoNightMons      ; $7F CELADON_MART_ELEVATOR

	dw NoNightMons      ; $80 CELADON_MANSION_1F
	dw NoNightMons      ; $81 CELADON_MANSION_2F
	dw NoNightMons      ; $82 CELADON_MANSION_3F
	dw NoNightMons      ; $83 CELADON_MANSION_ROOF
	dw NoNightMons      ; $84 CELADON_MANSION_ROOF_HOUSE
	dw NoNightMons      ; $85 CELADON_POKECENTER
	dw NoNightMons      ; $86 CELADON_GYM
	dw NoNightMons      ; $87 GAME_CORNER
	dw NoNightMons      ; $88 CELADON_MART_5F
	dw NoNightMons      ; $89 GAME_CORNER_PRIZE_ROOM
	dw NoNightMons      ; $8A CELADON_DINER
	dw NoNightMons      ; $8B CELADON_CHIEF_HOUSE
	dw NoNightMons      ; $8C CELADON_HOTEL

	dw NoNightMons      ; $8D LAVENDER_POKECENTER
	dw NoNightMons      ; $8E POKEMON_TOWER_1F
	dw NoNightMons      ; $8F POKEMON_TOWER_2F
	dw NoNightMons      ; $90 POKEMON_TOWER_3F
	dw NoNightMons      ; $91 POKEMON_TOWER_4F
	dw NoNightMons      ; $92 POKEMON_TOWER_5F
	dw NoNightMons      ; $93 POKEMON_TOWER_6F
	dw NoNightMons      ; $94 POKEMON_TOWER_7F

	dw NoNightMons      ; $95 MR_FUJIS_HOUSE
	dw NoNightMons      ; $96 LAVENDER_MART
	dw NoNightMons      ; $97 LAVENDER_CUBONE_HOUSE

	dw NoNightMons      ; $98 FUCHSIA_MART
	dw NoNightMons      ; $99 FUCHSIA_BILLS_GRANDPAS_HOUSE
	dw NoNightMons      ; $9A FUCHSIA_POKECENTER
	dw NoNightMons      ; $9B WARDENS_HOUSE
	dw NoNightMons      ; $9C SAFARI_ZONE_GATE
	dw NoNightMons      ; $9D FUCHSIA_GYM
	dw NoNightMons      ; $9E FUCHSIA_MEETING_ROOM

	dw NoNightMons      ; $9F SEAFOAM_ISLANDS_B1F
	dw NoNightMons      ; $A0 SEAFOAM_ISLANDS_B2F
	dw NoNightMons      ; $A1 SEAFOAM_ISLANDS_B3F
	dw NoNightMons      ; $A2 SEAFOAM_ISLANDS_B4F

	dw NoNightMons      ; $A3 VERMILION_OLD_ROD_HOUSE
	dw NoNightMons      ; $A4 FUCHSIA_GOOD_ROD_HOUSE

	dw NoNightMons      ; $A5 POKEMON_MANSION_1F
	dw NoNightMons      ; $A6 CINNABAR_GYM
	dw NoNightMons      ; $A7 CINNABAR_LAB
	dw NoNightMons      ; $A8 CINNABAR_LAB_TRADE_ROOM
	dw NoNightMons      ; $A9 CINNABAR_LAB_METRONOME_ROOM
	dw NoNightMons      ; $AA CINNABAR_LAB_FOSSIL_ROOM
	dw NoNightMons      ; $AB CINNABAR_POKECENTER
	dw NoNightMons      ; $AC CINNABAR_MART
	dw NoNightMons      ; $AD CINNABAR_MART_COPY

	dw NoNightMons      ; $AE INDIGO_PLATEAU_LOBBY

	dw NoNightMons      ; $AF COPYCATS_HOUSE_1F
	dw NoNightMons      ; $B0 COPYCATS_HOUSE_2F
	dw NoNightMons      ; $B1 FIGHTING_DOJO
	dw NoNightMons      ; $B2 SAFFRON_GYM
	dw NoNightMons      ; $B3 SAFFRON_PIDGEY_HOUSE
	dw NoNightMons      ; $B4 SAFFRON_MART
	dw NoNightMons      ; $B5 SILPH_CO_1F
	dw NoNightMons      ; $B6 SAFFRON_POKECENTER
	dw NoNightMons      ; $B7 MR_PSYCHICS_HOUSE

	dw NoNightMons      ; $B8 ROUTE_15_GATE_1F
	dw NoNightMons      ; $B9 ROUTE_15_GATE_2F
	dw NoNightMons      ; $BA ROUTE_16_GATE_1F
	dw NoNightMons      ; $BB ROUTE_16_GATE_2F
	dw NoNightMons      ; $BC ROUTE_16_FLY_HOUSE
	dw NoNightMons      ; $BD ROUTE_12_SUPER_ROD_HOUSE
	dw NoNightMons      ; $BE ROUTE_18_GATE_1F
	dw NoNightMons      ; $BF ROUTE_18_GATE_2F

	dw NoNightMons      ; $C0 SEAFOAM_ISLANDS_1F
	dw NoNightMons      ; $C1 ROUTE_22_GATE
	dw NoNightMons      ; $C2 VICTORY_ROAD_2F
	dw NoNightMons      ; $C3 ROUTE_12_GATE_2F
	dw NoNightMons      ; $C4 VERMILION_TRADE_HOUSE
	dw NoNightMons      ; $C5 DIGLETTS_CAVE
	dw NoNightMons      ; $C6 VICTORY_ROAD_3F

	dw NoNightMons      ; $C7 ROCKET_HIDEOUT_B1F
	dw NoNightMons      ; $C8 ROCKET_HIDEOUT_B2F
	dw NoNightMons      ; $C9 ROCKET_HIDEOUT_B3F
	dw NoNightMons      ; $CA ROCKET_HIDEOUT_B4F
	dw NoNightMons      ; $CB ROCKET_HIDEOUT_ELEVATOR
	dw NoNightMons      ; $CC UNUSED_MAP_CC
	dw NoNightMons      ; $CD UNUSED_MAP_CD
	dw NoNightMons      ; $CE UNUSED_MAP_CE

	dw NoNightMons      ; $CF SILPH_CO_2F
	dw NoNightMons      ; $D0 SILPH_CO_3F
	dw NoNightMons      ; $D1 SILPH_CO_4F
	dw NoNightMons      ; $D2 SILPH_CO_5F
	dw NoNightMons      ; $D3 SILPH_CO_6F
	dw NoNightMons      ; $D4 SILPH_CO_7F
	dw NoNightMons      ; $D5 SILPH_CO_8F

	dw NoNightMons      ; $D6 POKEMON_MANSION_2F
	dw NoNightMons      ; $D7 POKEMON_MANSION_3F
	dw NoNightMons      ; $D8 POKEMON_MANSION_B1F

	dw NoNightMons      ; $D9 SAFARI_ZONE_EAST
	dw NoNightMons      ; $DA SAFARI_ZONE_NORTH
	dw NoNightMons      ; $DB SAFARI_ZONE_WEST
	dw NoNightMons      ; $DC SAFARI_ZONE_CENTER
	dw NoNightMons      ; $DD SAFARI_ZONE_CENTER_REST_HOUSE
	dw NoNightMons      ; $DE SAFARI_ZONE_SECRET_HOUSE
	dw NoNightMons      ; $DF SAFARI_ZONE_WEST_REST_HOUSE
	dw NoNightMons      ; $E0 SAFARI_ZONE_EAST_REST_HOUSE
	dw NoNightMons      ; $E1 SAFARI_ZONE_NORTH_REST_HOUSE

	dw NoNightMons      ; $E2 CERULEAN_CAVE_2F
	dw NoNightMons      ; $E3 CERULEAN_CAVE_B1F
	dw NoNightMons      ; $E4 CERULEAN_CAVE_1F

	dw NoNightMons      ; $E5 NAME_RATERS_HOUSE
	dw NoNightMons      ; $E6 CERULEAN_BADGE_HOUSE
	dw NoNightMons      ; $E7 UNUSED_MAP_E7
	dw NoNightMons      ; $E8 ROCK_TUNNEL_B1F

	dw NoNightMons      ; $E9 SILPH_CO_9F
	dw NoNightMons      ; $EA SILPH_CO_10F
	dw NoNightMons      ; $EB SILPH_CO_11F
	dw NoNightMons      ; $EC SILPH_CO_ELEVATOR
	dw NoNightMons      ; $ED UNUSED_MAP_ED
	dw NoNightMons      ; $EE UNUSED_MAP_EE

	dw NoNightMons      ; $EF TRADE_CENTER
	dw NoNightMons      ; $F0 COLOSSEUM
	dw NoNightMons      ; $F1 UNUSED_MAP_F1
	dw NoNightMons      ; $F2 UNUSED_MAP_F2
	dw NoNightMons      ; $F3 UNUSED_MAP_F3
	dw NoNightMons      ; $F4 UNUSED_MAP_F4
	dw NoNightMons      ; $F5 LORELEIS_ROOM
	dw NoNightMons      ; $F6 BRUNOS_ROOM
	dw NoNightMons      ; $F7 AGATHAS_ROOM

NoNightMons:
	db $ff

; possible to add 10 encouters
ForestNightMons:
	db 5, ZUBAT
	db 5, ODDISH
	db 4, GRUBLET
	db 6, PARAS
	db 20, BEEDRILL ; rare night threat
	db $ff

Route1NightMons:
	db 3, RATTATA
	db 4, ZUBAT
	db 5, GRUBLET
	db 4, NIDORAN_M
	db 19, RATICATE ; rare night threat
	db $ff

Route2NightMons:
	db 3, RATTATA
	db 4, ZUBAT
	db 5, ODDISH
	db 6, NIDORAN_F
	db 20, FEAROW ; rare night threat
	db $ff

Route3NightMons:
	db 8, ZUBAT
	db 8, HOPNEKO
	db 8, SIRPUPA
	db 8, CLEFAIRY
	db 23, BARONSECT ; rare night threat
	db $ff

Route4NightMons:
	db 9, ZUBAT
	db 10, RATTATA
	db 11, EKANS
	db 12, JIGGLYPUFF
	db 27, ARBOK ; rare night threat
	db $ff

Route5NightMons:
	db 14, MEOWTH
	db 15, GASTLY
	db 16, RATTATA
	db 15, SNUBBULL
	db 31, PERSIAN ; rare night threat
	db $ff

Route6NightMons:
	db 14, DROWZEE
	db 15, MEOWTH
	db 16, PSYDUCK
	db 16, HOPNEKO
	db 32, GOLDUCK ; rare night threat
	db $ff

Route7NightMons:
	db 18, GLOOM
	db 19, GASTLY
	db 20, MEOWTH
	db 22, DROWZEE
	db 37, HYPNO ; rare night threat
	db $ff

Route8NightMons:
	db 17, HAUNTER
	db 18, SIRPUPA
	db 19, KOFFING
	db 20, PERSIAN
	db 35, LEAPNEKO ; rare night threat
	db $ff

Route9NightMons:
	db 16, GOLBAT
	db 17, GEODUDE
	db 18, VOLTORB
	db 20, SNOPUP
	db 35, GRAVELER ; rare night threat
	db $ff

Route10NightMons:
	db 15, POLIWAG
	db 16, GOLBAT
	db 18, VOLTORB
	db 20, RATICATE
	db 35, ELECTRODE ; rare night threat
	db $ff

Route11NightMons:
	db 15, RATTATA
	db 16, DROWZEE
	db 18, VENONAT
	db 18, DROWZEE
	db 34, HYPNO ; rare night threat
	db $ff

Route12NightMons:
	db 27, GLOOM
	db 25, DROWZEE
	db 30, WEEPINBELL
	db 29, HYPNO
	db 45, POLIWHIRL ; rare night threat
	db $ff

Route13NightMons:
	db 26, GLOOM
	db 27, WEEPINBELL
	db 28, VENONAT
	db 30, WEEPINBELL
	db 45, VENOMOTH ; rare night threat
	db $ff

Route14NightMons:
	db 26, GLOOM
	db 27, VENONAT
	db 29, VENOMOTH
	db 30, WEEPINBELL
	db 46, HAUNTER ; rare night threat
	db $ff

Route15NightMons:
	db 26, GOLBAT
	db 27, GLOOM
	db 29, WEEPINBELL
	db 30, VENOMOTH
	db 46, HAUNTER ; rare night threat
	db $ff

Route16NightMons:
	db 22, RATICATE
	db 23, GOLBAT
	db 23, SNOPUP
	db 24, MEOWTH
	db 40, PERSIAN ; rare night threat
	db $ff

Route17NightMons:
	db 26, GOLBAT
	db 27, RATICATE
	db 28, SNOPUP
	db 29, POLIWHIRL
	db 44, FEAROW ; rare night threat
	db $ff

Route18NightMons:
	db 26, RATICATE
	db 27, GOLBAT
	db 28, LEAPNEKO
	db 29, POLIWHIRL
	db 44, FEAROW ; rare night threat
	db $ff

Route21NightMons:
	db 27, POLIWHIRL
	db 28, GOLBAT
	db 29, GLOOM
	db 30, RATICATE
	db 46, PERSIAN ; rare night threat
	db $ff

Route22NightMons:
	db 2, RATTATA
	db 3, NIDORAN_F
	db 4, NIDORAN_M
	db 5, ZUBAT
	db 20, FEAROW ; rare night threat
	db $ff

Route23NightMons:
	db 36, GOLBAT
	db 38, GEODUDE
	db 40, GRAVELER
	db 41, POLIWHIRL
	db 56, HAILHOWL ; rare night threat
	db $ff

Route24NightMons:
	db 12, POLIWAG
	db 13, HOPNEKO
	db 14, VENONAT
	db 14, DROWZEE
	db 29, LEAPNEKO ; rare night threat
	db $ff

Route25NightMons:
	db 12, SPEAROW
	db 13, ZUBAT
	db 14, SNUBBULL
	db 16, ABRA
	db 30, HYPNO ; rare night threat
	db $ff
