; Note: after calling this, you may need to set W2_ForceBGPUpdate/ForceOBPUpdate to nonzero.
; d = palette to load (see constants/palette_constants.), e = palette index
LoadSGBPalette:
	ldh a, [rSVBK]
	ld b, a
	ld a, 2
	ldh [rSVBK], a
	push bc

	ld a, e
	ld l, d
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, SuperPalettes
	add hl, de

	ld de, W2_BgPaletteData
	jr startPaletteTransfer

LoadSGBPalette_Sprite:
	ldh a, [rSVBK]
	ld b, a
	ld a, 2
	ldh [rSVBK], a
	push bc
	
	ld a, e
	ld l, d
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, SuperPalettes
	add hl, de

	ld de, W2_BgPaletteData + $40

startPaletteTransfer:
	add a
	add a
	add a
	add e
	ld e, a
	ld b, 8

.palLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .palLoop

	pop af
	ldh [rSVBK], a
	ret

; ========================================
; New function for LoadSGBPalettes Shiny
; ========================================
LoadSGBPalette_Shiny:
; SKIP SHINY IF NOT A POKEMON PALETTE
; (Palette IDs >= NUM_MON_PALETTES are trainers/other)
    ld a, d
    cp NUM_MON_PALETTES
    jr nc, .skipShiny
; ==================================

    ldh a, [rSVBK]
    push af
    ld a, 2
    ldh [rSVBK], a
    ld b, e
    ld l, d
    ld h, 0
    add hl, hl
    add hl, hl
    add hl, hl
    ld de, SuperPalettes
    add hl, de
    push de
    ld de, NUM_MON_PALETTES * 8
    add hl, de
    pop de
    ld a, b
    ld de, W2_BgPaletteData
    add a
    add a
    add a
    add e
    ld e, a
    ld b, 8
.palLoopShiny
    ld a, [hli]
    ld [de], a
    inc de
    dec b
    jr nz, .palLoopShiny
    pop af
    ldh [rSVBK], a
    ret
	
.skipShiny
    call LoadSGBPalette
    ret
	

INCLUDE "data/sgb/sgb_palettes.asm"
