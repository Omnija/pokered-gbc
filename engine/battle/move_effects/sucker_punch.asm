;=============================
; Adding Sucker Punch Effect
;=============================
SuckerPunchEffect::
	push bc
	push de
	push hl

	ldh a, [hWhoseTurn]
	and a
	jr nz, .enemyTurn

	ld a, [wActionResultOrTookBattleTurn]
	and a
	jr nz, .fail
	ld a, [wEnemySelectedMove]
	jr .checkMoveCategory

.enemyTurn:
	ld a, [wActionResultOrTookBattleTurn]
	and a
	jr nz, .fail
	ld a, [wPlayerSelectedMove]

.checkMoveCategory:
	and a
	jr z, .fail
	cp $ff
	jr z, .fail

	ld [wTempMoveID], a
	callfar _PhysicalSpecialSplit
	ld a, [wTempMoveID]
	cp STATUS
	jr z, .fail

	xor a
	ld [wMoveMissed], a
	pop hl
	pop de
	pop bc
	ret

.fail:
	ld a, 1
	ld [wMoveMissed], a
	pop hl
	pop de
	pop bc
	ret
