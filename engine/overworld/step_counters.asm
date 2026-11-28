; =============================================
; Adding Step counter routines
; step counter, rematch, breeding
; =============================================
; One call to rule them all
; Trigger chains
CheckMovementStepTriggers::
	call IncrementMovementCounter
	call CheckTrainerRematches
	call CheckDayCareProgress
	ret

;Step counter 0-1024
IncrementMovementCounter::
	ld hl, wMovementCounter
	inc [hl]
	ret nz

	inc hl
	inc [hl]
	ret
;============================================
; Adding Rematch Trainer System
; Modified version of joes rematch system
; wextraflag 
; 1 A rematch is available after the 256-step check
; 2 Player accepted a rematch scale party
;============================================	
; Trainer rematch check [uses extra_flag bit 1]
CheckTrainerRematches::
    ; Check if low byte is 0 (meaning we hit a 256-step boundary)
    ld hl, wMovementCounter
    ld a, [hli]             ; Load low byte and advance hl to high byte
    and a
    ret nz                  ; If not 0, exit immediately
    
    ; Check if rematch is already active
    ld hl, wExtraFlags
    bit 1, [hl]
    ret nz                  ; If already ready, don't keep spamming it
    
    ; Block Elite 4 rematches UNTIL Champion is beaten
    ld a, [wCurMap]
    cp LORELEIS_ROOM
    jr c, .allow_rematch
    cp CHAMPIONS_ROOM + 1
    jr nc, .allow_rematch
    
    ; In Elite 4 - check if Champion is beaten
    CheckEvent EVENT_BEAT_CHAMPION_RIVAL
    ret z                   ; Not beaten - block rematch
    
.allow_rematch
    ; Every 256 steps - rematch ready
    ld hl, wExtraFlags
    set 1, [hl]             ; Bit 1 = rematch ready
    ret

;============================================
; Adding Breeding System
; Modified version of Mateo breeding system
; wdaycareinuse
; 0 if no pokemon is in the daycare
; 1 if pokemon is in the daycare
; 2 if egg is waiting in daycare
;============================================	
; Day care egg check [wdaycareinuse 0-2]
CheckDayCareProgress::
    ; Check if counter is at least $0400 (1024 steps)
    ld a, [wMovementCounter + 1]
    cp $04
    jr c, .not_ready        ; High byte < $04 -> Not ready
    jr nz, .ready           ; High byte > $04 -> Ready

    ; High byte is exactly $04. Check low byte.
    ld a, [wMovementCounter]
    and a
    jr nz, .ready           ; If low byte != 0 (e.g. $0401), past threshold -> Ready!
    ; Fall through means exact match ($0400) -> Ready!

.ready
    ; Reset movement counter
    xor a
    ld [wMovementCounter], a
    ld [wMovementCounter + 1], a

    ; A Pokémon must actually be in the Day Care and counting steps ($01)
    ld a, [wDayCareInUse]
    cp $01
    ret nz                  ; If empty ($00) or egg already waiting ($02), do nothing

    ; Update state to $02 (Egg is waiting)
    ld a, $02
    ld [wDayCareInUse], a
    ret

.not_ready
    ret
	