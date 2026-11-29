	db DEX_PINPAN ; pokedex id

	db  55,  65,  55,  45, 60
	;   hp  atk  def  spd  spc

	db GHOST, GHOST ; type
	db 190 ; catch rate
	db 95 ; base exp

	INCBIN "gfx/pokemon/front/pinpan.pic", 0, 1 ; sprite dimensions
	dw PinpanPicFront, PinpanPicBack

	db LICK, CONFUSE_RAY, SCRATCH, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm MEGA_PUNCH, MEGA_KICK, TOXIC, BODY_SLAM, TAKE_DOWN, \
	     DOUBLE_EDGE, SUBMISSION, COUNTER, SEISMIC_TOSS, RAGE, \
	     PSYCHIC_M, MIMIC, DOUBLE_TEAM, BIDE, METRONOME, \
	     SKULL_BASH, REST, PSYWAVE, SUBSTITUTE, STRENGTH
	; end

	db BANK(PinpanPicFront)
