VermilionDock_Object:
	db $f ; border block

	def_warps
	warp 14,  0, 5, LAST_MAP
	warp 14,  2, 1, SS_ANNE_1F

	def_signs

	def_objects
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding Mew under the truck
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;	
	object SPRITE_MONSTER, 21,  0, STAY, DOWN, 2, MEW, 70 | OW_POKEMON

	def_warps_to VERMILION_DOCK
