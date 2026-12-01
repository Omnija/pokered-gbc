VermilionTradeHouse_Script:
	jp EnableAutoTextBoxDrawing

VermilionTradeHouse_TextPointers:
	dw VermilionHouse3Text1
	dw VermilionHouse3Text2

VermilionHouse3Text1:
	text_asm

;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding Trading OT Names
;;;;;;;;;;;;;;;;;;;;;;;;;;;	
	ld hl, Trader4Name
	call SetCustomName
	
	ld a, TRADE_FOR_DUX
	ld [wWhichTrade], a
	predef DoInGameTradeDialogue
	jp TextScriptEnd

Trader4Name:
	db "ELYSSA@"

;===============================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
VermilionHouse3Text2:
	text_asm
	ld a, TUTOR_VERMILION
	ld [wWhichTrade], a
	callfar MoveTutorCityScript
	jp TextScriptEnd
;===============================

