	db DEX_SKIPNEKO ; pokedex id

	db  55,  75,  50,  85, 45
	;   hp  atk  def  spd  spc

	db GRASS, DARK ; type
	db 120 ; catch rate
	db 132 ; base exp

	INCBIN "gfx/pokemon/front/skipneko.pic", 0, 1 ; sprite dimensions
	dw SkipnekoPicFront, SkipnekoPicBack

	db ABSORB, POISONPOWDER, STUN_SPORE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm SWORDS_DANCE, TOXIC,        TAKE_DOWN,    DOUBLE_EDGE,  RAGE,         \
	     MEGA_DRAIN,   SOLARBEAM,    MIMIC,        DOUBLE_TEAM,  REFLECT,      \
	     BIDE,         REST,         SUBSTITUTE,   CUT
	; end

	db BANK(SkipnekoPicFront)
