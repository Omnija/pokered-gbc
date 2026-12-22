ReadTrainer:

; don't change any moves in a link battle
	ld a, [wLinkState]
	and a
	ret nz

; set [wEnemyPartyCount] to 0, [wEnemyPartyMons] to FF
; XXX first is total enemy pokemon?
; XXX second is species of first pokemon?
	ld hl, wEnemyPartyCount
	xor a
	ld [hli], a
	dec a
	ld [hl], a

; get the pointer to trainer data for this class
	ld a, [wCurOpponent]
	sub OPP_ID_OFFSET + 1 ; convert value from pokemon to trainer
	add a
	ld hl, TrainerDataPointers
	ld c, a
	ld b, 0
	add hl, bc ; hl points to trainer class
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wTrainerNo]
	ld b, a
; At this point b contains the trainer number,
; and hl points to the trainer class.
; Our next task is to iterate through the trainers,
; decrementing b each time, until we get to the right one.
.outer
	dec b
	jr z, .IterateTrainer
.inner
	ld a, [hli]
	
;============================================
; Adding Individual Trainer Level and Moves
;============================================	
	cp -1 ; have we reached the end of the trainer data?
;	and a

	jr nz, .inner
	jr .outer

; if the first byte of trainer data is FF,
; - each pokemon has a specific level
;      (as opposed to the whole team being of the same level)
; - if [wLoneAttackNo] != 0, one pokemon on the team has a special move
; else the first byte is the level of every pokemon on the team
.IterateTrainer
;==========================================
; Adding Post-Champion gym leader rematch
;==========================================
	ld a, [wExtraFlags]
	bit 2, a
	jr z, .normalTrainerData

	ld a, [wGymLeaderNo]
	cp 9 ; Professor Oak
	jr z, .oakRematch
	
	
	dec a
	cp 8
	jr nc, .normalTrainerData

	add a
	push bc
	ld c, a
	ld b, 0
	ld hl, GymRematchDataPointers
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop bc

	jr .normalTrainerData

.oakRematch
	ld a, [wPlayerStarter]
	cp STARTER1 ; Charmander
	ld hl, ProfOakVenusaurData
	jr z, .normalTrainerData
	cp STARTER2 ; Squirtle
	ld hl, ProfOakCharizardData
	jr z, .normalTrainerData
	ld hl, ProfOakBlastoiseData

.normalTrainerData
;==========================================

;==================================
; Adding Individual Trainer Names
;==================================
	call SetCustomName
;============================================
; Adding Individual Trainer Level and Moves
;============================================
	ld a, [hli]
	cp LEVELS ; does the trainer have a level for each pokemon?
	jr z, .LevelsTrainer
	cp MOVES ; does the trainer have a level+moveset for each pokemon?
	jr z, .MovesTrainer

;	ld a, [hli]
;	cp $FF ; is the trainer special?
;	jr z, .SpecialTrainer ; if so, check for special moves

; ; if this code is being run,
; the trainer has a single level for all pokemon
	ld [wCurEnemyLVL], a
;=======================================
; Adding Rematch Trainer level scaling
;=======================================
    call ScaleRematchTrainerLevel
;=======================================

.LoopTrainerData
	ld a, [hli]

;============================================
; Adding Individual Trainer Level and Moves
;============================================	
	cp -1 ; have we reached the end of the trainer data?
	jp z, .FinishUp
;	and a ; have we reached the end of the trainer data?
;	jr z, .FinishUp

	ld [wcf91], a ; write species somewhere (XXX why?)
	ld a, ENEMY_PARTY_DATA
	ld [wMonDataLocation], a
	push hl
;=======================================
; Adding Rematch Trainer level scaling
;=======================================	
	farcall EvolveRematchTrainerMon
;=======================================
	call AddPartyMon
	pop hl
	jr .LoopTrainerData

;============================================
; Adding Individual Trainer Level and Moves
;============================================	
.LevelsTrainer
; if this code is being run, each pokemon has a specific level
; (as opposed to the whole team being of the same level)
	ld a, [hli]
	cp -1 ; have we reached the end of the trainer data?
	jr z, .FinishUp
	ld [wCurEnemyLVL], a
;=======================================
; Adding Rematch Trainer level scaling
;=======================================
	call ScaleRematchTrainerLevel
;=======================================
	ld a, [hli]
	ld [wcf91], a
	ld a, ENEMY_PARTY_DATA
	ld [wMonDataLocation], a
	push hl
	call AddPartyMon
	pop hl
	jr .LevelsTrainer

.MovesTrainer
; if this code is being run, each pokemon has a specific level and moveset
; (as opposed to the whole team having their default movesets)
	ld a, [hli]
	cp -1 ; have we reached the end of the trainer data?
	jr z, .FinishUp
	ld [wCurEnemyLVL], a
	ld a, [hli]
	ld [wcf91], a
	ld a, ENEMY_PARTY_DATA
	ld [wMonDataLocation], a
	push hl
	call AddPartyMon
	ld a, [wEnemyPartyCount] ; which mon is this?
	dec a
	ld hl, wEnemyMon1Moves
	ld bc, wEnemyMon2 - wEnemyMon1
	call AddNTimes
	ld d, h
	ld e, l ; de now holds this mon's moves
	pop hl ; get our spot back in the party data
	ld b, NUM_MOVES
.AddMoveLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .AddMoveLoop
	jr .MovesTrainer
	
;.SpecialTrainer
; if this code is being run:
; - each pokemon has a specific level
;      (as opposed to the whole team being of the same level)
; - if [wLoneAttackNo] != 0, one pokemon on the team has a special move
;	ld a, [hli]
;	and a ; have we reached the end of the trainer data?
;	jr z, .AddLoneMove
;	ld [wCurEnemyLVL], a
;	ld a, [hli]
;	ld [wcf91], a
;	ld a, ENEMY_PARTY_DATA
;	ld [wMonDataLocation], a
;	push hl
;	call AddPartyMon
;	pop hl
;	jr .SpecialTrainer
;.AddLoneMove
; does the trainer have a single monster with a different move?
;	ld a, [wLoneAttackNo] ; Brock is 01, Misty is 02, Erika is 04, etc
;	and a
;	jr z, .AddTeamMove
;	dec a
;	add a
;	ld c, a
;	ld b, 0
;	ld hl, LoneMoves
;	add hl, bc
;	ld a, [hli]
;	ld d, [hl]
;	ld hl, wEnemyMon1Moves + 2
;	ld bc, wEnemyMon2 - wEnemyMon1
;	call AddNTimes
;	ld [hl], d
;	jr .FinishUp
;.AddTeamMove
; check if our trainer's team has special moves

; get trainer class number
;	ld a, [wCurOpponent]
;	sub OPP_ID_OFFSET
;	ld b, a
;	ld hl, TeamMoves

; iterate through entries in TeamMoves, checking each for our trainer class
;.IterateTeamMoves
;	ld a, [hli]
;	cp b
;	jr z, .GiveTeamMoves ; is there a match?
;	inc hl ; if not, go to the next entry
;	inc a
;	jr nz, .IterateTeamMoves

; no matches found. is this trainer champion rival?
;	ld a, b
;	cp RIVAL3
;	jr z, .ChampionRival
;	jr .FinishUp ; nope
;.GiveTeamMoves
;	ld a, [hl]
;	ld [wEnemyMon5Moves + 2], a
;	jr .FinishUp
;.ChampionRival ; give moves to his team

; pidgeot
;	ld a, SKY_ATTACK
;	ld [wEnemyMon1Moves + 2], a

; starter
;	ld a, [wRivalStarter]
;	cp STARTER3
;	ld b, MEGA_DRAIN
;	jr z, .GiveStarterMove
;	cp STARTER1
;	ld b, FIRE_BLAST
;	jr z, .GiveStarterMove
;	ld b, BLIZZARD ; must be squirtle
;.GiveStarterMove
;	ld a, b
;	ld [wEnemyMon6Moves + 2], a

.FinishUp
;=======================================
; Adding Rematch Trainer level scaling
;=======================================
    ld hl, wExtraFlags
    res 2, [hl]
;=======================================
; clear wAmountMoneyWon addresses
	xor a
	ld de, wAmountMoneyWon
	ld [de], a
	inc de
	ld [de], a
	inc de
	ld [de], a
	ld a, [wCurEnemyLVL]
	ld b, a
.LastLoop
; update wAmountMoneyWon addresses (money to win) based on enemy's level
	ld hl, wTrainerBaseMoney + 1
	ld c, 2 ; wAmountMoneyWon is a 3-byte number
	push bc
	predef AddBCDPredef
	pop bc
	inc de
	inc de
	dec b
	jr nz, .LastLoop ; repeat wCurEnemyLVL times
	ret

;=================================
; Adding Individual Trainer DV's
;=================================
GetTrainerMonDVs:: ; called from engine/battle/core.asm
	ld a, [wTrainerClass]
	dec a
	ld c, a
	ld b, 0
	ld hl, TrainerClassDVs
	add hl, bc
	add hl, bc
	ld de, wTempDVs
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	ret

INCLUDE "data/trainers/trainer_dvs.asm"

;=======================================
; Adding Rematch Trainer level scaling
; Scale trainer levels for accepted rematches
; +5 levels per earned Badge, max level 100
; Gym leaders remain unchanged
;============================================
ScaleRematchTrainerLevel:
    ld a, [wExtraFlags]
    bit 2, a
    ret z

    ; Don't scale gym leaders
    ld a, [wGymLeaderNo]
    and a
    ret nz

    push bc
    push de
    push hl

    ; Count earned Badges
    ld a, [wObtainedBadges]
    ld b, a
    ld c, 0
    ld d, 8
.countBadges
    srl b
    jr nc, .nextBadge
    ld a, c
    add 5
    ld c, a
.nextBadge
    dec d
    jr nz, .countBadges

    ; Add the level bonus and cap at MAX_LEVEL
    ld a, [wCurEnemyLVL]
    add c
    cp MAX_LEVEL + 1
    jr c, .storeLevel
    ld a, MAX_LEVEL
.storeLevel
    ld [wCurEnemyLVL], a

    pop hl
    pop de
    pop bc
    ret
;============================================

;==========================================
; Adding Post-Champion gym leader rematch
;==========================================
GymRematchDataPointers:
	dw BrockRematchData
	dw MistyRematchData
	dw LtSurgeRematchData
	dw ErikaRematchData
	dw KogaRematchData
	dw SabrinaRematchData
	dw BlaineRematchData
	dw GiovanniRematchData
;==========================================
