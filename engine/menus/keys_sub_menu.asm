;====================================
; Adding Key items to start menu
; Relocated from start_sub_menu.asm
;====================================
_StartMenu_Keys::
	ld hl, wItemList
	xor a
	ld [hli], a        ; reserve byte 0 for count
	ld b, a            ; B = number of entries

	; TOWN MAP
	CheckEvent EVENT_GOT_TOWN_MAP
	jr z, .skipTownMap
	ld a, TOWN_MAP
	ld [hli], a
	inc b
.skipTownMap

	; BICYCLE
	CheckEvent EVENT_GOT_BICYCLE
	jr z, .skipBicycle
	ld a, BICYCLE
	ld [hli], a
	inc b
.skipBicycle

	; RODS
	ld a, [wd728]
	
	; OLD ROD
	bit 3, a
	jr z, .skipOldRod
	ld a, OLD_ROD
	ld [hli], a
	inc b
.skipOldRod

	; GOOD ROD
	bit 4, a
	jr z, .skipGoodRod
	ld a, GOOD_ROD
	ld [hli], a
	inc b
.skipGoodRod

	; SUPER ROD
	bit 5, a
	jr z, .skipSuperRod
	ld a, SUPER_ROD
	ld [hli], a
	inc b
.skipSuperRod

	; ITEMFINDER
	CheckEvent EVENT_GOT_ITEMFINDER
	jr z, .skipItemfinder
	ld a, ITEMFINDER
	ld [hli], a
	inc b
.skipItemfinder

	; POKé FLUTE
	CheckEvent EVENT_GOT_POKE_FLUTE
	jr z, .skipPokeFlute
	ld a, POKE_FLUTE
	ld [hli], a
	inc b
.skipPokeFlute

	; COIN CASE
	CheckEvent EVENT_GOT_COIN_CASE
	jr z, .skipCoinCase
	ld a, COIN_CASE
	ld [hli], a
	inc b
.skipCoinCase

	; EXP ALL
	CheckEvent EVENT_GOT_EXP_ALL
	jr z, .skipExpAll
	ld a, EXP_ALL
	ld [hli], a
	inc b
.skipExpAll

	; EVERSTONE
	CheckEvent EVENT_GOT_EVERSTONE
	jr z, .skipEverstone
	ld a, EVERSTONE
	ld [hli], a
	inc b
.skipEverstone

	; HMs
	ld c, HM_CUT
	CheckEvent EVENT_GOT_HM01
	jr z, .skipHM01
	ld a, c
	ld [hli], a
	inc b
.skipHM01
	inc c

	CheckEvent EVENT_GOT_HM02
	jr z, .skipHM02
	ld a, c
	ld [hli], a
	inc b
.skipHM02
	inc c

	CheckEvent EVENT_GOT_HM03
	jr z, .skipHM03
	ld a, c
	ld [hli], a
	inc b
.skipHM03
	inc c

	CheckEvent EVENT_GOT_HM04
	jr z, .skipHM04
	ld a, c
	ld [hli], a
	inc b
.skipHM04
	inc c

	CheckEvent EVENT_GOT_HM05
	jr z, .skipHM05
	ld a, c
	ld [hli], a
	inc b
.skipHM05

	; $FF marks Cancel
	ld a, $FF
	ld [hl], a

	; store number of actual Keys
	ld a, b
	ld [wItemList], a

	; point DisplayListMenuID at wItemList
	ld hl, wItemList
	ld a, l
	ld [wListPointer], a
	ld a, h
	ld [wListPointer + 1], a

	ld a, SPECIALLISTMENU
	ld [wListMenuID], a

	xor a
	ld [wPrintItemPrices], a 
	ld [wListScrollOffset], a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a

	call DisplayListMenuID
	
	jp c, .keysExit

	; Selected item ID
	ld a, [wcf91]

	cp EXP_ALL
	jr z, .toggleExpAll
	
	cp EVERSTONE
	jr z, .toggleEverstone

	ld [wPseudoItemID], a
	cp HM01
	jr nc, .useItem_partyMenu

	; Normal Key Item
	call UseItem

	; Did the item actually perform its action?
	ld a, [wActionResultOrTookBattleTurn]
	and a
	jp z, .keysExit

	; Action completed, leave the Keys menu
;	jp CloseStartMenu
	ld a,1
	ld [wActionResultOrTookBattleTurn],a
	ret

.useItem_partyMenu
	ld a,[wUpdateSpritesEnabled]
	push af
	call UseItem

	ld a,[wActionResultOrTookBattleTurn]
	cp $02
	jr z,.partyMenuNotDisplayed

	; 3 = HM was directly used
	cp $03
	jr z,.hmUsed

	; Anything else = teaching/normal party-menu action
	call GBPalWhiteOutWithDelay3
	call RestoreScreenTilesAndReloadTilePatterns
	call LoadGBPal

	pop af
	ld [wUpdateSpritesEnabled],a
	jp _StartMenu_Keys

.hmUsed
	pop af
	ld [wUpdateSpritesEnabled],a

	ld a,1
	ld [wActionResultOrTookBattleTurn],a
	ret

.partyMenuNotDisplayed
	pop af
	ld [wUpdateSpritesEnabled],a
	call LoadScreenTilesFromBuffer2
	jp _StartMenu_Keys

	;EXP ALL Toggle
.toggleExpAll
	CheckEvent EVENT_EXP_ALL_ENABLED
	jr nz, .disableExpAll

	; EXP ALL OFF -> ON
	SetEvent EVENT_EXP_ALL_ENABLED
	ld hl, ExpAllEnabledText
	call PrintText
	call WaitForTextScrollButtonPress
	jr .keysExit

.disableExpAll
	; EXP ALL ON -> OFF
	ResetEvents EVENT_EXP_ALL_ENABLED
	ld hl, ExpAllDisabledText
	call PrintText
	call WaitForTextScrollButtonPress
	;EXP ALL Toggle Ends
			
	; Everstone Toggle
.toggleEverstone
	CheckEvent EVENT_EVERSTONE_ENABLED
	jr nz, .disableEvolution

	; Evolution OFF -> ON
	SetEvent EVENT_EVERSTONE_ENABLED
	ld hl, EverstoneEnabledText
	call PrintText
	call WaitForTextScrollButtonPress
	jr .keysExit

.disableEvolution
	; Evolution ON -> OFF
	ResetEvent EVENT_EVERSTONE_ENABLED
	ld hl, EverstoneDisabledText
	call PrintText
	call WaitForTextScrollButtonPress
	jr .keysExit
		
.keysExit
;	call LoadScreenTilesFromBuffer2
;	jp RedisplayStartMenu
	xor a
	ld [wActionResultOrTookBattleTurn],a
	call LoadScreenTilesFromBuffer2
	ret
	
ExpAllEnabledText:
	text "EXP.ALL has been"
	line "turned ON!"
	done

ExpAllDisabledText:
	text "EXP.ALL has been"
	line "turned OFF!"
	done
	
EverstoneEnabledText:
	text "EVERSTONE has been"
	line "turned ON!"
	done

EverstoneDisabledText:
	text "EVERSTONE has been"
	line "turned OFF!"
	done
;====================================
