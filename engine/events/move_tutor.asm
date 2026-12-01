;===============================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
; Handles Move Tutor functionality
; Costs ¥500, the same as the Move Relearner

;ExamplePersonScript:
;	text_asm
;	ld a, TUTOR_SAFFRON ; location
;	ld [wWhichTrade], a
;	callfar MoveTutorCityScript
;	jp TextScriptEnd
;===============================
DisplayTutorMoveName:
	ld a, [wd11e]
	ld [wWhichTrade], a ; save selected move ID safely outside wTempMoveNameBuffer
	ld [wMoveNum], a
	call GetMoveName
	call CopyStringToCF4B ; copy name to wcf4b
	ld hl, TeachTutorMoveText
	call PrintText
	coord hl, 14, 7
	ld bc, $080f
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID ; yes/no menu
	ld a, [wCurrentMenuItem]
	and a
	jr z, .checkMoney
	; chose no
	ld hl, MoveTutorComeAgainText
	jp PrintText

.checkMoney ; If you said yes, make sure you have money
	xor a
	ldh [$9f], a
	ldh [$a1], a
	ld a, $40 ; 4000 money
	ldh [$a0], a
	call HasEnoughMoney
	jr nc, .chooseMon

	; not enough money
	ld hl, MoveTutorNotEnoughMoneyText
	jp PrintText

.chooseMon
	ld hl, wcf4b
	ld de, wTempMoveNameBuffer
	ld bc, 14 ; 12 chars + terminator
	call CopyData
	xor a
	ld [wUpdateSpritesEnabled], a
	ld a, $06 ; move tutor party menu
	ld [wPartyMenuTypeOrMessageID], a
	call DisplayPartyMenu
	push af
	ld hl, wTempMoveNameBuffer
	ld de, wcf4b
	ld bc, 14
	call CopyData
	pop af
	jr nc, .checkIfAbleToLearnMove
	jp .done

.checkIfAbleToLearnMove
	call .prepTarget
	farcall CanLearnTutor

	ld a, [wWhichTrade]
	ld [wMoveNum], a
	call GetMoveName
	call CopyStringToCF4B

	ld a, [wWhichPokemon]
	ld hl, wPartyMonNicks
	call GetPartyMonName

	ld a, [wTempMoveID]
	and a
	jr nz, .checkIfAlreadyLearnedMove

	ld a, SFX_DENIED
	call PlaySoundWaitForCurrent
	ld hl, MonCannotLearnTutorMoveText
	call PrintText
	jr .chooseMon

.checkIfAlreadyLearnedMove
	call .prepTarget
	farcall CheckIfMoveIsKnown
	jp c, .chooseMon

	call .prepTarget
	predef LearnMove
	ld a, b
	and a
	jr z, .done

	; Charge money if you learned it
	xor a
	ld [wTrainerFacingDirection], a
	ld a, $40 ; 4000 is being charged
	ld [wTrainerEngageDistance], a
	ld hl, wTrainerFacingDirection
	ld de, wPlayerMoney + 2
	ld c, $3
	predef SubBCDPredef

.done
	call GBPalWhiteOutWithDelay3
	call RestoreScreenTilesAndReloadTilePatterns
	call LoadGBPal
	ld hl, MoveTutorComeAgainText
	jp PrintText

.prepTarget
	ld a, [wWhichPokemon]
	ld c, a
	ld b, 0
	ld hl, wPartySpecies
	add hl, bc
	ld a, [hl]
	ld [wcf91], a

	ld a, [wWhichTrade]
	ld [wMoveNum], a
	ld [wd11e], a
	ret

;===============================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
MoveTutorCityScript::
	call SaveScreenTilesToBuffer2
	call EnableAutoTextBoxDrawing

	ld hl, MoveTutorWelcomeText
	call PrintText

	; Build the selected city's move list.
	ld hl, PrepareTutorCityMoveList
	ld b, Bank(PrepareTutorCityMoveList)
	call Bankswitch

	ld a, [wRelearnableMoves]
	and a
	jr z, .cancel

	; Display available moves.
	xor a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wListScrollOffset], a

	ld a, MOVESLISTMENU
	ld [wListMenuID], a

	ld de, wRelearnableMoves
	ld hl, wListPointer
	ld [hl], e
	inc hl
	ld [hl], d

	xor a
	ld [wPrintItemPrices], a
	call DisplayListMenuID
	jr c, .cancel

	; wcf91 contains the selected move ID.
	ld a, [wcf91]
;	ld [wd11e], a
	ld [wMoveNum], a
	call GetMoveName
	jp DisplayTutorMoveName

.cancel
;	call GBPalWhiteOutWithDelay3
;	call RestoreScreenTilesAndReloadTilePatterns
;	call LoadGBPal
	ld hl, MoveTutorComeAgainText
	jp PrintText
;===============================

MoveTutorWelcomeText:
	text_far _MoveTutorWelcomeText
	text_end

TeachTutorMoveText:
	text_far _TeachTutorMoveText
	text_end

MoveTutorComeAgainText:
	text_far _MoveTutorComeAgainText
	text_end

MonCannotLearnTutorMoveText:
	text_far _MonCannotLearnTutorMoveText
	text_end

MoveTutorNotEnoughMoneyText:
	text_far _MoveTutorNotEnoughMoneyText
	text_end
