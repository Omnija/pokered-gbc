;===============================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
; Builds a move list for the selected city.
; Input: [wWhichTrade] = city tutor ID
; Output: wRelearnableMoves
PrepareTutorCityMoveList::
	ld a, [wWhichTrade]
	ld c, a
	ld b, 0
	ld hl, TutorCityTable
	add hl, bc
	add hl, bc
	add hl, bc ; 3 bytes per entry: dw start_addr, db count

	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a     ; de = start address in MoveTutorMoves
	ld b, [hl]  ; b = number of moves

	ld hl, wRelearnableMoves
	ld a, b
	ld [hli], a ; write count

.loop
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jr nz, .loop

	ld [hl], $ff
	ret

; Format: dw CityMoveStart, db NumMoves
TutorCityTable:
	dw TutorMoves_Pewter
	db TutorMoves_Cerulean - TutorMoves_Pewter

	dw TutorMoves_Cerulean
	db TutorMoves_Vermilion - TutorMoves_Cerulean

	dw TutorMoves_Vermilion
	db TutorMoves_Celadon - TutorMoves_Vermilion

	dw TutorMoves_Celadon
	db TutorMoves_Lavender - TutorMoves_Celadon

	dw TutorMoves_Lavender
	db TutorMoves_Fuchsia - TutorMoves_Lavender

	dw TutorMoves_Fuchsia
	db TutorMoves_Saffron - TutorMoves_Fuchsia

	dw TutorMoves_Saffron
	db TutorMoves_Cinnabar - TutorMoves_Saffron

	dw TutorMoves_Cinnabar
	db TutorMoves_Indigo - TutorMoves_Cinnabar

	dw TutorMoves_Indigo
	db TutorMoves_End - TutorMoves_Indigo

MoveTutorMoves: ; 32 tutor moves
TutorMoves_Pewter:
	db HEADBUTT, BULLET_PUNCH

TutorMoves_Cerulean:
	db ICICLE_CRASH, HAZE, WATERFALL, ICE_PUNCH

TutorMoves_Vermilion:
	db LOW_KICK, AGILITY, THUNDERPUNCH, SHADOW_PUNCH

TutorMoves_Celadon:
	db MOONBLAST, PLAY_ROUGH, RAZOR_LEAF, LEAF_BLADE

TutorMoves_Lavender:
	db SHADOW_BALL, DARK_PULSE, NIGHT_SLASH, CONFUSE_RAY

TutorMoves_Fuchsia:
	db X_SCISSOR, SIGNAL_BEAM, POISON_JAB, SLUDGE_BOMB

TutorMoves_Saffron:
	db AURORA_BEAM, FLASH_CANNON, METEOR_MASH, LIGHT_SCREEN

TutorMoves_Cinnabar:
	db FLAMETHROWER, DRAGON_PULSE, EXTREME_SPEED, FIRE_PUNCH

TutorMoves_Indigo:
	db HYDRO_PUMP, POWER_GEM
TutorMoves_End:

	db 0 ; required by CanLearnTutor
