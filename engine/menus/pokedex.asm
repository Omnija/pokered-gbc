ShowPokedexMenu:
	call GBPalWhiteOut
	call ClearScreen
	call UpdateSprites
	ld a, [wListScrollOffset]
	push af
	xor a
	ld [wCurrentMenuItem], a
	ld [wListScrollOffset], a
	ld [wLastMenuItem], a
	inc a
	ld [wd11e], a
	ldh [hJoy7], a
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding Pokedex Remember Your Position
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
IF DEF(_DEBUG)
	ld a, [wPokedexPlace1]
	ld [wListScrollOffset], a
	ld a, [wPokedexPlace2]
	ld [wCurrentMenuItem], a
ENDC
	
.setUpGraphics
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	callfar LoadPokedexTilePatterns
.doPokemonListMenu
	ld hl, wTopMenuItemY
	ld a, 3
	ld [hli], a ; top menu item Y
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
	ld a, 1
;	xor a

	ld [hli], a ; top menu item X
	inc a
	ld [wMenuWatchMovingOutOfBounds], a
	inc hl
	inc hl
	ld a, 6
	ld [hli], a ; max menu item ID
	ld [hl], D_LEFT | D_RIGHT | B_BUTTON | A_BUTTON
	call HandlePokedexListMenu
	jr c, .goToSideMenu ; if the player chose a pokemon from the list
.exitPokedex

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding Pokedex Remember Your Position
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
IF DEF(_DEBUG)
	ld a, [wListScrollOffset]
	ld [wPokedexPlace1], a
	ld a, [wCurrentMenuItem]
	ld [wPokedexPlace2], a
ENDC

	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ldh [hJoy7], a
	ld [wWastedByteCD3A], a
	ld [wOverrideSimulatedJoypadStatesMask], a
	pop af
	ld [wListScrollOffset], a
	call GBPalWhiteOutWithDelay3
	call RunDefaultPaletteCommand
	jp ReloadMapData
.goToSideMenu
	call HandlePokedexSideMenu
	dec b
	jr z, .exitPokedex ; if the player chose Quit
	dec b
	jr z, .doPokemonListMenu ; if pokemon not seen or player pressed B button
	jp .setUpGraphics ; if pokemon data or area was shown

; handles the menu on the lower right in the pokedex screen
; OUTPUT:
; b = reason for exiting menu
; 00: showed pokemon data or area
; 01: the player chose Quit
; 02: the pokemon has not been seen yet or the player pressed the B button
HandlePokedexSideMenu:
	call PlaceUnfilledArrowMenuCursor
	ld a, [wCurrentMenuItem]
	push af
	ld b, a
	ld a, [wLastMenuItem]
	push af
	ld a, [wListScrollOffset]
	push af
	add b
	inc a
	ld [wd11e], a
	ld a, [wd11e]
	push af
	ld a, [wDexMaxSeenMon]
	push af ; this doesn't need to be preserved
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	ld b, 2
	jr z, .exitSideMenu
	call PokedexToIndex
	ld hl, wTopMenuItemY
	
;===============================
; Adding Pokedex extra dex page
;===============================
	ld a, 8
	ld [hli], a ; top menu item Y
	ld a, 13 ; was 15
;	ld a, 10
;	ld [hli], a ; top menu item Y
;	ld a, 14 ; was 15
;===============================
	ld [hli], a ; top menu item X
	xor a
	ld [hli], a ; current menu item ID
	inc hl
;===============================
; Adding Pokedex extra dex page
;===============================
	ld a, 4
;	ld a, 3
;===============================

	ld [hli], a ; max menu item ID
	ld a, A_BUTTON | B_BUTTON
	ld [hli], a ; menu watched keys (A button and B button)
	xor a
	ld [hli], a ; old menu item ID
	ld [wMenuWatchMovingOutOfBounds], a
.handleMenuInput
	call HandleMenuInput
	bit 1, a ; was the B button pressed?
	ld b, 2
	jr nz, .buttonBPressed
	ld a, [wCurrentMenuItem]
	and a
	jr z, .choseData
	dec a
;===============================
; Adding Pokedex extra dex page
;===============================
	jr z, .choseExtra
	dec a
;===============================
	jr z, .choseCry
	dec a
	jr z, .choseArea
.choseQuit
	ld b, 1
.exitSideMenu
	pop af
	ld [wDexMaxSeenMon], a
	pop af
	ld [wd11e], a
	pop af
	ld [wListScrollOffset], a
	pop af
	ld [wLastMenuItem], a
	pop af
	ld [wCurrentMenuItem], a
	push bc
;===============================
; Adding Pokedex extra dex page
;===============================	
	; Clear side menu cursor
	hlcoord 13, 8
	ld de, 20
	lb bc, " ", 7
	call DrawTileLine
;===============================

	; Clear Pokemon list cursor
	hlcoord 1, 3 ; was 0
	ld de, 20
	lb bc, " ", 13
	call DrawTileLine ; cover up the menu cursor in the pokemon list
	pop bc
	ret

.buttonBPressed
;===============================
; Adding Pokedex extra dex page
; cursor fix
;===============================
;	push bc
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;	
;===============================
; Adding Pokedex extra dex page
;===============================
;	hlcoord 14, 8 ; was 15
;	hlcoord 14, 10 ; was 15
;===============================

;	ld de, 20
;	lb bc, " ", 7
;	call DrawTileLine ; cover up the menu cursor in the side menu
;	pop bc
;===============================
	jr .exitSideMenu

.choseData
	call ShowPokedexDataInternal
	ld b, 0
	jr .exitSideMenu

;===============================
; Adding Pokedex extra dex page
;===============================
; extra page
.choseExtra
	; your new Extra/expanded Pokédex page
	call ShowPokedexExtra
	ld b, 0
	jr .exitSideMenu
;===============================

; play pokemon cry
.choseCry
	ld a, [wd11e]
	push af
	call PlayCry
	pop af
	ld [wd11e], a
;	call GetCryData
;	call PlaySound
	jr .handleMenuInput

.choseArea
	predef LoadTownMap_Nest ; display pokemon areas
	ld b, 0
	jr .exitSideMenu

; handles the list of pokemon on the left of the pokedex screen
; sets carry flag if player presses A, unsets carry flag if player presses B
HandlePokedexListMenu:
	xor a
	ldh [hAutoBGTransferEnabled], a

