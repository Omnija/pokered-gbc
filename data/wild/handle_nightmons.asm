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
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw Route1NightMons  ; ROUTE_1
	dw Route2NightMons  ; ROUTE_2
	dw Route3NightMons  ; ROUTE_3
	dw Route4NightMons  ; ROUTE_4
	dw Route5NightMons  ; ROUTE_5
	dw Route6NightMons  ; ROUTE_6
	dw Route7NightMons  ; ROUTE_7
	dw Route8NightMons  ; ROUTE_8
	dw Route9NightMons  ; ROUTE_9
	dw Route10NightMons ; ROUTE_10
	dw Route11NightMons ; ROUTE_11
	dw Route12NightMons ; ROUTE_12
	dw Route13NightMons ; ROUTE_13
	dw Route14NightMons ; ROUTE_14
	dw Route15NightMons ; ROUTE_15
	dw Route16NightMons ; ROUTE_16
	dw Route17NightMons ; ROUTE_17
	dw Route17NightMons ; ROUTE_18 ;duplicate
	dw NoNightMons ; ROUTE_19
	dw NoNightMons ; ROUTE_20
	dw Route21NightMons ; ROUTE_21
	dw Route22NightMons ; ROUTE_22
	dw Route23NightMons ; ROUTE_23
	dw Route24NightMons ; ROUTE_24
	dw Route25NightMons ; ROUTE_25
	dw NoNightMons      ; REDS_HOUSE_1F
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw ForestNightMons ; ViridianForest
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw MtMoonNightMons ; Mt.Moon1
	dw MtMoonNightMons ; Mt.Moon2
	dw MtMoonNightMons ; Mt.Moon3
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons ; Rock Tunnel 1
	dw NoNightMons ; Power Plant
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons ; Victory Road
	dw NoNightMons
	dw NoNightMons;Route2NightMons
	dw NoNightMons;Route10NightMons
	dw NoNightMons;Route12NightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons ;Pokemon Tower Lavender 
	dw NoNightMons ;Pokemon Tower Lavender 
	dw NoNightMons ;Pokemon Tower Lavender 
	dw NoNightMons ;Pokemon Tower Lavender 
	dw NoNightMons ;Pokemon Tower Lavender 
	dw NoNightMons ;Pokemon Tower Lavender 
	dw NoNightMons ;Pokemon Tower Lavender 
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons ;Seafoam Island1
	dw NoNightMons ;Seafoam Island2
	dw NoNightMons ;Seafoam Island3
	dw NoNightMons ;Seafoam Island4
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons ;Pokemn Mansion Cinnabar
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons ;Seafoam Island
	dw NoNightMons
	dw NoNightMons ; Victory Road
	dw NoNightMons
	dw NoNightMons
	dw DiglettNightMons ; Diglett Cave
	dw NoNightMons ; Victory Road
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons ;Pokemn Mansion Cinnabar
	dw NoNightMons ;Pokemn Mansion Cinnabar
	dw NoNightMons ;Pokemn Mansion Cinnabar
	dw NoNightMons ;Safari Zone
	dw NoNightMons ;Safari Zone
	dw NoNightMons ;Safari Zone
	dw NoNightMons ;Safari Zone
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons ;Cerulean Cave
	dw NoNightMons ;Cerulean Cave
	dw NoNightMons ;Cerulean Cave
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons ; Rock tunnel 2
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons
	dw NoNightMons

NoNightMons:
	db $ff

; possible to add 10 now edit later
ForestNightMons:
	db 4, ZUBAT
	db 5, EKANS
	db 5, VENONAT
	db 4, ZUBAT
	db 5, EKANS
	db 5, VENONAT
	db 4, ZUBAT
	db 5, EKANS
	db 5, VENONAT
	db 20, KOFFING
	db $ff

DiglettNightMons:
	db 20, ZUBAT
	db 20, KOFFING
	db 15, GOLBAT
	db $ff

MtMoonNightMons:
	db 9, ZUBAT
	db 10, PARAS
	db 12, CLEFAIRY

Route1NightMons:
	db 3, ZUBAT
	db 3, ZUBAT
	db 5, RATTATA
	db $ff

Route2NightMons:
	db 3, RATTATA
	db 4, ZUBAT
	db 6, ZUBAT
	db $ff

Route3NightMons:
	db 9, ZUBAT
	db 10, PARAS
	db 12, CLEFAIRY
	db $ff

Route4NightMons:
	db 10, ZUBAT
	db 12, ZUBAT
	db 9, CLEFAIRY
	db $ff

Route5NightMons:
	db 15, MEOWTH
	db 14, EKANS
	db 16, ZUBAT
	db $ff

Route6NightMons:
	db 14, PSYDUCK
	db 16, MEOWTH
	db 18, GOLDUCK
	db $ff

Route7NightMons:
	db 20, ZUBAT
	db 15, ODDISH
	db 19, ZUBAT
	db $ff

Route8NightMons:
	db 15, GASTLY
	db 18, MEOWTH
	db 20, DROWZEE
	db $ff

Route9NightMons:
	db 16, ZUBAT
	db 18, ZUBAT
	db 20, RATICATE
	db $ff

Route10NightMons:
	db 16, ZUBAT
	db 15, POLIWAG
	db 20, RATICATE
	db $ff

Route11NightMons:
	db 16, DROWZEE
	db 15, RATTATA
	db 18, DROWZEE
	db $ff

Route12NightMons:
	db 25, GLOOM
	db 28, WEEPINBELL
	db 29, POLIWHIRL
	db $ff

Route13NightMons:
	db 25, BELLSPROUT
	db 28, ODDISH
	db 29, GLOOM
	db $ff

Route14NightMons:
	db 26, GLOOM
	db 30, HAUNTER
	db 30, VENOMOTH
	db $ff

Route15NightMons:
	db 26, ZUBAT
	db 32, VENOMOTH
	db 30, GLOOM
	db $ff

Route16NightMons:
	db 22, RATICATE
	db 24, ARBOK
	db 23, GOLBAT
	db $ff

Route17NightMons:
	db 26, GOLBAT
	db 28, POLIWHIRL
	db 29, ARBOK
	db $ff

Route21NightMons:
	db 15, ZUBAT
	db 12, EKANS
	db 20, RATICATE
	db $ff

Route22NightMons:
	db 2, POLIWAG
	db 4, GOLBAT
	db 5, PSYDUCK
	db $ff

Route23NightMons:
	db 40, VENOMOTH
	db 41, POLIWHIRL
	db 36, SLOWBRO
	db $ff

Route24NightMons:
	db 12, POLIWAG
	db 14, PSYDUCK
	db 13, ODDISH
	db $ff

Route25NightMons:
	db 12, ODDISH
	db 14, VENONAT
	db 13, ZUBAT
		db $ff
