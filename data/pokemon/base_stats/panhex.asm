	db DEX_PANHEX ; pokedex id

	db  85,  95,  75,  70, 85
	;   hp  atk  def  spd  spc

	db GHOST, GHOST ; type
	db 190 ; catch rate
	db 95 ; base exp

	INCBIN "gfx/pokemon/front/panhex.pic", 0, 1 ; sprite dimensions
	dw PanhexPicFront, PanhexPicBack

	db LICK, CONFUSE_RAY, SCRATCH, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm MEGA_PUNCH, MEGA_KICK, TOXIC, BODY_SLAM, TAKE_DOWN, \
	     DOUBLE_EDGE, SUBMISSION, COUNTER, SEISMIC_TOSS, RAGE, \
	     PSYCHIC_M, MIMIC, DOUBLE_TEAM, BIDE, METRONOME, \
	     SKULL_BASH, REST, PSYWAVE, SUBSTITUTE, STRENGTH
	; end

	db BANK(PanhexPicFront)
