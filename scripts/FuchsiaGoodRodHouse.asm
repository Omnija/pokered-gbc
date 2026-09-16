FuchsiaGoodRodHouse_Script:
	jp EnableAutoTextBoxDrawing

FuchsiaGoodRodHouse_TextPointers:
	dw FuchsiaHouse3Text1

FuchsiaHouse3Text1:
	text_asm
	ld a, [wd728]
	
;=================================	
; Upgradable fishing rods
;=================================
	; Already have Super Rod?
	bit 5, a
	jr nz, .got_item

	; Must have Old Rod first
	bit 3, a
	jr z, .no_old_rod
;=================================

	; Already have Good Rod?
	bit 4, a
	jr nz, .got_item
	ld hl, FuchsiaHouse3Text_561bd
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
	res 3, [hl] ; remove Old Rod
;	lb bc, GOOD_ROD, 1
;	call GiveItem
;	jr nc, .bag_full
;	ld hl, wd728
	set 4, [hl] ; give good rod
	ld hl, FuchsiaHouse3Text_561c2
	jr .done
;.bag_full
;	ld hl, FuchsiaHouse3Text_5621c
;	jr .done
;=================================	
.refused
	ld hl, FuchsiaHouse3Text_56212
	jr .done
;=================================
; Adding Upgradable fishing rods
;=================================
.no_old_rod
	ld hl, FuchsiaHouse3Text_5621e
	jr .done
;=================================	
.got_item
	ld hl, FuchsiaHouse3Text_56217
.done
	call PrintText
	jp TextScriptEnd

FuchsiaHouse3Text_561bd:
	text_far _FuchsiaHouse3Text_561bd
	text_end

FuchsiaHouse3Text_561c2:
	text_far _FuchsiaHouse3Text_561c2
	sound_get_item_1
	text_end

;=================================
; Removed since it's unused?
;=================================	
;UnusedText_561c8:
;	para "つり　こそ"
;	line "おとこの　ロマン　だ！"

;	para "へぼいつりざおは"
;	line "コイキングしか　つれ　なんだが"
;	line "この　いいつりざおなら"
;	line "もっと　いいもんが　つれるんじゃ！"
;	done

FuchsiaHouse3Text_56212:
	text_far _FuchsiaHouse3Text_56212
	text_end

FuchsiaHouse3Text_56217:
	text_far _FuchsiaHouse3Text_56217
	text_end
;=================================
; Adding Key items to start menu
;=================================
;FuchsiaHouse3Text_5621c:
;	text_far _FuchsiaHouse3Text_5621c
;	text_end
;=================================
; Adding Upgradable fishing rods
;=================================
FuchsiaHouse3Text_5621e:
	text_far _FuchsiaHouse3Text_5621e
	text_end
;=================================
