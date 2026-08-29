;=========================================
; Adding Improving Fishing Rod Encounters
;=========================================
ReadOldRodData::
; return e = 2 if no fish on this map
; return e = 1 if a bite, bc = level,species
; return e = 0 if no bite
	ld a, [wCurMap]
	ld de, 3 ; each fishing group is three bytes wide
	ld hl, OldRodData
	call IsInArray
	jr c, .ReadFishingGroup
	ld e, $2 ; $2 if no fishing groups found
	ret

.ReadFishingGroup
; hl points to the fishing group entry in the index
	inc hl ; skip map id

	; read fishing group address
	ld a, [hli]
	ld h, [hl]
	ld l, a

	ld b, [hl] ; how many mons in group
	inc hl ; point to data

;================================
; Adding fishing encounter fix
;================================
.RandomLoop
	; Preserve fishing group pointer and monster count.
	; Random may modify registers we are using.
	push hl
	push bc
	call Random
	ld d, a
	pop bc
	pop hl

	; Check for a bite.
	; Bit 0 = 0 -> no bite
	; Bit 0 = 1 -> bite
	bit 0, d
	jr z, .noBite

	; Use bits 1-2 for the monster index
	ld a, d
	rrca
	and %11
	cp b
	jr nc, .RandomLoop ; retry if index >= number of mons

	; get the mon
	add a
	ld c, a
	ld b, $0
	add hl, bc

	; Store level/species directly into WRAM
	ld a, [hli]
	ld [wCurEnemyLVL], a

	ld a, [hl]
	ld [wCurOpponent], a

	ld e, $1 ; $1 if there's a bite
	ret

.noBite
	ld e, $0 ; $0 if no bite
	ret
;	ld e, $0 ; no bite yet

; .RandomLoop
	; call Random
	; srl a
	; ret c ; 50% chance of no battle

	; and %11 ; 2-bit random number
	; cp b
	; jr nc, .RandomLoop ; if a is greater than the number of mons, regenerate

	; get the mon
	; add a
	; ld c, a
	; ld b, $0
	; add hl, bc
	; ld b, [hl] ; level
	; inc hl
	; ld c, [hl] ; species
	; ld e, $1 ; $1 if there's a bite
	; ret
;===========================

INCLUDE "data/wild/old_rod.asm"

ReadGoodRodData::
; return e = 2 if no fish on this map
; return e = 1 if a bite, bc = level,species
; return e = 0 if no bite
	ld a, [wCurMap]
	ld de, 3 ; each fishing group is three bytes wide
	ld hl, GoodRodData
	call IsInArray
	jr c, .ReadFishingGroup
	ld e, $2 ; $2 if no fishing groups found
	ret

.ReadFishingGroup
; hl points to the fishing group entry in the index
	inc hl ; skip map id

	; read fishing group address
	ld a, [hli]
	ld h, [hl]
	ld l, a

	ld b, [hl] ; how many mons in group
	inc hl ; point to data
;================================
; Adding fishing encounter fix
;================================
.RandomLoop
	; Preserve fishing group pointer and monster count.
	; Random may modify registers we are using.
	push hl
	push bc
	call Random
	ld d, a
	pop bc
	pop hl

	; Check for a bite.
	; Bit 0 = 0 -> no bite
	; Bit 0 = 1 -> bite
	bit 0, d
	jr z, .noBite

	; Use bits 1-2 for the monster index
	ld a, d
	rrca
	and %11
	cp b
	jr nc, .RandomLoop ; retry if index >= number of mons

	; get the mon
	add a
	ld c, a
	ld b, $0
	add hl, bc

	; Store level/species directly into WRAM
	ld a, [hli]
	ld [wCurEnemyLVL], a

	ld a, [hl]
	ld [wCurOpponent], a

	ld e, $1 ; $1 if there's a bite
	ret

.noBite
	ld e, $0 ; $0 if no bite
	ret
;	ld e, $0 ; no bite yet

; .RandomLoop
	; call Random
	; srl a
	; ret c ; 50% chance of no battle

	; and %11 ; 2-bit random number
	; cp b
	; jr nc, .RandomLoop ; if a is greater than the number of mons, regenerate

	; get the mon
	; add a
	; ld c, a
	; ld b, $0
	; add hl, bc
	; ld b, [hl] ; level
	; inc hl
	; ld c, [hl] ; species
	; ld e, $1 ; $1 if there's a bite
	; ret
;===========================

INCLUDE "data/wild/good_rod.asm"


ReadSuperRodData::
; return e = 2 if no fish on this map
; return e = 1 if a bite, bc = level,species
; return e = 0 if no bite
	ld a, [wCurMap]
	ld de, 3 ; each fishing group is three bytes wide
	ld hl, SuperRodData
	call IsInArray
	jr c, .ReadFishingGroup
	ld e, $2 ; $2 if no fishing groups found
	ret

.ReadFishingGroup
; hl points to the fishing group entry in the index
	inc hl ; skip map id

	; read fishing group address
	ld a, [hli]
	ld h, [hl]
	ld l, a

	ld b, [hl] ; how many mons in group
	inc hl ; point to data
;================================
; Adding fishing encounter fix
;================================
.RandomLoop
	; Preserve fishing group pointer and monster count.
	; Random may modify registers we are using.
	push hl
	push bc
	call Random
	ld d, a
	pop bc
	pop hl

	; Check for a bite.
	; Bit 0 = 0 -> no bite
	; Bit 0 = 1 -> bite
	bit 0, d
	jr z, .noBite

	; Use bits 1-2 for the monster index
	ld a, d
	rrca
	and %11
	cp b
	jr nc, .RandomLoop ; retry if index >= number of mons

	; get the mon
	add a
	ld c, a
	ld b, $0
	add hl, bc

	; Store level/species directly into WRAM
	ld a, [hli]
	ld [wCurEnemyLVL], a

	ld a, [hl]
	ld [wCurOpponent], a

	ld e, $1 ; $1 if there's a bite
	ret

.noBite
	ld e, $0 ; $0 if no bite
	ret
;	ld e, $0 ; no bite yet

; .RandomLoop
	; call Random
	; srl a
	; ret c ; 50% chance of no battle

	; and %11 ; 2-bit random number
	; cp b
	; jr nc, .RandomLoop ; if a is greater than the number of mons, regenerate

	; get the mon
	; add a
	; ld c, a
	; ld b, $0
	; add hl, bc
	; ld b, [hl] ; level
	; inc hl
	; ld c, [hl] ; species
	; ld e, $1 ; $1 if there's a bite
	; ret
;===========================

INCLUDE "data/wild/super_rod.asm"
