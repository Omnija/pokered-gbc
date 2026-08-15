;============================================
; Adding Breeding System
; Modified version of Mateo breeding system
; wdaycareinuse
; 0 if no pokemon is in the daycare
; 1 if pokemon is in the daycare
; 2 if egg is waiting in daycare
;============================================
DayCareManScript::
    ld a, [wDayCareInUse]
    
    ; Check if state is $02 (Egg is waiting)
    cp $02
    jp z, .eggReady

    ; Check if state is $01 (Pokémon is inside, counting steps)
    cp $01
    jp z, .gettingAlong

    ; State is $00 (No Pokémon deposited yet)
    ld hl, DayCareManNoMonText     ; "Come back and see me later."
    call PrintText
    ret

.gettingAlong
    ld hl, DayCareManGettingAlongText ; "They seem to be getting along ok..."
    call PrintText
    ret

.eggReady
    ; Check if party has room for the egg
    ld a, [wPartyCount]
    cp PARTY_LENGTH
    jp z, .partyFull

    ld hl, DayCareManEggReadyText  ; "It looks like they had an egg! Do you want it?"
    call PrintText
    call YesNoChoice
    ld a, [wCurrentMenuItem]
    and a
    jp nz, .declinedEgg

    ; Player accepted the egg!
    call GetBabyID                 ; Reads entry from table, stores ID in register b
    ld c, $5                       ; Level 5 baby
    call GivePokemon
    call SetupBabymonStats

    ; Egg taken! Set state back to $01 so the parent stays and counts steps for the next egg
    ld a, $01
    ld [wDayCareInUse], a
    
    ld hl, DayCareManTookEggText   ; "Here's your egg!"
    call PrintText
    ret

.declinedEgg
    ; Player said No to taking the egg right now. Ask if they want to discard it or keep it.
    ld hl, DayCareAskDiscardEggText  ; "Do you want to discard this egg?" (or similar)
    call PrintText
    call YesNoChoice
    ld a, [wCurrentMenuItem]
    and a
    jr nz, .saveEggForLater         ; If they choose NO to discarding, they save it!

    ; Player chose to DISCARD the egg. Reset state to $01 so they start counting steps for a new one.
    ld a, $01
    ld [wDayCareInUse], a
    ld hl, DayCareEggDiscardedText   ; "Okay, I'll let them make a new one."
    call PrintText
    ret

.saveEggForLater
    ; Player chose to KEEP the egg waiting. Leave state as $02 so he keeps asking next time.
    ld hl, DayCareEggSavedText       ; "Alright, I'll hold onto it for you."
    call PrintText
    ret

.partyFull
    ld hl, DayCareNoRoomForMonText ; Re-use vanilla text: "You have no room for any more Pokémon!"
    call PrintText
    ret

GetBabyID: ; Read the table to determine which baby the Pokemon had
    ld a, [wDayCareMonSpecies]
    dec a
    ld c, a
    ld b, 0
    ld hl, BreedingList
    add hl,bc
    ld a, [hl]
    ld b, a
    ret

SetupBabymonStats: ; Inherit stuff from the parents, currently just DVs for now
;===================================
; Generate fresh random Ditto DVs for this breeding
;===================================
    call Random
    ld [wTempDittoDVs], a
    call Random
    ld [wTempDittoDVs + 1], a
;===================================

    ; Get base pointer to the baby (last Pokémon in party)
    ld a, [wPartyCount]
    dec a
    ld bc, wPartyMon2 - wPartyMon1
    ld hl, wPartyMon1
    call AddNTimes

    push hl ; Save base pointer to baby

    ; Point HL to the baby's DVs
    ld bc, wPartyMon1DVs - wPartyMon1
    add hl, bc

    ; Determine which DVs come from which parents
    call Random
    bit 1, a
    jr nz, .parents2

.parents1
    ; First DV from Day Care Pokémon
    ld a, [wDayCareMonDVs]
    ld [hli], a

    ; Second DV from randomly generated Ditto
    ld a, [wTempDittoDVs + 1]
    ld [hld], a

    jr .doneCopyingDVs

.parents2
    ; First DV from randomly generated Ditto
    ld a, [wTempDittoDVs]
    ld [hli], a

    ; Second DV from Day Care Pokémon
    ld a, [wDayCareMonDVs + 1]
    ld [hld], a

.doneCopyingDVs
    ; Determine if we will randomly overwrite one of the copied DV bytes
    ld a, [hRandomAdd]
    bit 3, a
    jr nz, .skipNewDVs

    ; Determine which DV byte to overwrite
    ld a, [hRandomSub]
    bit 0, a
    jr z, .firstDVbyte
    inc hl

.firstDVbyte
    ld a, [hRandomSub]
    ld [hl], a

.skipNewDVs
    ; Recalculate stats with the new DVs
    pop hl ; Restore baby's base pointer
    push hl ; Save it for the HP step

    ; DE = baby's Stats / Max HP
    push hl
    ld bc, wPartyMon1Stats - wPartyMon1
    add hl, bc
    ld d, h
    ld e, l
    pop hl

    ; HL = baby's Exp + 2
    ld bc, (wPartyMon1Exp + 2) - wPartyMon1
    add hl, bc

    ld b, 0
    call CalcStats

    ; Set HP equal to the new Max HP
    pop hl ; Restore baby's base pointer

    ; DE = baby's HP
    push hl
    ld bc, wPartyMon1HP - wPartyMon1
    add hl, bc
    ld d, h
    ld e, l
    pop hl

    ; HL = baby's Max HP
    ld bc, wPartyMon1MaxHP - wPartyMon1
    add hl, bc

    ; Copy Max HP to HP
    ld a, [hli]
    ld [de], a
    inc de
    ld a, [hl]
    ld [de], a
    ret

INCLUDE "data/pokemon/breeding/breeding_list.asm"  

DayCareManNoMonText:
    text "Come back and see"
    line "me later."
    done

DayCareManGettingAlongText:
    text "They seem to be"
    line "getting along ok."
    done

DayCareManEggReadyText:
    text "It looks like they"
    line "had an egg!"
    cont "Do you want it?"
    done

DayCareManTookEggText:
    text "Here's your egg!"
    line "Take good care of it."
    done

DayCareManDeclinedText:
    text "Oh, alright then."
    done

DayCareNoRoomForMonText:
    text_far _DayCareNoRoomForMonText
    text_end

DayCareAskDiscardEggText:
    text "Oh? Do you want to"
    line "discard this egg?"
    done

DayCareEggDiscardedText:
    text "Okay, I'll let them"
    line "start over."
    done

DayCareEggSavedText:
    text "Alright, I'll hold"
    line "onto it for you."
    done
