;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;	
; Adding Improving Fishing Rod Encounters
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; good rod encounters
GoodRodData:
	; map, fishing group
	dbw PALLET_TOWN,         .Group1
	dbw VIRIDIAN_CITY,       .Group1
	dbw CERULEAN_CITY,       .Group2
	dbw VERMILION_CITY,      .Group2
	dbw CELADON_CITY,        .Group3
	dbw FUCHSIA_CITY,        .Group3
	dbw CINNABAR_ISLAND,     .Group4

	dbw ROUTE_4,             .Group2
	dbw ROUTE_6,             .Group2
	dbw ROUTE_10,            .Group3
	dbw ROUTE_11,            .Group3
	dbw ROUTE_12,            .Group3
	dbw ROUTE_13,            .Group3
	dbw ROUTE_17,            .Group3
	dbw ROUTE_18,            .Group3
	dbw ROUTE_19,            .Group4
	dbw ROUTE_20,            .Group4
	dbw ROUTE_21,            .Group4
	dbw ROUTE_22,            .Group1
	dbw ROUTE_23,            .Group4
	dbw ROUTE_24,            .Group2
	dbw ROUTE_25,            .Group2

	dbw CERULEAN_GYM,        .Group2
	dbw VERMILION_DOCK,      .Group2
	dbw SEAFOAM_ISLANDS_B3F, .Group4
	dbw SEAFOAM_ISLANDS_B4F, .Group4

	dbw SAFARI_ZONE_EAST,    .Group4
	dbw SAFARI_ZONE_NORTH,   .Group4
	dbw SAFARI_ZONE_WEST,    .Group4
	dbw SAFARI_ZONE_CENTER,  .Group4

	dbw CERULEAN_CAVE_2F,    .Group4
	dbw CERULEAN_CAVE_B1F,   .Group4
	dbw CERULEAN_CAVE_1F,    .Group4
	db -1

; fishing groups
; number of monsters, followed by level/monster pairs

.Group1:
	db 3
	db 5, MAGIKARP
	db 5, GOLDEEN
	db 10, KRABBY

.Group2:
	db 3
	db 5, MAGIKARP
	db 10, POLIWAG
	db 10, SHELLDER

.Group3:
	db 3
	db 15, POLIWAG
	db 15, GOLDEEN
	db 15, SLOWPOKE

.Group4:
	db 3
	db 15, SLOWPOKE
	db 15, SHELLDER
	db 15, PSYDUCK
	