; draw the horizontal line separating the seen and owned amounts from the menu

;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
	; Pokedex border list
	coord hl, 0, 0
	lb bc, 18 - 2, 13 - 2
	call DrawPokedexBox
	; Seen / Own border box

;===============================
; Adding Pokedex extra dex page
;===============================
	coord hl, 12, 0
	lb bc, 7 - 2, 8 - 2
;	coord hl, 13, 0
;	lb bc, 7 - 2, 7 - 2
;===============================
	call DrawPokedexBox
	; Menu border box
;===============================
; Adding Pokedex extra dex page
;===============================
	coord hl, 12, 7
	lb bc, 11 - 2, 8 - 2
;	coord hl, 13, 9
;	lb bc, 9 - 2, 7 - 2
;===============================
	call DrawPokedexBox

;	hlcoord 15, 8
;	ld a, "─"
;	ld [hli], a
;	ld [hli], a
;	ld [hli], a
;	ld [hli], a
;	ld [hli], a
;	hlcoord 14, 0
;	ld [hl], $71 ; vertical line tile
;	hlcoord 14, 1
;	call DrawPokedexVerticalLine
;	hlcoord 14, 9
;	call DrawPokedexVerticalLine



	ld hl, wPokedexSeen
	ld b, wPokedexSeenEnd - wPokedexSeen
	call CountSetBits
	ld de, wNumSetBits
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;===============================
; Adding Pokedex extra dex page
;===============================
	; Seen number
	hlcoord 14, 2 ; was 16
;	hlcoord 15, 3 ; was 16
;===============================
	lb bc, 1, 3
	call PrintNumber ; print number of seen pokemon
	ld hl, wPokedexOwned
	ld b, wPokedexOwnedEnd - wPokedexOwned
	call CountSetBits
	ld de, wNumSetBits
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;===============================
; Adding Pokedex extra dex page
;===============================
	; Owned number
	hlcoord 14, 5  ; was 16	
;	hlcoord 15, 6  ; was 16	
;===============================
	lb bc, 1, 3
	call PrintNumber ; print number of owned pokemon	
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;===============================
; Adding Pokedex extra dex page
;===============================
	; SEEN
	hlcoord 14, 1  ; was 16
;	hlcoord 15, 2  ; was 16
;===============================
	ld de, PokedexSeenText
	call PlaceString
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;===============================
; Adding Pokedex extra dex page
;===============================
	; OWN
	hlcoord 14, 4  ; was 16
;	hlcoord 15, 5  ; was 16
;===============================
	ld de, PokedexOwnText
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;	call PlaceString
;	hlcoord 1, 1
;	ld de, PokedexContentsText

	call PlaceString
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;===============================
; Adding Pokedex extra dex page
;===============================
	; Menu text list
	hlcoord 14, 8  ; was 16
;	hlcoord 15, 10  ; was 16
;===============================

	ld de, PokedexMenuItemsText
	call PlaceString
; find the highest pokedex number among the pokemon the player has seen
	ld hl, wPokedexSeenEnd - 1
	ld b, (wPokedexSeenEnd - wPokedexSeen) * 8 + 1
.maxSeenPokemonLoop
	ld a, [hld]
	ld c, 8
.maxSeenPokemonInnerLoop
	dec b
	sla a
	jr c, .storeMaxSeenPokemon
	dec c
	jr nz, .maxSeenPokemonInnerLoop
	jr .maxSeenPokemonLoop

.storeMaxSeenPokemon
	ld a, b
;===================================
; Adding Max Seen PKMN Debug Glitch	
;===================================
IF DEF(_DEBUG)
    cp NUM_POKEMON
    jr c, .storeValue
    ld a, NUM_POKEMON
.storeValue
ENDC
;===================================
	
	ld [wDexMaxSeenMon], a
.loop
	xor a
	ldh [hAutoBGTransferEnabled], a
	hlcoord 2, 2  ; was 4
	lb bc, 14, 10
	call ClearScreenArea
	hlcoord 1, 3
	ld a, [wListScrollOffset]
	ld [wd11e], a
	ld d, 7
	ld a, [wDexMaxSeenMon]
	cp 7
	jr nc, .printPokemonLoop
	ld d, a
	dec a
	ld [wMaxMenuItem], a
; loop to print pokemon pokedex numbers and names
; if the player has owned the pokemon, it puts a pokeball beside the name
.printPokemonLoop
	ld a, [wd11e]
	inc a
	ld [wd11e], a
	push af
	push de
	push hl
	ld de, -SCREEN_WIDTH
	add hl, de
	ld de, wd11e
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber ; print the pokedex number
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;	ld de, SCREEN_WIDTH
;	add hl, de
;	dec hl
	push hl
	ld hl, wPokedexOwned
	call IsPokemonBitSet
	pop hl
	ld a, " "
	jr z, .writeTile
	ld a, $72 ; pokeball tile
.writeTile
	ld [hl], a ; put a pokeball next to pokemon that the player has owned
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
	ld de, SCREEN_WIDTH - 2
	add hl, de
	
	push hl
	ld hl, wPokedexSeen
	call IsPokemonBitSet
	jr nz, .getPokemonName ; if the player has seen the pokemon
	ld de, .dashedLine ; print a dashed line in place of the name if the player hasn't seen the pokemon
	jr .skipGettingName
.dashedLine ; for unseen pokemon in the list
	db "----------@"
.getPokemonName
	call PokedexToIndex
	call GetMonName
.skipGettingName
	pop hl

;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;	inc hl

	call PlaceString
	pop hl
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	pop de
	pop af
	ld [wd11e], a
	dec d
	jr nz, .printPokemonLoop
	ld a, 01
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	call GBPalNormal
	call HandleMenuInput
	bit 1, a ; was the B button pressed?
	jp nz, .buttonBPressed
.checkIfUpPressed
	bit 6, a ; was Up pressed?
	jr z, .checkIfDownPressed
.upPressed ; scroll up one row
	ld a, [wListScrollOffset]
	and a
	jp z, .loop
	dec a
	ld [wListScrollOffset], a
	jp .loop
.checkIfDownPressed
	bit 7, a ; was Down pressed?
	jr z, .checkIfRightPressed
