	db DEX_MOGURADOS ; pokedex id

	db  110, 120, 90, 65, 75
	;   hp  atk  def  spd  spc

	db GROUND, DRAGON ; type
	db 45 ; catch rate
	db 214 ; base exp

	INCBIN "gfx/pokemon/front/mogurados.pic", 0, 1 ; sprite dimensions
	dw MoguradosPicFront, MoguradosPicBack

	db BITE, DRAGON_RAGE, LEER, BODY_SLAM ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC,        BODY_SLAM,    TAKE_DOWN,    DOUBLE_EDGE,  BUBBLEBEAM,   \
	     WATER_GUN,    ICE_BEAM,     BLIZZARD,     HYPER_BEAM,   RAGE,         \
	     DRAGON_RAGE,  THUNDERBOLT,  THUNDER,      MIMIC,        DOUBLE_TEAM,  \
	     REFLECT,      BIDE,         FIRE_BLAST,   SKULL_BASH,   REST,         \
	     SUBSTITUTE,   SURF,         STRENGTH
	; end

	db BANK(MoguradosPicFront)
