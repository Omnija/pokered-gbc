;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding move priority system
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Since Generation IV, the move priority ranges from -7 to 5.
; To avoid working with negative numbers, we shift the priority 
; range to be from 0 to 12.
PriorityMovesList:
		db WHIRLWIND,	   1
		db ROAR,		   1
        db COUNTER,        2
		db BIDE,           8
		db SUCKER_PUNCH,   8
		db ICE_SHARD,	   8
		db MACH_PUNCH,	   8
	    db BULLET_PUNCH,   8
        db QUICK_ATTACK,   8
       	db EXTREME_SPEED,  10
        db -1 ; end
		