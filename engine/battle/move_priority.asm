;==============================
; Adding move priority system
;==============================
HandleMovePriority::
; This subroutine modifies registers a, hl, bc, and de
; The player's priority value will be stored in register c and 
; the enemy's priority value will be stored in register e.
; These values will be compared after the 'ret' instruction is called

        ld a, [wPlayerSelectedMove]
        ld b, a
        ld hl, PriorityMovesList
        ld c, 7           ; no priority is 7
.playerPriorityMoveLoop
        ld a, [hli]       ; load the move ID from priority list and 
                          ; increment address to the priority value address
        cp b              ; compare with move being used
        jr z, .playerUsingPriorityMove
        inc a             ; if at end of list: -1 + 1 = 0xFF + 0x01 = 0
        jr z, .noPlayerPriorityMove
        inc hl            ; increment address to the next move
        jr .playerPriorityMoveLoop
.playerUsingPriorityMove
        ld c, [hl]        ; get new priority value 
.noPlayerPriorityMove

; Now check enemy priority 
        ld a, [wEnemySelectedMove]
        ld d, a
        ld hl, PriorityMovesList
        ld e, 7           ; no priority is 7
.enemyPriorityMoveLoop
        ld a, [hli]       ; load the move ID from priority list and 
                          ; increment address to the priority value address
        cp d              ; compare with move being used
        jr z, .enemyUsingPriorityMove
        inc a             ; if at end of list: -1 + 1 = 0xFF + 0x01 = 0
        jr z, .noEnemyPriorityMove
        inc hl            ; increment address to the next move
        jr .enemyPriorityMoveLoop
.enemyUsingPriorityMove
        ld e, [hl]        ; get new priority value 
.noEnemyPriorityMove
        ret

INCLUDE "data/battle/priority_moves.asm"
;==============================