.downPressed ; scroll down one row
	ld a, [wDexMaxSeenMon]
	cp 7
	jp c, .loop ; can't if the list is shorter than 7
	sub 7
	ld b, a
	ld a, [wListScrollOffset]
	cp b
	jp z, .loop
	inc a
	ld [wListScrollOffset], a
	jp .loop
.checkIfRightPressed
	bit 4, a ; was Right pressed?
	jr z, .checkIfLeftPressed
.rightPressed ; scroll down 7 rows
	ld a, [wDexMaxSeenMon]
	cp 7
	jp c, .loop ; can't if the list is shorter than 7
	sub 6
	ld b, a
	ld a, [wListScrollOffset]
	add 7
	ld [wListScrollOffset], a
	cp b
	jp c, .loop
	dec b
	ld a, b
	ld [wListScrollOffset], a
	jp .loop
.checkIfLeftPressed ; scroll up 7 rows
	bit 5, a ; was Left pressed?
	jr z, .buttonAPressed
.leftPressed
	ld a, [wListScrollOffset]
	sub 7
	ld [wListScrollOffset], a
	jp nc, .loop
	xor a
	ld [wListScrollOffset], a
	jp .loop
.buttonAPressed
	scf
	ret
.buttonBPressed
	and a
	ret

;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
DrawPokedexBox:
	push hl
	ld a, $62 ; top left corner
	ld [hli], a
	ld d, $63 ; top edge
	call .FillRow
	ld a, $64 ; top right corner
	ld [hl], a
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
.loop
	push hl
	ld a, $65 ; left edge
	ld [hli], a
	ld e, c ; width
.skip_loop
	ld a, e
	and a
	jr z, .skipped_row
	ld a, d
	inc hl
	dec e
	jr .skip_loop
.skipped_row
	ld a, $66 ; right edge
	ld [hl], a
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	dec b ; height
	jr nz, .loop
	ld a, $67 ; bottom left corner
	ld [hli], a
	ld d, $68 ; bottom edge
	call .FillRow
	ld a, $69 ; bottom right corner
	ld [hl], a
	ret

.FillRow:
	ld e, c ; width
.row_loop
	ld a, e
	and a
	ret z
	ld a, d
	ld [hli], a
	dec e
	jr .row_loop

;DrawPokedexVerticalLine:
;	ld c, 9 ; height of line
;	ld de, SCREEN_WIDTH
;	ld a, $71 ; vertical line tile
;.loop
;	ld [hl], a
;	add hl, de
;	xor 1 ; toggle between vertical line tile and box tile
;	dec c
;	jr nz, .loop
;	ret

PokedexSeenText:
	db "SEEN@"

PokedexOwnText:
	db "OWN@"

;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;PokedexContentsText:
;	db "CONTENTS@"

PokedexMenuItemsText:
	db   "DATA"
;===============================
; Adding Pokedex extra dex page
;===============================
	next "EXTRA"
;===============================
	next "CRY"
	next "AREA"
	next "QUIT@"

; tests if a pokemon's bit is set in the seen or owned pokemon bit fields
; INPUT:
; [wd11e] = pokedex number
; hl = address of bit field
IsPokemonBitSet:
	ld a, [wd11e]
	dec a
	ld c, a
	ld b, FLAG_TEST
	predef FlagActionPredef
	ld a, c
	and a
	ret

; function to display pokedex data from outside the pokedex
ShowPokedexData:
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	call UpdateSprites
	callfar LoadPokedexTilePatterns ; load pokedex tiles

; function to display pokedex data from inside the pokedex
ShowPokedexDataInternal:
	ld hl, wd72c
	set 1, [hl]
	ld a, $33 ; 3/7 volume
	ldh [rNR50], a
	call GBPalWhiteOut ; zero all palettes
	call ClearScreen
	ld a, [wd11e] ; pokemon ID
	ld [wcf91], a
	push af
	ld b, SET_PAL_POKEDEX
	call RunPaletteCommand
	pop af
	ld [wd11e], a
	ldh a, [hTileAnimations]
	push af
	xor a
	ldh [hTileAnimations], a

;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
	coord hl, 0, 0
	lb bc, SCREEN_HEIGHT - 2, SCREEN_WIDTH - 2
	call DrawPokedexBox

	coord hl, 9, 6
	ld de, HeightWeightText
	call PlaceString

;	hlcoord 0, 0
;	ld de, 1
;	lb bc, $64, SCREEN_WIDTH
;	call DrawTileLine ; draw top border

;	hlcoord 0, 17
;	ld b, $6f
;	call DrawTileLine ; draw bottom border

;	hlcoord 0, 1
;	ld de, 20
;	lb bc, $66, $10
;	call DrawTileLine ; draw left border

;	hlcoord 19, 1
;	ld b, $67
;	call DrawTileLine ; draw right border

;	ld a, $63 ; upper left corner tile
;	ldcoord_a 0, 0
;	ld a, $65 ; upper right corner tile
;	ldcoord_a 19, 0
;	ld a, $6c ; lower left corner tile
;	ldcoord_a 0, 17
;	ld a, $6e ; lower right corner tile
;	ldcoord_a 19, 17

;	hlcoord 0, 9
;	ld de, PokedexDataDividerLine
;	call PlaceString ; draw horizontal divider line

;	hlcoord 9, 6
;	ld de, HeightWeightText
;	call PlaceString

	call GetMonName
	hlcoord 9, 2
	call PlaceString

	ld hl, PokedexEntryPointers
	ld a, [wd11e]
	dec a
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl] ; de = address of pokedex entry

	hlcoord 9, 4
	call PlaceString ; print species name

	ld h, b
	ld l, c
	push de
	ld a, [wd11e]
	push af
	call IndexToPokedex

	hlcoord 2, 8
	ld a, "№"
	ld [hli], a
	ld a, "."
	ld [hli], a
	ld de, wd11e
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber ; print pokedex number

	ld hl, wPokedexOwned
	call IsPokemonBitSet
	pop af
	ld [wd11e], a
	ld a, [wcf91]
	ld [wd0b5], a
	pop de

	push af
	push bc
	push de
	push hl

	call Delay3
	call GBPalNormal
	call GetMonHeader ; load pokemon picture location
	hlcoord 1, 1
	call LoadFlippedFrontSpriteByMonIndex ; draw pokemon picture
	ld a, [wcf91]
	call PlayCry ; play pokemon cry

	pop hl
	pop de
	pop bc
	pop af

	ld a, c
	and a
	jp z, .waitForButtonPress ; if the pokemon has not been owned, don't print the height, weight, or description
	
