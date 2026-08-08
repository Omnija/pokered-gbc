BillsHousePC:
	call EnableAutoTextBoxDrawing
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_UP
	ret nz
	CheckEvent EVENT_LEFT_BILLS_HOUSE_AFTER_HELPING
	jr nz, .displayBillsHousePokemonList
	CheckEventReuseA EVENT_USED_CELL_SEPARATOR_ON_BILL
	jr nz, .displayBillsHouseMonitorText
	CheckEventReuseA EVENT_BILL_SAID_USE_CELL_SEPARATOR
	jr nz, .doCellSeparator
.displayBillsHouseMonitorText
	tx_pre_jump BillsHouseMonitorText
.doCellSeparator
	ld a, $1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	tx_pre BillsHouseInitiatedText
	ld c, 32
	call DelayFrames
	ld a, SFX_TINK
	call PlaySound
	call WaitForSoundToFinish
	ld c, 80
	call DelayFrames
	ld a, SFX_SHRINK
	call PlaySound
	call WaitForSoundToFinish
	ld c, 48
	call DelayFrames
	ld a, SFX_TINK
	call PlaySound
	call WaitForSoundToFinish
	ld c, 32
	call DelayFrames
	ld a, SFX_GET_ITEM_1
	call PlaySound
	call WaitForSoundToFinish
	call PlayDefaultMusic
	SetEvent EVENT_USED_CELL_SEPARATOR_ON_BILL
	ret
.displayBillsHousePokemonList
	ld a, $1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	tx_pre BillsHousePokemonList
	ret

BillsHouseMonitorText::
	text_far _BillsHouseMonitorText
	text_end

BillsHouseInitiatedText::
	text_far _BillsHouseInitiatedText
	text_promptbutton
	text_asm
	ld a, SFX_STOP_ALL_MUSIC
;	ld [wNewSoundID], a
	call PlaySound
	ld c, 16
	call DelayFrames
	ld a, SFX_SWITCH
	call PlaySound
	call WaitForSoundToFinish
	ld c, 60
	call DelayFrames
	jp TextScriptEnd

;========================================
; Adding all eevee evolutions
;========================================
BillsHousePokemonList::
	text_asm
	call SaveScreenTilesToBuffer1
	ld hl, BillsHousePokemonListText1
	call PrintText

	xor a
	ld [wMenuItemOffset], a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a

	; 5 items on each page.
	ld a, 4
	ld [wMaxMenuItem], a

	ld a, A_BUTTON | B_BUTTON
	ld [wMenuWatchedKeys], a

	ld a, 2
	ld [wTopMenuItemY], a
	ld a, 1
	ld [wTopMenuItemX], a

	; Start on page 1.
	xor a
	ld [wListScrollOffset], a

	; Tell HandleMenuInput to return when the cursor
	; tries to leave the visible menu.
	ld a, 1
	ld [wMenuWatchMovingOutOfBounds], a

.billsPokemonLoop
	ld hl, wd730
	set 6, [hl]

	hlcoord 0, 0
	ld b, 10
	ld c, 9
	call TextBoxBorder

	; Draw the appropriate 5-entry page.
	ld a, [wListScrollOffset]
	and a
	jr nz, .page2

.page1
	hlcoord 2, 2
	ld de, BillsMonListTextPage1
	call PlaceString
	jr .drawMenu

.page2
	hlcoord 2, 2
	ld de, BillsMonListTextPage2
	call PlaceString

.drawMenu
	ld hl, BillsHousePokemonListText2
	call PrintText

	call SaveScreenTilesToBuffer2
	call HandleMenuInput

	; B button
	bit 1, a
	jp nz, .cancel

	; A button
	bit 0, a
	jr nz, .getSelection

	; HandleMenuInput returned because the cursor
	; moved outside the visible menu.
	ld a, [wListScrollOffset]
	and a
	jr nz, .scrollUp

	; Page 1 -> Page 2
	ld a, 1
	ld [wListScrollOffset], a
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	jr .billsPokemonLoop

	.scrollUp
	; Page 2 -> Page 1
	xor a
	ld [wListScrollOffset], a
	ld a, 4
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	jr .billsPokemonLoop

.getSelection
	ld a, [wListScrollOffset]
	and a
	jr nz, .page2Selection

