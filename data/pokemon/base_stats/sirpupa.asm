	db DEX_SIRPUPA ; pokedex id

	db  60,  70,  75,  60,  45
	;   hp  atk  def  spd  spc

	db BUG, DARK ; type
	db 120 ; catch rate
	db 71 ; base exp

	INCBIN "gfx/pokemon/front/sirpupa.pic", 0, 1 ; sprite dimensions
	dw SirpupaPicFront, SirpupaPicBack

	db HARDEN, NO_MOVE, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm
	; end

	db BANK(SirpupaPicFront)
