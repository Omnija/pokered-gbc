	db DEX_GRUBLET ; pokedex id

	db  45,  50,  50,  45,  40
	;   hp  atk  def  spd  spc

	db BUG, DARK ; type
	db 255 ; catch rate
	db 52 ; base exp

	INCBIN "gfx/pokemon/front/grublet.pic", 0, 1 ; sprite dimensions
	dw GrubletPicFront, GrubletPicBack

	db POISON_STING, STRING_SHOT, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm
	; end

	db BANK(GrubletPicFront)
