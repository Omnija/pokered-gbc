; function that displays the start menu
DrawStartMenu::
	CheckEvent EVENT_GOT_POKEDEX
; menu with pokedex
	hlcoord 10, 0
;=================================
; Addding Key items to startmenu
;=================================
	ld b, $10            ; 16 rows: room for 8 entries
;	ld b, $0e
;=================================
	ld c, $08
	jr nz, .drawTextBoxBorder
; shorter menu if the player doesn't have the pokedex
	hlcoord 10, 0
;=================================
; Addding Key items to startmenu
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
; Addding Key items to startmenu
;=================================
	ld a, $07
;	ld a, $06
;=================================
	jr z, .storeMenuItemCount
; case for having pokedex
	ld de, StartMenuPokedexText
	call PrintStartMenuItem
;=================================
; Addding Key items to startmenu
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
	jr z, .printSaveOrResetText
; case for using link feature
	ld de, StartMenuResetText
.printSaveOrResetText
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
	
	ld hl, wd730
	res 6, [hl] ; turn pauses between printing each letter back on
	ret
	
;=======================================
; Adding Day and night cycle
; Modified version of Mayze's system
;=======================================
.printDayNightText
	; display boder
	coord hl, 1, 0
	lb bc, 3, 7
	call TextBoxBorder
	coord hl, 3, 2
	
	; display night or day
	call CheckDayNight
	jr c, .night
	ld de, DayText
	jr .gotText
.night
	ld de, NightText
.gotText
	call PlaceString
	ret
;=======================================

	
StartMenuPokedexText:
	db "POKéDEX@"

StartMenuPokemonText:
	db "POKéMON@"

StartMenuItemText:
	db "BAG@"
;	db "ITEM@"

;=================================
; Addding Key items to startmenu
;=================================
StartMenuKeysText:
	db "KEY@"

StartMenuSaveText:
	db "SAVE@"

StartMenuResetText:
	db "RESET@"

StartMenuExitText:
	db "EXIT@"

StartMenuOptionText:
	db "OPTION@"

;=======================================
; Adding Day and night cycle
; Modified version of Mayze's system
;=======================================
DayText:
	db " Day@"

NightText:
	db "Night@"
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
; prints a short blurb about the
; current selection, just like in GSC
DrawMenuDescription::
; prepare the background
	hlcoord 0, 13
	lb bc, 5, 10
	call ClearScreenArea
	
	call UpdateSprites ; stops sprites from appearing on description

; determine which table to use
	ld hl, wd72e
	res 6, [hl]
; use the table replacing "SAVE" with "RESET"
	ld de, StartMenuDescriptionTable.LinkTable
	jr nz, .check_pokedex
; use regular table if we're not in link mode
	ld de, StartMenuDescriptionTable

.check_pokedex
	CheckEvent EVENT_GOT_POKEDEX
	ld a, [wCurrentMenuItem]
	jr nz, .got_table
; shift one index forwards to reflect the fact that
; we haven't gotten a dex yet
	inc a

.got_table
; select the correct pointer to the entry, and then load
; the entry into the DE register for use as a parameter for PlaceString
	add a
	ld l, a
	ld h, 0
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]

; finally, display the string.
	hlcoord 1, 14
	jp PlaceString
;==================================

INCLUDE "data/start_menu_descriptions.asm"
