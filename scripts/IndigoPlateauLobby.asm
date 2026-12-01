IndigoPlateauLobby_Script:
	call Serial_TryEstablishingExternallyClockedConnection
	call EnableAutoTextBoxDrawing
	ld hl, wCurrentMapScriptFlags
	bit 6, [hl]
	res 6, [hl]
	ret z
	ResetEvent EVENT_VICTORY_ROAD_1_BOULDER_ON_SWITCH
	ld hl, wBeatLorelei
	bit 1, [hl]
	res 1, [hl]
	ret z
	; Elite 4 events
	ResetEventRange ELITE4_EVENTS_START, EVENT_LANCES_ROOM_LOCK_DOOR
	ret

IndigoPlateauLobby_TextPointers:
	dw IndigoHealNurseText
	dw IndigoPlateauLobbyText2
	dw IndigoPlateauLobbyText3
	dw IndigoCashierText
	dw IndigoTradeNurseText
	dw IndigoPokecenterText5 ; Adding Chansey - Yellow
	dw IndigoPokecenterText6

IndigoHealNurseText:
	script_pokecenter_nurse

IndigoPlateauLobbyText2:
	text_far _IndigoPlateauLobbyText2
	text_end

IndigoPlateauLobbyText3:
	text_far _IndigoPlateauLobbyText3
	text_end

IndigoTradeNurseText:
	script_cable_club_receptionist
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding Chansey - Yellow
;;;;;;;;;;;;;;;;;;;;;;;;;;;
IndigoPokecenterText5:
	text_asm
	callfar PokecenterChanseyText
	jp TextScriptEnd

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Freeing home space from mart
; Added Max Revive and Elixer
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
IndigoCashierText:
	script_mart ULTRA_BALL, GREAT_BALL, FULL_RESTORE, MAX_POTION, FULL_HEAL, ELIXER, REVIVE, MAX_REVIVE, MAX_REPEL, 

;===============================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
IndigoPokecenterText6:
	text_asm
	ld a, TUTOR_INDIGO_PLATEAU
	ld [wWhichTrade], a
	callfar MoveTutorCityScript
	jp TextScriptEnd
;===============================
