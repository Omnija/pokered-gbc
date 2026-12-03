;============================
; Adding U Turn Move Effect	
;============================
UTurnEffect::
	ldh a, [hWhoseTurn]
	and a
	jr nz, .enemy
	ld hl, wPlayerBattleStatus3
	set 4, [hl]
	ret
.enemy
	ld hl, wEnemyBattleStatus3
	set 4, [hl]
	ret
		
PreparePlayerUTurnSwitch::
; Check if player has at least one other healthy party member
	ld a, [wPartyCount]
	cp 2
	jr c, .noSwitch

	ld hl, wPartyMon1HP
	ld bc, wPartyMon2 - wPartyMon1
	ld d, 0 ; slot index
	ld e, a ; party count
.checkAliveLoop
	ld a, [wPlayerMonNumber]
	cp d
	jr z, .nextSlot
	ld a, [hli]
	ld b, a
	ld a, [hld]
	or b
	jr nz, .foundAliveBackup
.nextSlot
	add hl, bc
	inc d
	dec e
	jr nz, .checkAliveLoop

.noSwitch
	xor a
	ret

.foundAliveBackup
	call SaveScreenTilesToBuffer1
.chooseReplacementLoop
	xor a
	ld [wPartyMenuTypeOrMessageID], a
	ld [wUpdateSpritesEnabled], a
	call DisplayPartyMenu
	jr c, .chooseReplacementLoop ; mandatory switch: cannot press B to cancel

	; Check if selected slot is already out
	ld a, [wWhichPokemon]
	ld b, a
	ld a, [wPlayerMonNumber]
	cp b
	jr z, .alreadyOut

	; Check if selected slot has > 0 HP
	ld hl, wPartyMon1HP
	ld a, [wWhichPokemon]
	ld bc, wPartyMon2 - wPartyMon1
	call AddNTimes
	ld a, [hli]
	or [hl]
	jr z, .faintedMon

	; Valid replacement chosen
	call GBPalWhiteOutWithDelay3
	call RestoreScreenTilesAndReloadTilePatterns
	call LoadGBPal
	ld a, 1
	ret

.alreadyOut
	ld hl, .AlreadyOutText
	call PrintText
	jr .chooseReplacementLoop

.faintedMon
	ld hl, .NoWillText
	call PrintText
	jr .chooseReplacementLoop

.AlreadyOutText:
	text_far _AlreadyOutText
	text_end

.NoWillText:
	text_far _NoWillText
	text_end


PrepareEnemyUTurnSwitch::
; Only trainer battles can switch enemy Pokemon
	ld a, [wIsInBattle]
	cp 2
	jr nz, .noSwitch

	ld a, [wEnemyPartyCount]
	cp 2
	jr c, .noSwitch

	ld hl, wEnemyMon1HP
	ld bc, wEnemyMon2 - wEnemyMon1
	ld d, 0
	ld e, a
.checkAliveLoop
	ld a, [wEnemyMonPartyPos]
	cp d
	jr z, .nextSlot
	ld a, [hli]
	ld b, a
	ld a, [hld]
	or b
	jr nz, .foundAliveBackup
.nextSlot
	add hl, bc
	inc d
	dec e
	jr nz, .checkAliveLoop

.noSwitch
	xor a
	ret

.foundAliveBackup
	ld a, d
	ld [wWhichPokemon], a
	ld a, 1
	ret
;============================