;====================================
; Adding Unowned skip desciption fix
;====================================	
	; Skip description for external Pokedex display.
	ld a, [wUnusedCD37]
	and a
	jr nz, .waitForButtonPress
;====================================
	
	inc de ; de = address of feet (height)
	ld a, [de] ; reads feet, but a is overwritten without being used
	hlcoord 12, 6
	lb bc, 1, 2
	call PrintNumber ; print feet (height)
	ld a, "′"
	ld [hl], a
	inc de
	inc de ; de = address of inches (height)
	hlcoord 15, 6
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber ; print inches (height)
	ld a, "″"
	ld [hl], a
; now print the weight (note that weight is stored in tenths of pounds internally)
	inc de
	inc de
	inc de ; de = address of upper byte of weight
	push de
; put weight in big-endian order at hDexWeight
	ld hl, hDexWeight
	ld a, [hl] ; save existing value of [hDexWeight]
	push af
	ld a, [de] ; a = upper byte of weight
	ld [hli], a ; store upper byte of weight in [hDexWeight]
	ld a, [hl] ; save existing value of [hDexWeight + 1]
	push af
	dec de
	ld a, [de] ; a = lower byte of weight
	ld [hl], a ; store lower byte of weight in [hDexWeight + 1]
	ld de, hDexWeight
	hlcoord 11, 8
	lb bc, 2, 5 ; 2 bytes, 5 digits
	call PrintNumber ; print weight
	hlcoord 14, 8
	ldh a, [hDexWeight + 1]
	sub 10
	ldh a, [hDexWeight]
	sbc 0
	jr nc, .next
	ld [hl], "0" ; if the weight is less than 10, put a 0 before the decimal point
.next
	inc hl
	ld a, [hli]
	ld [hld], a ; make space for the decimal point by moving the last digit forward one tile
	ld [hl], "." ; decimal point tile
	pop af
	ldh [hDexWeight + 1], a ; restore original value of [hDexWeight + 1]
	pop af
	ldh [hDexWeight], a ; restore original value of [hDexWeight]
	pop hl

	inc hl ; hl = address of pokedex description text
	bccoord 1, 11

;====================================
; Adding Expand Dex Entries 3rd page
;====================================
;	ld a, %10
	ld a, %11
;====================================
	ldh [hClearLetterPrintingDelayFlags], a
	call TextCommandProcessor ; print pokedex description text
	xor a
	ldh [hClearLetterPrintingDelayFlags], a

.waitForButtonPress
	call JoypadLowSensitivity
	ldh a, [hJoy5]
	and A_BUTTON | B_BUTTON
	jr z, .waitForButtonPress

	pop af
	ldh [hTileAnimations], a
	call GBPalWhiteOut
	call ClearScreen
	call RunDefaultPaletteCommand
	call LoadTextBoxTilePatterns
	call GBPalNormal
	ld hl, wd72c
	res 1, [hl]
	ld a, $77 ; max volume
	ldh [rNR50], a
	ret

;========================================
; Adding Pokedex EXTRA 
; Page 0 = Base Stats
; Page 1 = Evolutions
; Page 2 = Level-Up Moves
;========================================
ShowPokedexExtra:
	call GBPalWhiteOut
	call ClearScreen
	call UpdateSprites
	callfar LoadPokedexTilePatterns

	coord hl, 0, 0
	lb bc, SCREEN_HEIGHT - 2, SCREEN_WIDTH - 2
	call DrawPokedexBox

	xor a
	push af

;========================================
; PAGE DISPATCH
;========================================
.drawPage:
	pop af
	push af
	cp 1
	jp z, .evolutionPage
	cp 2
	jp z, .movesPage
	jr .baseStatsPage

;========================================
; BASE STATS PAGE
;========================================
.baseStatsPage:
	; Get current Pokémon's base stats
	ld a, [wd11e]
	ld [wd0b5], a
	call GetMonHeader

	;--------------------------------
	; BASE STATS title
	;--------------------------------
	hlcoord 5, 1
	ld de, PokedexBaseStatsLabel
	call PlaceString

	;--------------------------------
	; HP
	;--------------------------------
	hlcoord 2, 4
	ld de, PokedexHPLabel
	call PlaceString

	hlcoord 10, 4
	ld de, wMonHBaseHP
	lb bc, 1, 3
	call PrintNumber

	;--------------------------------
	; ATTACK
	;--------------------------------
	hlcoord 2, 5
	ld de, PokedexAttackLabel
	call PlaceString

	hlcoord 10, 5
	ld de, wMonHBaseAttack
	lb bc, 1, 3
	call PrintNumber

	;--------------------------------
	; DEFENSE
	;--------------------------------
	hlcoord 2, 6
	ld de, PokedexDefenseLabel
	call PlaceString

	hlcoord 10, 6
	ld de, wMonHBaseDefense
	lb bc, 1, 3
	call PrintNumber

	;--------------------------------
	; SPEED
	;--------------------------------
	hlcoord 2, 7
	ld de, PokedexSpeedLabel
	call PlaceString

	hlcoord 10, 7
	ld de, wMonHBaseSpeed
	lb bc, 1, 3
	call PrintNumber

	;--------------------------------
	; SPECIAL
	;--------------------------------
	hlcoord 2, 8
	ld de, PokedexSpecialLabel
	call PlaceString

	hlcoord 10, 8
	ld de, wMonHBaseSpecial
	lb bc, 1, 3
	call PrintNumber

	;--------------------------------
	; TOTAL
	;--------------------------------
	hlcoord 2, 11
	ld de, PokedexTotalLabel
	call PlaceString

	ld a, [wMonHBaseHP]
	ld l, a
	ld h, 0

	ld a, [wMonHBaseAttack]
	ld e, a
	ld d, 0
	add hl, de

	ld a, [wMonHBaseDefense]
	ld e, a
	ld d, 0
	add hl, de

	ld a, [wMonHBaseSpeed]
	ld e, a
	ld d, 0
	add hl, de

	ld a, [wMonHBaseSpecial]
	ld e, a
	ld d, 0
	add hl, de

	ld a, h
	ld [hDexWeight], a
	ld a, l
	ld [hDexWeight + 1], a

	hlcoord 10, 11
	ld de, hDexWeight
	lb bc, 2, 3
	call PrintNumber

	;--------------------------------
	; TYPE
	;--------------------------------
	hlcoord 2, 13
	ld de, PokedexTypeLabel
	call PlaceString

	hlcoord 8, 13
	predef PrintMonType

	;--------------------------------
	; Navigation
	;--------------------------------
	hlcoord 2, 16
	ld de, PokedexExtraNavigationText
	call PlaceString

	jp .wait

