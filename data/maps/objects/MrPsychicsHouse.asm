MrPsychicsHouse_Object:
	db $a ; border block

	def_warps
	warp  2,  7, 7, LAST_MAP
	warp  3,  7, 7, LAST_MAP

	def_signs

	def_objects
	object SPRITE_FISHING_GURU, 5, 3, STAY, LEFT, 1 		; person
	object SPRITE_SUPER_NERD, 5, 6, WALK, ANY_DIR, 2		; move deleter
	object SPRITE_SUPER_NERD, 4, 1, WALK, ANY_DIR, 3		; move relearner
	object SPRITE_SCIENTIST, 0, 2, STAY, UP, 4				; move tutor

	def_warps_to MR_PSYCHICS_HOUSE
