;==========================================
; Adding Improving Fishing Rod Encounters
;==========================================
; OLD ROD encounters
OldRodData:
	dbw PALLET_TOWN,         .Group1
	dbw VIRIDIAN_CITY,       .Group1
	dbw CERULEAN_CITY,       .Group2
	dbw VERMILION_CITY,      .Group2
	dbw CELADON_CITY,        .Group2
	dbw FUCHSIA_CITY,        .Group3
	dbw CINNABAR_ISLAND,     .Group3
	dbw ROUTE_4,             .Group2
	dbw ROUTE_6,             .Group2
	dbw ROUTE_10,            .Group2
	dbw ROUTE_11,            .Group2
	dbw ROUTE_12,            .Group2
	dbw ROUTE_13,            .Group2
	dbw ROUTE_17,            .Group2
	dbw ROUTE_18,            .Group2
	dbw ROUTE_19,            .Group3
	dbw ROUTE_20,            .Group3
	dbw ROUTE_21,            .Group3
	dbw ROUTE_22,            .Group1
	dbw ROUTE_23,            .Group3
	dbw ROUTE_24,            .Group2
	dbw ROUTE_25,            .Group2
	dbw CERULEAN_GYM,        .Group2
	dbw VERMILION_DOCK,      .Group2
	dbw SEAFOAM_ISLANDS_B3F, .Group3
	dbw SEAFOAM_ISLANDS_B4F, .Group3
	dbw SAFARI_ZONE_EAST,    .Group3
	dbw SAFARI_ZONE_NORTH,   .Group3
	dbw SAFARI_ZONE_WEST,    .Group3
	dbw SAFARI_ZONE_CENTER,  .Group3
	dbw CERULEAN_CAVE_2F,    .Group3
	dbw CERULEAN_CAVE_B1F,   .Group3
	dbw CERULEAN_CAVE_1F,    .Group3
	db -1

;===========================================
; Old Rod fishing groups
;===========================================
.Group1:
	db 2
	db 5, MAGIKARP
	db 5, GOLDEEN

.Group2:
	db 2
	db 5, MAGIKARP
	db 10, POLIWAG

.Group3:
	db 2
	db 15, POLIWAG
	db 15, GOLDEEN