;========================================
; EVOLUTION PAGE
;========================================
.evolutionPage:
	;--------------------------------
	; Preserve current Pokemon ID
	;--------------------------------
	ld a, [wd11e]
	push af

	;--------------------------------
	; Preserve wMoveNum
	;--------------------------------
	ld a, [wMoveNum]
	push af

	; First evolution row = 4
	ld a, 4
	ld [wMoveNum], a

	;--------------------------------
	; Get evolution data pointer
	; wd11e = INTERNAL species ID
	;--------------------------------
	ld a, [wd11e]
	dec a
	ld b, 0
	ld hl, EvosMovesPointerTable
	add a
	rl b
	ld c, a
	add hl, bc

	;--------------------------------
	; Copy pointer into wMovesString
	; IMPORTANT:
	; wEvosMoves overlaps wcd6d,
	; which GetName uses.
	;--------------------------------
	ld de, wMovesString
	ld a, BANK(EvosMovesPointerTable)
	ld bc, 2
	call FarCopyData

	;--------------------------------
	; Read actual data pointer
	;--------------------------------
	ld hl, wMovesString
	ld a, [hli]
	ld h, [hl]
	ld l, a

	;--------------------------------
	; Copy evolution/move data
	;--------------------------------
	ld de, wMovesString
	ld a, BANK(EvosMovesPointerTable)
	ld bc, wEvosMoves.end - wEvosMoves
	call FarCopyData

	;--------------------------------
	; Draw title
	;--------------------------------
	hlcoord 5, 1
	ld de, PokedexEvolutionLabel
	call PlaceString

	;--------------------------------
	; Start reading evolution data
	;--------------------------------
	ld hl, wMovesString

;========================================
; EVOLUTION LOOP
;========================================
.nextEvolution:
	ld a, [hli]

	; 0 = end of evolution list
	and a
	jp z, .checkNoEvolutions

	cp EV_LEVEL
	jp z, .levelEvolution

	cp EV_ITEM
	jp z, .itemEvolution

	cp EV_TRADE
	jp z, .tradeEvolution

	cp EV_MAP
	jp z, .mapEvolution

	cp EV_MOVE
	jp z, .moveEvolution

	cp EV_NIGHT
	jp z, .nightEvolution

	cp EV_DAY
	jp z, .dayEvolution

	; Unknown/unhandled evolution type
	jp .evolutionDone


;========================================
; NO EVOLUTIONS
;========================================
.checkNoEvolutions:
	ld a, [wMoveNum]
	cp 4
	jp nz, .evolutionDone

	hlcoord 2, 4
	ld de, PokedexNoneText
	call PlaceString
	jp .evolutionDone


;========================================
; LEVEL EVOLUTION
;========================================
.levelEvolution:
	ld a, [hli]
	ld [hDexWeight + 1], a

	xor a
	ld [hDexWeight], a

	; Save pointer to target species
	ld a, [hl]
	ld [wd0b5], a
	push hl

	;--------------------------------
	; Print "LV"
	;--------------------------------
	call .getTileOffset
	ld de, PokedexLevelLabel
	call PlaceString

	;--------------------------------
	; Print level
	;--------------------------------
	call .getTileOffset
	ld bc, 3
	add hl, bc
	ld de, hDexWeight
	lb bc, 2, 2
	call PrintNumber

	jp .printSpeciesAndAdvance


;========================================
; ITEM EVOLUTION
;========================================
.itemEvolution:
	; Skip item
	ld a, [hli]
	ld [wd0b5], a

	; Skip level
	inc hl

	; HL = evolved species
	ld a, [hl]
	ld [wd0b5], a

	; Save evolution-data pointer
	push hl

	;--------------------------------
	; Get evolved Pokemon name
	;--------------------------------
	ld a, [wd11e]
	push af

	ld a, 1
	ld [wNameListType], a
	call GetName

	pop af
	ld [wd11e], a

	;--------------------------------
	; Print "STONE"
	;--------------------------------
	call .getTileOffset
	ld de, PokedexStoneText
	call PlaceString

	;--------------------------------
	; Print arrow
	;--------------------------------
	call .getTileOffset
	ld bc, 6
	add hl, bc
	ld de, PokedexEvolutionArrowText
	call PlaceString

	;--------------------------------
	; Print evolved Pokemon
	;--------------------------------
	call .getTileOffset
	ld bc, 8
	add hl, bc
	ld de, wcd6d
	call PlaceString

	;--------------------------------
	; Restore evolution-data pointer
	;--------------------------------
	pop hl

	; Move past target species
	inc hl

	;--------------------------------
	; Next row
	;--------------------------------
	ld a, [wMoveNum]
	inc a
	ld [wMoveNum], a

	cp 15
	jp nc, .evolutionDone

	jp .nextEvolution


;========================================
; TRADE EVOLUTION
;========================================
.tradeEvolution:
	; Skip level
	inc hl

	; HL = evolved species
	ld a, [hl]
	ld [wd0b5], a

	; Save evolution-data pointer
	push hl

	;--------------------------------
	; Get evolved Pokemon name
	;--------------------------------
	ld a, [wd11e]
	push af

	ld a, 1
	ld [wNameListType], a
	call GetName

	pop af
	ld [wd11e], a

	;--------------------------------
	; Print "TRADE"
	;--------------------------------
	call .getTileOffset
	ld de, PokedexTradeText
	call PlaceString

	;--------------------------------
	; Print arrow
	;--------------------------------
	call .getTileOffset
	ld bc, 6
	add hl, bc
	ld de, PokedexEvolutionArrowText
	call PlaceString

	;--------------------------------
	; Print evolved Pokemon
	;--------------------------------
	call .getTileOffset
	ld bc, 8
	add hl, bc
	ld de, wcd6d
	call PlaceString

	;--------------------------------
	; Restore evolution-data pointer
	;--------------------------------
	pop hl

	; Move past target species
	inc hl

	;--------------------------------
	; Next row
	;--------------------------------
	ld a, [wMoveNum]
	inc a
	ld [wMoveNum], a

	cp 15
	jp nc, .evolutionDone

	jp .nextEvolution

