DisplayEffectiveness:
	ld a, [wDamageMultipliers]
	and $7F
;==============================
; Adding dual type text fix
;==============================
	ret z  ; immune / no effect
;==============================
	cp $0A
	ret z
	ld hl, SuperEffectiveText
	jr nc, .done
	ld hl, NotVeryEffectiveText
.done
	jp PrintText

SuperEffectiveText:
	text_far _SuperEffectiveText
	text_end

NotVeryEffectiveText:
	text_far _NotVeryEffectiveText
	text_end
