; tests if mon [wcf91] can learn move [wMoveNum]
CanLearnTM:
	ld a, [wcf91]
	ld [wd0b5], a
	call GetMonHeader
	ld hl, wMonHLearnset
	push hl
	ld a, [wMoveNum]
	ld b, a
	ld c, $0
	ld hl, TechnicalMachines
.findTMloop
	ld a, [hli]
	cp b
	jr z, .TMfoundLoop
	inc c
	jr .findTMloop
.TMfoundLoop
	pop hl
	ld b, FLAG_TEST
	predef_jump FlagActionPredef

; converts TM/HM number in wd11e into move number
; HMs start at 51
TMToMove:
	ld a, [wd11e]
	dec a
	ld hl, TechnicalMachines
	ld b, $0
	ld c, a
	add hl, bc
	ld a, [hl]
	ld [wd11e], a
	ret

INCLUDE "data/moves/tmhm_moves.asm"

;===============================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
; tests if mon [wcf91] can learn move [wMoveNum]
CanLearnTutor::
    ; Find tutor move index (0–31).
    ld a, [wMoveNum]
    ld b, a
    ld c, 0
    ld hl, MoveTutorMoves
.findTutorLoop
    ld a, [hli]
    and a
    jr z, .cannotLearn
    cp b
    jr z, .tutorFound
    inc c
    jr .findTutorLoop

.tutorFound
    push bc

    ; Find species compatibility entry.
    ld a, [wcf91]
    ld l, a
    ld h, 0
    add hl, hl
    add hl, hl
    ld de, MoveTutorLearnsets
    add hl, de

    ; Copy four bytes from the table's ROM bank.
    ld de, wTempMoveNameBuffer
    ld bc, 4
    ld a, BANK(MoveTutorLearnsets)
    call FarCopyData

    ; Test the selected tutor bit.
    pop bc
    ld hl, wTempMoveNameBuffer
    ld b, FLAG_TEST
    predef FlagActionPredef

    ; Return zero or nonzero.
    ld a, c
    and a
    ld [wTempMoveID], a
    ret

.cannotLearn
    xor a
    ld [wTempMoveID], a
    ret

INCLUDE "data/moves/move_tutor.asm"
;===============================
