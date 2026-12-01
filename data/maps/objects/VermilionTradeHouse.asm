VermilionTradeHouse_Object:
	db $a ; border block

	def_warps
	warp  2,  7, 7, LAST_MAP
	warp  3,  7, 7, LAST_MAP

	def_signs

	def_objects
	object SPRITE_LITTLE_GIRL, 3, 5, STAY, UP, 1 ; person
	object SPRITE_SCIENTIST, 7, 2, STAY, UP,  2	; move tutor
	
	def_warps_to VERMILION_TRADE_HOUSE
