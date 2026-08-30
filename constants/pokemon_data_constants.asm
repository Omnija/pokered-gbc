PARTY_LENGTH EQU 6

MONS_PER_BOX EQU 20
NUM_BOXES    EQU 12

HOF_MON           EQU $10
HOF_TEAM          EQU PARTY_LENGTH * HOF_MON
HOF_TEAM_CAPACITY EQU 50


; mon data locations
; Note that some values are not supported by all functions that use these values.
	const_def
	const PLAYER_PARTY_DATA ; 0
	const ENEMY_PARTY_DATA  ; 1
	const BOX_DATA          ; 2
	const DAYCARE_DATA      ; 3
	const BATTLE_MON_DATA   ; 4


; See data/pokemon/evos_moves.asm

; Evolution types
	const_def 1
	const EV_LEVEL ; 1
	const EV_ITEM  ; 2
	const EV_TRADE ; 3	
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding Map/Move Evolutions - Mateo
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	const EV_MAP   ; 4
	const EV_MOVE  ; 5
;====================================
; Adding day and night evolutions
;====================================
	const EV_NIGHT ; 6
	const EV_DAY   ; 7
;====================================
	
;====================================
; Adding the Evolution Moves System
;====================================
EVOLUTION_MOVE EQU 254 
;====================================
; Adding more evolution per pkmn
;====================================
MAX_EVOLUTIONS EQU 8
;MAX_EVOLUTIONS EQU 3
;====================================
EVOLUTION_SIZE EQU 4

; wMonHGrowthRate values
; GrowthRateTable indexes (see data/growth_rates.asm)
	const_def
	const GROWTH_MEDIUM_FAST
	const GROWTH_SLIGHTLY_FAST
	const GROWTH_SLIGHTLY_SLOW
	const GROWTH_MEDIUM_SLOW
	const GROWTH_FAST
	const GROWTH_SLOW

;==============================
; Adding modernized EV system
;==============================
DEF MAX_EV EQU 252
DEF MAX_TOTAL_EV EQU 504
;==============================
