;=======================================
; Adding Day and night cycle
; Modified version of Mayze's system
;=======================================
HandleNightMons:
	; replace the 1st, 2nd, and 3rd grassmon slots
	ld hl, NightWildMonPointers
	ld a, [wCurMap]
	; get wild data for current map
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a       ; hl now points to wild data for current map
	ld a, [hli]
	cp $ff
	ret z
	; Replace Pokemon 1 (Slot 0)
	ld [wGrassMons], a      ; level
	ld a, [hli]
	ld [wGrassMons+1], a    ; species
	; Replace Pokemon 2 (Slot 1)
	ld a, [hli]             ; level
	ld [wGrassMons+2], a    ; wGrassMons+2 = Slot 1 level
	ld a, [hli]             ; species
	ld [wGrassMons+3], a    ; wGrassMons+3 = Slot 1 species
	; Replace Pokemon 3 (Slot 2)
	ld a, [hli]             ; level
	ld [wGrassMons+4], a    ; wGrassMons+4 = Slot 2 level
	ld a, [hli]             ; species
	ld [wGrassMons+5], a    ; wGrassMons+5 = Slot 2 species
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
	
ForestNightMons:
	db 4, ZUBAT
	db 5, EKANS
	db 5, VENONAT

DiglettNightMons:
	db 20, ZUBAT
	db 20, KOFFING
	db 15, GOLBAT

MtMoonNightMons:
	db 9, ZUBAT
	db 10, PARAS
	db 12, CLEFAIRY

Route1NightMons:
	db 3, ZUBAT
	db 3, ZUBAT
	db 5, RATTATA

Route2NightMons:
	db 3, RATTATA
	db 4, ZUBAT
	db 6, ZUBAT

Route3NightMons:
	db 9, ZUBAT
	db 10, PARAS
	db 12, CLEFAIRY

Route4NightMons:
	db 10, ZUBAT
	db 12, ZUBAT
	db 9, CLEFAIRY

Route5NightMons:
	db 15, MEOWTH
	db 14, EKANS
	db 16, ZUBAT

Route6NightMons:
	db 14, PSYDUCK
	db 16, MEOWTH
	db 18, GOLDUCK

Route7NightMons:
	db 20, ZUBAT
	db 15, ODDISH
	db 19, ZUBAT

Route8NightMons:
	db 15, GASTLY
	db 18, MEOWTH
	db 20, DROWZEE

Route9NightMons:
	db 16, ZUBAT
	db 18, ZUBAT
	db 20, RATICATE

Route10NightMons:
	db 16, ZUBAT
	db 15, POLIWAG
	db 20, RATICATE

Route11NightMons:
	db 16, DROWZEE
	db 15, RATTATA
	db 18, DROWZEE

Route12NightMons:
	db 25, GLOOM
	db 28, WEEPINBELL
	db 29, POLIWHIRL

Route13NightMons:
	db 25, BELLSPROUT
	db 28, ODDISH
	db 29, GLOOM

Route14NightMons:
	db 26, GLOOM
	db 30, HAUNTER
	db 30, VENOMOTH

Route15NightMons:
	db 26, ZUBAT
	db 32, VENOMOTH
	db 30, GLOOM

Route16NightMons:
	db 22, RATICATE
	db 24, ARBOK
	db 23, GOLBAT

Route17NightMons:
	db 26, GOLBAT
	db 28, POLIWHIRL
	db 29, ARBOK

Route21NightMons:
	db 15, ZUBAT
	db 12, EKANS
	db 20, RATICATE

Route22NightMons:
	db 2, POLIWAG
	db 4, GOLBAT
	db 5, PSYDUCK

Route23NightMons:
	db 40, VENOMOTH
	db 41, POLIWHIRL
	db 36, SLOWBRO

Route24NightMons:
	db 12, POLIWAG
	db 14, PSYDUCK
	db 13, ODDISH

Route25NightMons:
	db 12, ODDISH
	db 14, VENONAT
	db 13, ZUBAT
	