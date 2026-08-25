IncrementDayCareMonExp:
	ld a, [wDayCareInUse]
	and a
	ret z
	
;==================================
; Adding Daycare EXP Scaling
;==================================
	; EXP per step = current level / 2
	ld a, [wDayCareMonBoxLevel]
	srl a
	jr nz, .gotExp
	inc a			; Lv 1 still gets +1 EXP

.gotExp
	ld hl, wDayCareMonExp + 2
	add [hl]
	ld [hl], a
	ret nc

	; Carry to middle byte
	dec hl
	inc [hl]
	ret nz

	; Carry to high byte
	dec hl
	inc [hl]
	ret
	
	; ld hl, wDayCareMonExp + 2
	; inc [hl]
	; ret nz
	; dec hl
	; inc [hl]
	; ret nz
	; dec hl
	; inc [hl]
	; ld a, [hl]
	; cp $50
	; ret c
	; ld a, $50
	; ld [hl], a
	; ret
;==================================
