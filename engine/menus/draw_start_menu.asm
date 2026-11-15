; function that displays the start menu
DrawStartMenu::
	CheckEvent EVENT_GOT_POKEDEX
; menu with pokedex
	hlcoord 10, 0
;=================================
; Adding Key items to start menu
;=================================
	ld b, $10            ; 16 rows: room for 8 entries
;	ld b, $0e
;=================================
	ld c, $08
	jr nz, .drawTextBoxBorder
; shorter menu if the player doesn't have the pokedex
	hlcoord 10, 0
;=================================
; Adding Key items to start menu
;=================================
	ld b, $0e
;	ld b, $0c
;=================================
	ld c, $08
.drawTextBoxBorder
	call TextBoxBorder
	ld a, D_DOWN | D_UP | START | B_BUTTON | A_BUTTON
	ld [wMenuWatchedKeys], a
	ld a, $02
	ld [wTopMenuItemY], a ; Y position of first menu choice
	ld a, $0b
	ld [wTopMenuItemX], a ; X position of first menu choice
	ld a, [wBattleAndStartSavedMenuItem] ; remembered menu selection from last time
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ld hl, wd730
	set 6, [hl] ; no pauses between printing each letter
	hlcoord 12, 2
	CheckEvent EVENT_GOT_POKEDEX
; case for not having pokedex
;=================================
; Adding Key items to start menu
;=================================
	ld a, $07
;	ld a, $06
;=================================
	jr z, .storeMenuItemCount
; case for having pokedex
	ld de, StartMenuPokedexText
	call PrintStartMenuItem
;=================================
; Adding Key items to start menu
;=================================
	ld a, $08
;	ld a, $07
;=================================
.storeMenuItemCount
	ld [wMaxMenuItem], a ; number of menu items
	ld de, StartMenuPokemonText
	call PrintStartMenuItem
	ld de, StartMenuItemText
	call PrintStartMenuItem
;=================================
; Addding Key items to startmenu
;=================================	
	; KEYS is always displayed
	ld de, StartMenuKeysText
	call PrintStartMenuItem
;=================================
	ld de, wPlayerName ; player's name
	call PrintStartMenuItem
	ld a, [wd72e]
	bit 6, a ; is the player using the link feature?
; case for not using link feature
	ld de, StartMenuSaveText
;	jr z, .printSaveOrResetText
; case for using link feature
;	ld de, StartMenuResetText
;.printSaveOrResetText
	call PrintStartMenuItem
	ld de, StartMenuOptionText
	call PrintStartMenuItem
	ld de, StartMenuExitText
	call PlaceString
;=======================================
; Adding Day and night cycle
; Modified version of Mayze's system
;=======================================
	; Always display day/night
	call .printDayNightText
;=======================================
; Adding map display current location
;=======================================
	call .printMapLocation
;=======================================
	
	ld hl, wd730
	res 6, [hl] ; turn pauses between printing each letter back on
	ret
	
;=======================================
; Adding Day and night cycle
; Modified version of Mayze's system
;=======================================
.printDayNightText
	; display boder
	coord hl, 0, 0
	lb bc, 1, 8
;	lb bc, 3, 8
	call TextBoxBorder
	coord hl, 2, 2
	
	; check day/night system
	call CheckDayNight
	
	; display night or day text
;	jr c, .night
;	ld de, DayText
;	jr .gotText
;.night
;	ld de, NightText
;.gotText
;	call PlaceString
	
	; icons
	coord hl, 1, 1
	jr c, .nightIcon
	ld [hl], "<DAY>"
	jr .time
.nightIcon
	ld [hl], "<NIGHT>"

.time
	; current minute within 30-minute cycle
	coord hl, 3, 1
	ld a, [wPlayTimeMinutes]
	cp 30
	jr c, .print
	sub 30

.print
	ld [wBuffer], a
	ld de, wBuffer
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber

	; /30
	coord hl, 5, 1
	ld de, Slash30Text
	call PlaceString

	ret
;=======================================

;======================================
; Adding map display current location
;======================================
.printMapLocation
;	; map location header
	coord hl, 0, 2
	lb bc, 2, 8
	call TextBoxBorder

	; Clear previous map name instead of border
;	coord hl, 0, 3
;	lb bc, 2, 10
;	call ClearScreenArea

    ; get current map name
    ld a, [wCurMap]
    ld e, a
    farcall GetMapName

    ; print map name
;    coord hl, 0, 3 ; clear map header
    coord hl, 1, 3 ; map location header
    ld de, wcd6d
    call PlaceString

	ret
;======================================
StartMenuPokedexText:
	db "POKéDEX@"

StartMenuPokemonText:
	db "POKéMON@"

StartMenuItemText:
	db "ITEM@"
;=================================
; Addding Key items to startmenu
;=================================
StartMenuKeysText:
	db "BAG@"
;	db "KEY@"
;=================================
StartMenuSaveText:
	db "SAVE@"

;StartMenuResetText:
;	db "RESET@"

StartMenuExitText:
	db "EXIT@"

StartMenuOptionText:
	db "OPTION@"

;=======================================
; Adding Day and night cycle
; Modified version of Mayze's system
;=======================================
;DayText:
;	db "<DAY> Day@"

;NightText:
;	db "<NIGHT>Night@"
	
Slash30Text:
	db "/30m@"
;=======================================

PrintStartMenuItem:
	push hl
	call PlaceString
	pop hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	ret

;==================================
; Adding Start menu descriptions
;==================================
DrawMenuDescription::
; prints a short blurb about the
; current selection, just like in GSC
	; display border
	coord hl, 0, 13
	lb bc, 3, 8
	call TextBoxBorder

	; prepare the background
	hlcoord 1, 14
	lb bc, 1, 7
	call ClearScreenArea

	call UpdateSprites

	; determine menu entry
	CheckEvent EVENT_GOT_POKEDEX
	ld a, [wCurrentMenuItem]
	jr nz, .got_table
	inc a

.got_table
	add a
	ld l, a
	ld h, 0
	ld de, StartMenuDescriptionTable
	add hl, de

	ld e, [hl]
	inc hl
	ld d, [hl]

.place
	hlcoord 1, 14
	jp PlaceString
;==================================

INCLUDE "data/start_menu_descriptions.asm"
