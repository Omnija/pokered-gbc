CeladonMansion2F_Script:
	call EnableAutoTextBoxDrawing
	ret

CeladonMansion2F_TextPointers:
	dw CeladonMansion2Text1
	dw CeladonMansion2Text2
	
CeladonMansion2Text1:
	text_far _CeladonMansion2Text1
	text_end

;===============================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
CeladonMansion2Text2:
	text_asm
	ld a, TUTOR_CELADON
	ld [wWhichTrade], a
	callfar MoveTutorCityScript
	jp TextScriptEnd
;===============================