.page1Selection
	ld a, [wCurrentMenuItem]
	cp 0
	jr z, .eevee
	cp 1
	jr z, .flareon
	cp 2
	jr z, .jolteon
	cp 3
	jr z, .vaporeon
	cp 4
	jr z, .leafeon
	jr .cancel

.page2Selection
	ld a, [wCurrentMenuItem]
	cp 0
	jr z, .umbreon
	cp 1
	jr z, .espeon
	cp 2
	jr z, .glaceon
	cp 3
	jr z, .sylveon
	; position 4 = CANCEL
	jr .cancel

.eevee
	ld a, EEVEE
	jr .displayPokedex
.flareon
	ld a, FLAREON
	jr .displayPokedex
.jolteon
	ld a, JOLTEON
	jr .displayPokedex
.vaporeon
	ld a, VAPOREON
	jr .displayPokedex
.leafeon
	ld a, LEAFEON
	jr .displayPokedex
.umbreon
	ld a, UMBREON
	jr .displayPokedex
.espeon
	ld a, ESPEON
	jr .displayPokedex
.glaceon
	ld a, GLACEON
	jr .displayPokedex
.sylveon
	ld a, SYLVEON

.displayPokedex
	; If DisplayPokedex expects the selected species
	; in a particular variable, set it here.
	;
	; IMPORTANT:
	; Do NOT use wCurrentMenuItem as the species ID.
	;
	ld [wd11e], a
	call DisplayPokedex
	call LoadScreenTilesFromBuffer2
	jp .billsPokemonLoop

.cancel
	ld hl, wd730
	res 6, [hl]
	xor a
	ld [wListScrollOffset], a
	ld [wMenuWatchMovingOutOfBounds], a
	call LoadScreenTilesFromBuffer2
	jp TextScriptEnd

BillsMonListTextPage1:
	db "EEVEE"
	next "FLAREON"
	next "JOLTEON"
	next "VAPOREON"
	next "LEAFEON@"

BillsMonListTextPage2:
	db "UMBREON"
	next "ESPEON"
	next "GLACEON"
	next "SYLVEON"
	next "CANCEL@"
;========================================

; BillsHousePokemonList::
	; text_asm
	; call SaveScreenTilesToBuffer1
	; ld hl, BillsHousePokemonListText1
	; call PrintText
	; xor a
	; ld [wMenuItemOffset], a ; not used
	; ld [wCurrentMenuItem], a
	; ld [wLastMenuItem], a
	; ld a, A_BUTTON | B_BUTTON
	; ld [wMenuWatchedKeys], a
	; ld a, 4
	; ld [wMaxMenuItem], a
	; ld a, 2
	; ld [wTopMenuItemY], a
	; ld a, 1
	; ld [wTopMenuItemX], a
; .billsPokemonLoop
	; ld hl, wd730
	; set 6, [hl]
	; hlcoord 0, 0
	; ld b, 10
	; ld c, 9
	; call TextBoxBorder
	; hlcoord 2, 2
	; ld de, BillsMonListText
	; call PlaceString
	; ld hl, BillsHousePokemonListText2
	; call PrintText
	; call SaveScreenTilesToBuffer2
	; call HandleMenuInput
	; bit 1, a ; pressed b
	; jr nz, .cancel
	; ld a, [wCurrentMenuItem]
	; add EEVEE
	; cp EEVEE
	; jr z, .displayPokedex
	; cp FLAREON
	; jr z, .displayPokedex
	; cp JOLTEON
	; jr z, .displayPokedex
	; cp VAPOREON
	; jr z, .displayPokedex
	; jr .cancel
; .displayPokedex
	; call DisplayPokedex
	; call LoadScreenTilesFromBuffer2
	; jr .billsPokemonLoop
; .cancel
	; ld hl, wd730
	; res 6, [hl]
	; call LoadScreenTilesFromBuffer2
	; jp TextScriptEnd

BillsHousePokemonListText1:
	text_far _BillsHousePokemonListText1
	text_end

;BillsMonListText:
;	db   "EEVEE"
;	next "FLAREON"
;	next "JOLTEON"
;	next "VAPOREON"
;	next "CANCEL@"

BillsHousePokemonListText2:
	text_far _BillsHousePokemonListText2
	text_end
