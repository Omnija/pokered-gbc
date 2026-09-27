;==============================
; Adding Item Shortcuts
;==============================
CheckForSmartItems::
    ; Check which button is held with Select
    ld a, [hJoyHeld]
    
    bit BIT_A_BUTTON, a
    jp nz, TryRideBike     ; Select + A = Bike
    
;   bit BIT_B_BUTTON, a
;	jp nz, TryTownMap      ; Select + B = Map
	
    bit BIT_B_BUTTON, a
    jp nz, TryFishing      ; Select + B = Fishing
	 
    ; Neither - just return
    ret

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding Bicycle Shortcut - Mateo
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
TryRideBike:
	xor a
.setUp
	ld a,BICYCLE
	ld [wcf91],a
	ld [wPseudoItemID],a
	ld [wd11e],a
	call GetItemName
	call CopyStringToCF4B

.tryForBike
	CheckEvent EVENT_GOT_BICYCLE
	jr z,.cleanUp

.hasBike
	farcall IsBikeRidingAllowed
	jr c,.checkSurfing
	call EnableBikeShortcutText

.checkSurfing
	ld a,[wWalkBikeSurfState]
	cp a,2
	jr nz,.checkCyclingRoad
	call EnableBikeShortcutText

.checkCyclingRoad
	ld a,[wd732]
;	bit 5,a
	jr z,.useItem
	call EnableBikeShortcutText

.useItem
	call UseItem

.cleanUp
	call CloseBikeShortcutText
	ret

;TextNoBike:
;	text_far _NoBicycleText
;	text_end

EnableBikeShortcutText: ; Gets everything setup to let you display text properly
;	call EnableAutoTextBoxDrawing
;	ld a, 1 ; not 0
	ld [hSpriteIndexOrTextID], a
	farcall DisplayTextIDInit
	ret

CloseBikeShortcutText: ; Closes the text out properly to prevent glitches
	ld a,[hLoadedROMBank]
	push af
	jp CloseTextDisplay

;===========================
; Adding Map Shortcut
;===========================
TryTownMap:

	
;===========================
; Adding Fishing Shortcut
;===========================
TryFishing:
    ld a, [wd728]

    ; Super Rod
    bit 5, a
    jr nz, .superRod

    ; Good Rod
    bit 4, a
    jr nz, .goodRod

    ; Old Rod
    bit 3, a
    jr nz, .oldRod

    ret

.superRod
    ld a, SUPER_ROD
    jr .useRod

.goodRod
    ld a, GOOD_ROD
    jr .useRod

.oldRod
    ld a, OLD_ROD

.useRod
    ld [wcf91], a
	callfar GetTileAndCoordsInFrontOfPlayer
    call UseItem
    ret

	