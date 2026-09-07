UpdateSprites::
	ld a, [wUpdateSpritesEnabled]
	dec a
	ret nz
;===========================================
; OAM updates can be interrupted by V-Blank
;===========================================
	ld hl, hClearLetterPrintingDelayFlags
	set 7, [hl]
;===========================================
	homecall _UpdateSprites
;===========================================
; OAM updates can be interrupted by V-Blank
;===========================================
	ld hl, hClearLetterPrintingDelayFlags
	res 7, [hl]
;===========================================
	ret