;========================================
; MAP EVOLUTION
;========================================
.mapEvolution:
	; Skip map parameter
	inc hl
	inc hl
	
	; HL = evolved species
	ld a, [hl]
	ld [wd0b5], a

	; Save evolution-data pointer
	push hl

	; Get evolved Pokemon name
	ld a, [wd11e]
	push af

	ld a, 1
	ld [wNameListType], a
	call GetName

	pop af
	ld [wd11e], a

	; Print MAP
	call .getTileOffset
	ld de, PokedexMapText
	call PlaceString

	; Print arrow
	call .getTileOffset
	ld bc, 6
	add hl, bc
	ld de, PokedexEvolutionArrowText
	call PlaceString

	; Print evolved Pokemon
	call .getTileOffset
	ld bc, 8
	add hl, bc
	ld de, wcd6d
	call PlaceString

	pop hl
	inc hl

	; Next row
	ld a, [wMoveNum]
	inc a
	ld [wMoveNum], a

	cp 15
	jp nc, .evolutionDone

	jp .nextEvolution

;========================================
; MOVE EVOLUTION
;========================================
.moveEvolution:
	; Skip move parameter
	inc hl

	; HL = evolved species
	ld a, [hl]
	ld [wd0b5], a

	; Save evolution-data pointer
	push hl

	; Get evolved Pokemon name
	ld a, [wd11e]
	push af

	ld a, 1
	ld [wNameListType], a
	call GetName

	pop af
	ld [wd11e], a

	; Print MOVE
	call .getTileOffset
	ld de, PokedexMoveText
	call PlaceString

	; Print arrow
	call .getTileOffset
	ld bc, 6
	add hl, bc
	ld de, PokedexEvolutionArrowText
	call PlaceString

	; Print evolved Pokemon
	call .getTileOffset
	ld bc, 8
	add hl, bc
	ld de, wcd6d
	call PlaceString

	pop hl
	inc hl

	; Next row
	ld a, [wMoveNum]
	inc a
	ld [wMoveNum], a

	cp 15
	jp nc, .evolutionDone

	jp .nextEvolution


;========================================
; NIGHT EVOLUTION
;========================================
.nightEvolution:
	; Skip level parameter
	inc hl

	; HL = evolved species
	ld a, [hl]
	ld [wd0b5], a

	; Save evolution-data pointer
	push hl

	; Get evolved Pokemon name
	ld a, [wd11e]
	push af

	ld a, 1
	ld [wNameListType], a
	call GetName

	pop af
	ld [wd11e], a

	; Print NIGHT
	call .getTileOffset
	ld de, PokedexNightText
	call PlaceString

	; Print arrow
	call .getTileOffset
	ld bc, 6
	add hl, bc
	ld de, PokedexEvolutionArrowText
	call PlaceString

	; Print evolved Pokemon
	call .getTileOffset
	ld bc, 8
	add hl, bc
	ld de, wcd6d
	call PlaceString

	pop hl
	inc hl

	; Next row
	ld a, [wMoveNum]
	inc a
	ld [wMoveNum], a

	cp 15
	jp nc, .evolutionDone

	jp .nextEvolution


;========================================
; DAY EVOLUTION
;========================================
.dayEvolution:
	; Skip level parameter
	inc hl

	; HL = evolved species
	ld a, [hl]
	ld [wd0b5], a

	; Save evolution-data pointer
	push hl

	; Get evolved Pokemon name
	ld a, [wd11e]
	push af

	ld a, 1
	ld [wNameListType], a
	call GetName

	pop af
	ld [wd11e], a

	; Print DAY
	call .getTileOffset
	ld de, PokedexDayText
	call PlaceString

	; Print arrow
	call .getTileOffset
	ld bc, 6
	add hl, bc
	ld de, PokedexEvolutionArrowText
	call PlaceString

	; Print evolved Pokemon
	call .getTileOffset
	ld bc, 8
	add hl, bc
	ld de, wcd6d
	call PlaceString

	pop hl
	inc hl

	; Next row
	ld a, [wMoveNum]
	inc a
	ld [wMoveNum], a

	cp 15
	jp nc, .evolutionDone

	jp .nextEvolution

;========================================
; SHARED LEVEL EVOLUTION PRINT
;========================================
.printSpeciesAndAdvance:
	;--------------------------------
	; Get evolved Pokemon name
	;--------------------------------
	ld a, [wd0b5]
	ld [wd11e], a

	ld a, 1
	ld [wNameListType], a
	call GetName

	;--------------------------------
	; Print arrow
	;--------------------------------
	call .getTileOffset
	ld bc, 6
	add hl, bc
	ld de, PokedexEvolutionArrowText
	call PlaceString

	;--------------------------------
	; Print evolved Pokemon
	;--------------------------------
	call .getTileOffset
	ld bc, 8
	add hl, bc
	ld de, wcd6d
	call PlaceString

	;--------------------------------
	; Restore evolution-data pointer
	;--------------------------------
	pop hl

	; Move past target species
	inc hl

	;--------------------------------
	; Next row
	;--------------------------------
	ld a, [wMoveNum]
	inc a
	ld [wMoveNum], a

	cp 15
	jp nc, .evolutionDone

	jp .nextEvolution

;========================================
; GET ROW POSITION
;========================================
.getTileOffset:
	ld a, [wMoveNum]
	sub 4
	ld bc, SCREEN_WIDTH
	hlcoord 1, 4
	jp AddNTimes

;========================================
; EVOLUTION DONE
;========================================
.evolutionDone:
	pop af
	ld [wMoveNum], a

	pop af
	ld [wd11e], a

	hlcoord 2, 16
	ld de, PokedexEvolutionNavigationText
	call PlaceString

	jp .wait

