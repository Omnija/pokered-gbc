PewterSpeechHouse_Script:
	jp EnableAutoTextBoxDrawing

PewterSpeechHouse_TextPointers:
	dw PewterHouse2Text1
	dw PewterHouse2Text2
	dw PewterHouse2Text3

PewterHouse2Text1:
	text_far _PewterHouse2Text1
	text_end

PewterHouse2Text2:
	text_far _PewterHouse2Text2
	text_end

;===============================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
PewterHouse2Text3:
	text_asm
	ld a, TUTOR_PEWTER
	ld [wWhichTrade], a
	callfar MoveTutorCityScript
	jp TextScriptEnd
;===============================
