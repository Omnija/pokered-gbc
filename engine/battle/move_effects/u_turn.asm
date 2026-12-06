;===============================
; Adding U-Turn Switch Handler
; Switch to Next Alive
;===============================
HandleUTurnSwitchAuto::
	call FindFirstAliveReserveMon
	ret nc ; no alive reserve Pokémon available

	ld [wWhichPokemon], a
	ld a, $1
	ld [wActionResultOrTookBattleTurn], a

	call ClearSprites
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call DelayFrame
	call GBPalNormal
	farcall SwitchPlayerMon
	ret

FindFirstAliveReserveMon:
; Returns slot index in A with carry set if a non-fainted mon
; other than wPlayerMonNumber exists; returns carry clear otherwise.
	ld hl, wPartyCount
	ld a, [hli] ; a = party count
	ld b, a
	ld a, [wPlayerMonNumber]
	ld c, a ; c = active slot index
	ld d, 0 ; d = candidate slot index

.loop
	ld a, b
	and a
	jr z, .noneFound
	dec b

	ld a, d
	cp c
	jr z, .nextSlot ; skip active Pokémon

	push bc
	push hl
	ld hl, wPartyMon1HP
	ld a, d
	ld bc, wPartyMon2 - wPartyMon1
	call AddNTimes
	ld a, [hli]
	ld b, [hl]
	or b
	pop hl
	pop bc
	jr nz, .foundAlive

.nextSlot
	inc d
	jr .loop

.foundAlive
	ld a, d
	scf
	ret

.noneFound
	and a
	ret
;===============================
