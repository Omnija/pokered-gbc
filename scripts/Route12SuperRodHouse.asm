Route12SuperRodHouse_Script:
	jp EnableAutoTextBoxDrawing

Route12SuperRodHouse_TextPointers:
	dw Route12HouseText1

Route12HouseText1:
	text_asm
	ld a, [wd728]
	
;=================================	
; Adding Upgradable fishing rods
;=================================
	; Must have Good Rod first
	bit 4, a
	jr z, .need_good_rod
;=================================

	; Already have Super Rod?
	bit 5, a
	jr nz, .got_item
	ld hl, Route12HouseText_564c0
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .refused
;=================================
; Adding Key items to start menu
; Upgradable fishing rods
;=================================
	ld hl, wd728
	res 4, [hl]	; remove Good Rod
;	lb bc, SUPER_ROD, 1
;	call GiveItem
;	jr nc, .bag_full
;	ld hl, wd728
	set 5, [hl] ; received super rod
	ld hl, Route12HouseText_564c5
	jr .done
;.bag_full
;	ld hl, Route12HouseText_564d9
;	jr .done
;=================================
.refused
	ld hl, Route12HouseText_564cf
	jr .done
;=================================
; Adding Upgradable fishing rods
;=================================	
.need_good_rod
	ld hl, Route12HouseText_564e0 ; new "need Good Rod" text
	jr .done
;=================================
.got_item
	ld hl, Route12HouseText_564d4
.done
	call PrintText
	jp TextScriptEnd

Route12HouseText_564c0:
	text_far _Route12HouseText_564c0
	text_end

Route12HouseText_564c5:
	text_far _Route12HouseText_564c5
	sound_get_item_1
	text_far _Route12HouseText_564ca
	text_end

Route12HouseText_564cf:
	text_far _Route12HouseText_564cf
	text_end

Route12HouseText_564d4:
	text_far _Route12HouseText_564d4
	text_end
;=================================
; Adding Key items to start menu
;=================================
;Route12HouseText_564d9:
;	text_far _Route12HouseText_564d9
;	text_end
;=================================
; Adding Upgradable fishing rods
;=================================
Route12HouseText_564e0:
	text_far _Route12HouseText_564e0
	text_end
;=================================