;========================================
; LEVEL-UP MOVES PAGE
;========================================
.movesPage: 
	;--------------------------------
	; Preserve current Pokemon ID
	;--------------------------------
	ld a, [wd11e]
	push af

	;--------------------------------
	; Get evolution/move data pointer
	; wd11e = INTERNAL species ID
	;--------------------------------
	ld a, [wd11e]
	dec a
	ld b, 0
	ld hl, EvosMovesPointerTable
	add a
	rl b
	ld c, a
	add hl, bc

	;--------------------------------
	; Copy pointer into wMovesString
	;--------------------------------
	ld de, wMovesString
	ld a, BANK(EvosMovesPointerTable)
	ld bc, 2
	call FarCopyData

	;--------------------------------
	; Read actual data pointer
	;--------------------------------
	ld hl, wMovesString
	ld a, [hli]
	ld h, [hl]
	ld l, a

	;--------------------------------
	; Copy evolution/move data
	;--------------------------------
	ld de, wMovesString
	ld a, BANK(EvosMovesPointerTable)
	ld bc, 56
	call FarCopyData

	;--------------------------------
	; LEVEL-UP MOVES title
	;--------------------------------
	hlcoord 3, 1
	ld de, PokedexLevelMovesLabel
	call PlaceString

	;--------------------------------
	; Move table headers
	;--------------------------------
	hlcoord 1, 3
	ld de, PokedexMovesHeaderText
	call PlaceString

	;--------------------------------
	; Start of copied data
	;--------------------------------
	ld hl, wMovesString

;========================================
; SKIP EVOLUTION DATA
;========================================
.skipEvolutions:
	ld a, [hli]
	and a
	jr z, .gotMoves

	;--------------------------------
	; EV_LEVEL, level, species
	;--------------------------------
	cp EV_LEVEL
	jr z, .skipTwo

	;--------------------------------
	; EV_ITEM, item, parameter, species
	;--------------------------------
	cp EV_ITEM
	jr z, .skipThree

	;--------------------------------
	; EV_TRADE, parameter, species
	;--------------------------------
	cp EV_TRADE
	jr z, .skipTwo

	;--------------------------------
	; EV_MAP, parameter, species
	;--------------------------------
	cp EV_MAP
	jr z, .skipThree

	;--------------------------------
	; EV_MOVE, parameter, species
	;--------------------------------
	cp EV_MOVE
	jr z, .skipTwo

	;--------------------------------
	; EV_NIGHT, parameter, species
	;--------------------------------
	cp EV_NIGHT
	jr z, .skipTwo

	;--------------------------------
	; EV_DAY, parameter, species
	;--------------------------------
	cp EV_DAY
	jr z, .skipTwo

	;--------------------------------
	; EVOLUTION_MOVE, move
	;--------------------------------
	cp EVOLUTION_MOVE
	jr z, .skipOne

	;--------------------------------
	; Unknown value
	; Assume this is the first
	; level-up move.
	;--------------------------------
	jr .gotMoves

.skipOne:
	inc hl
	jr .skipEvolutions

.skipTwo:
	inc hl
	inc hl
	jr .skipEvolutions

.skipThree:
	inc hl
	inc hl
	inc hl
	jr .skipEvolutions

;========================================
; FIRST MOVE
;========================================
.gotMoves:
	ld a, [hl]
	and a
	jp z, .noMoves

	;--------------------------------
	; Reset row counter
	;--------------------------------
	xor a
	ld [wMoveNum], a

;========================================
; MOVE LOOP
;========================================
.printMove:
	;--------------------------------
	; Read level
	;--------------------------------
	ld a, [hli]
	and a
	jp z, .movesDone

	;--------------------------------
	; EVOLUTION_MOVE entries
	; These have no level.
	;--------------------------------
	cp EVOLUTION_MOVE
;	jr z, .skipEvolutionMove
	jr z, .printEvolutionMove

	;--------------------------------
	; Store level as 00xx
	;--------------------------------
	ld [hDexWeight + 1], a
	xor a
	ld [hDexWeight], a

	;--------------------------------
	; Read move ID
	; HL = next move level
	;--------------------------------
	ld a, [hli]
	ld [wd0b5], a

	;--------------------------------
	; Preserve next move pointer
	;--------------------------------
	push hl

	;--------------------------------
	; Preserve Pokemon ID
	; GetName changes wd11e
	;--------------------------------
	ld a, [wd11e]
	push af

	;--------------------------------
	; Get move name
	;--------------------------------
	ld a, BANK(MoveNames)
	ld [wPredefBank], a
	ld a, MOVE_NAME
	ld [wNameListType], a
	call GetName

	;--------------------------------
	; Restore Pokemon ID
	;--------------------------------
	pop af
	ld [wd11e], a

	;--------------------------------
	; Print LV
	;--------------------------------
;	call .getMoveRow
;	ld de, PokedexLevelLabel
;	call PlaceString

	;--------------------------------
	; Print level number
	;--------------------------------
	call .getMoveRow
	ld de, 0
	add hl, de
	ld de, hDexWeight
	lb bc, 2, 2
	call PrintNumber

	;--------------------------------
	; Print move name
	;--------------------------------
	call .getMoveRow
	ld de, 4
	add hl, de
	ld de, wcd6d
	call PlaceString

	;--------------------------------
	; Restore next move pointer
	;--------------------------------
	pop hl

	;--------------------------------
	; Advance row
	;--------------------------------
	ld a, [wMoveNum]
	inc a
	ld [wMoveNum], a

	; Maximum 12 rows
	cp 12
	jr nc, .movesDone

	jr .printMove

;====================================
; EVOLUTION_MOVE entries
;====================================
.printEvolutionMove:
	; HL = move ID
	ld a, [hli]
	ld [wd0b5], a

	push hl

	; Preserve Pokemon ID
	ld a, [wd11e]
	push af

	ld a, BANK(MoveNames)
	ld [wPredefBank], a
	ld a, MOVE_NAME
	ld [wNameListType], a
	call GetName

	pop af
	ld [wd11e], a

	; Print --
	call .getMoveRow
	ld de, PokedexNoLevelText
	call PlaceString

	; Print move name
	call .getMoveRow
	ld de, 4
	add hl, de
	ld de, wcd6d
	call PlaceString

	pop hl

	ld a, [wMoveNum]
	inc a
	ld [wMoveNum], a

	cp 12
	jr nc, .movesDone

	jp .printMove

;========================================
; SKIP EVOLUTION MOVE
;========================================
.skipEvolutionMove:
	; HL = move ID
	inc hl
	jp .printMove

