	db DEX_HOPNEKO ; pokedex id

	db  40,  55,  40,  65,  35
	;   hp  atk  def  spd  spc

	db GRASS, DARK ; type
	db 255 ; catch rate
	db 78 ; base exp

	INCBIN "gfx/pokemon/front/hopneko.pic", 0, 1 ; sprite dimensions
	dw HopnekoPicFront, HopnekoPicBack

	db ABSORB, NO_MOVE, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm SWORDS_DANCE, TOXIC,        TAKE_DOWN,    DOUBLE_EDGE,  RAGE,         \
	     MEGA_DRAIN,   SOLARBEAM,    MIMIC,        DOUBLE_TEAM,  REFLECT,      \
	     BIDE,         REST,         SUBSTITUTE,   CUT
	; end

	db BANK(HopnekoPicFront)