;========================================
; GET MOVE ROW
;
; wMoveNum = 0 -> row 4
; wMoveNum = 1 -> row 5
; etc.
;========================================
.getMoveRow:
	push bc
	ld a, [wMoveNum]
	ld bc, SCREEN_WIDTH
	hlcoord 1, 4
	call AddNTimes
	pop bc
	ret

;========================================
; NO MOVES
;========================================
.noMoves:
	hlcoord 2, 4
	ld de, PokedexNoneText
	call PlaceString

;========================================
; MOVE LIST DONE
;========================================
.movesDone:
	;--------------------------------
	; Restore Pokemon ID
	;--------------------------------
	pop af
	ld [wd11e], a

	;--------------------------------
	; Navigation
	;--------------------------------
	hlcoord 2, 16
	ld de, PokedexMovesNavigationText
	call PlaceString

	jp .wait

;========================================
; INPUT
;========================================
.wait:
	call GBPalNormal

.extraWait:
	call JoypadLowSensitivity
	call PokedexExtraHandler
	jr c, .exit

	and a
	jr z, .extraWait

	cp 1
	jr z, .left

	;--------------------------------
	; RIGHT
	;--------------------------------
	pop af
	inc a
	cp 3
	jr c, .rightStore
	xor a

.rightStore:
	push af
	jp .clearAndDraw

;----------------------------------------
; LEFT
;----------------------------------------
.left:
	pop af
	and a
	jr nz, .leftNormal
	ld a, 2
	jr .leftStore

.leftNormal:
	dec a

.leftStore:
	push af

;========================================
; CLEAR AND REDRAW
;========================================
.clearAndDraw:
	call ClearPokedexExtraInterior
	jp .drawPage

;========================================
; EXIT
;========================================
.exit:
	pop af
	call GBPalWhiteOut
	call ClearScreen
	call RunDefaultPaletteCommand
	call LoadTextBoxTilePatterns
	call GBPalNormal
	ret
;========================================
; CLEAR POKÉDEX EXTRA INTERIOR
;========================================
ClearPokedexExtraInterior:
	hlcoord 1, 1
	ld b, SCREEN_HEIGHT - 4

.clearRow:
	ld c, SCREEN_WIDTH - 2
	ld a, " "

.clearColumn:
	ld [hli], a
	dec c
	jr nz, .clearColumn

	ld de, 2
	add hl, de
	dec b
	jr nz, .clearRow
	ret

;========================================
; POKÉDEX EXTRA INPUT HANDLER
;========================================
PokedexExtraHandler:
	ldh a, [hJoy5]

	bit BIT_B_BUTTON, a
	jr nz, .exit

	bit BIT_A_BUTTON, a
	jr nz, .exit

	bit BIT_D_LEFT, a
	jr nz, .left

	bit BIT_D_RIGHT, a
	jr nz, .right

	xor a
	ret

.left:
	ld a, 1
	ret

.right:
	ld a, 2
	ret

.exit:
	scf
	ret

;========================================
; POKÉDEX EXTRA TEXT
;========================================
PokedexEvolutionLabel:
	db "EVOLUTIONS@"

PokedexLevelMovesLabel:
	db "LEVEL-UP MOVES@"

PokedexMovesHeaderText:
	db "LV  MOVE LIST@"
	
PokedexNoLevelText:
	db "--@"
	
PokedexLevelLabel: 
	db "LV@"

PokedexTradeText:
	db "TRADE@"

PokedexStoneText:
	db "STONE@"
	
PokedexMapText:
	db "MAP@"

PokedexMoveText:
	db "MOVE@"
	
PokedexDayText:
	db "DAY@"

PokedexNightText:
	db "NIGHT@"	

PokedexNoneText:
	db "NONE@"

PokedexEvolutionArrowText:
	db "▷@"

PokedexExtraNavigationText:
	db "◀ MOVES    EVO ▶@"

PokedexEvolutionNavigationText:
	db "◀ STATS  MOVES ▶@"

PokedexMovesNavigationText:
	db "◀ EVO    STATS ▶@"
;========================================

HeightWeightText:
	db   "HT  ?′??″"
	next "WT   ???lb@"

; XXX does anything point to this?
;PokeText:
;	db "#@"

;========================================
; Adding Pokedex EXTRA - STAT LABELS
;========================================
PokedexBaseStatsLabel:
	db "BASE STATS@"
	
PokedexTypeLabel:
	db "TYPE@"

PokedexHPLabel:
	db "HP@"

PokedexAttackLabel:
	db "ATTACK@"

PokedexDefenseLabel:
	db "DEFENSE@"

PokedexSpeedLabel:
	db "SPEED@"

PokedexSpecialLabel:
	db "SPECIAL@"
	
PokedexTotalLabel:
	db "TOTAL@"
;========================================
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Changing Pokedex Layout
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; horizontal line that divides the pokedex text description from the rest of the data
;PokedexDataDividerLine:
;	db $68, $69, $6B, $69, $6B, $69, $6B, $69, $6B, $6B
;	db $6B, $6B, $69, $6B, $69, $6B, $69, $6B, $69, $6A
;	db "@"

; draws a line of tiles
; INPUT:
; b = tile ID
; c = number of tile ID's to write
; de = amount to destination address after each tile (1 for horizontal, 20 for vertical)
; hl = destination address
DrawTileLine:
	push bc
	push de
.loop
	ld [hl], b
	add hl, de
	dec c
	jr nz, .loop
	pop de
	pop bc
	ret

INCLUDE "data/pokemon/dex_entries.asm"

PokedexToIndex:
	; converts the Pokédex number at wd11e to an index
	push bc
	push hl
	ld a, [wd11e]
	ld b, a
	ld c, 0
	ld hl, PokedexOrder

.loop ; go through the list until we find an entry with a matching dex number
	inc c
	ld a, [hli]
	cp b
	jr nz, .loop

	ld a, c
	ld [wd11e], a
	pop hl
	pop bc
	ret

IndexToPokedex:
	; converts the index number at wd11e to a Pokédex number
	push bc
	push hl
	ld a, [wd11e]
	dec a
	ld hl, PokedexOrder
	ld b, 0
	ld c, a
	add hl, bc
	ld a, [hl]
	ld [wd11e], a
	pop hl
	pop bc
	ret

INCLUDE "data/pokemon/dex_order.asm"
