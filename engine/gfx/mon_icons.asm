AnimatePartyMon_ForceSpeed1:
;================================
; Adding debug naming sprite fix
;================================
    ld a, [wNamingScreenType]
    cp NAME_MON_SCREEN
    ret nz
;================================
	xor a
	ld [wCurrentMenuItem], a
	ld b, a
	inc a
	jr GetAnimationSpeed

; wPartyMenuHPBarColors contains the party mon's health bar colors
; 0: green
; 1: yellow
; 2: red
AnimatePartyMon::
	ld hl, wPartyMenuHPBarColors
	ld a, [wCurrentMenuItem]
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]

GetAnimationSpeed:
	ld c, a
	ld hl, PartyMonSpeeds
	add hl, bc
	ld a, [wOnSGB]
	xor $1
	add [hl]
	ld c, a
	add a
	ld b, a
	ld a, [wAnimCounter]
	and a
	jr z, .resetSprites
	cp c
	jr z, .animateSprite
.incTimer
	inc a
	cp b
	jr nz, .skipResetTimer
	xor a ; reset timer
.skipResetTimer
	ld [wAnimCounter], a
	jp DelayFrame
.resetSprites
	push bc
	ld hl, wMonPartySpritesSavedOAM
	ld de, wOAMBuffer
	ld bc, $60
	call CopyData
	pop bc
	xor a
	jr .incTimer
.animateSprite
	push bc
	ld hl, wOAMBuffer + $02 ; OAM tile id
	ld bc, $10
	ld a, [wCurrentMenuItem]
	call AddNTimes
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding All Unique Party Menu Sprite Icons
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;	ld c, ICONOFFSET
;	ld a, [hl]
;	cp ICON_BALL << 2
;	jr z, .editCoords
;	cp ICON_HELIX << 2
;	jr nz, .editTileIDS
; ICON_BALL and ICON_HELIX only shake up and down
;.editCoords
;	dec hl
;	dec hl ; dec hl to the OAM y coord
;	ld c, $1 ; amount to increase the y coord by
; otherwise, load a second sprite frame
;.editTileIDS
	ld c, $2

	ld b, $4
	ld de, $4
.loop
	ld a, [hl]
	add c
	ld [hl], a
	add hl, de
	dec b
	jr nz, .loop
	pop bc
	ld a, c
	jr .incTimer

; Party mon animations cycle between 2 frames.
; The members of the PartyMonSpeeds array specify the number of V-blanks
; that each frame lasts for green HP, yellow HP, and red HP in order.
; On the naming screen, the yellow HP speed is always used.
PartyMonSpeeds:
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding All Unique Party Menu Sprite Icons
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;	db 5, 16, 32
	db 10, 24, 32

LoadMonPartySpriteGfx:
; Load mon party sprite tile patterns into VRAM during V-blank.
	ld hl, MonPartySpritePointers
	ld a, $1c

LoadAnimSpriteGfx:
; Load animated sprite tile patterns into VRAM during V-blank. hl is the address
; of an array of structures that contain arguments for CopyVideoData and a is
; the number of structures in the array.
	ld bc, $0
.loop
	push af
	push bc
	push hl
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call CopyVideoData
	pop hl
	pop bc
	ld a, $6
	add c
	ld c, a
	pop af
	dec a
	jr nz, .loop
	ret

LoadMonPartySpriteGfxWithLCDDisabled:
; Load mon party sprite tile patterns into VRAM immediately by disabling the
; LCD.
	call DisableLCD
	ld hl, MonPartySpritePointers
	ld a, $1c
	ld bc, $0
.loop
	push af
	push bc
	push hl
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	push de
	ld a, [hli]
	ld c, a
	swap c
	ld b, $0
	ld a, [hli]
	ld e, [hl]
	inc hl
	ld d, [hl]
	pop hl
	call FarCopyData2
	pop hl
	pop bc
	ld a, $6
	add c
	ld c, a
	pop af
	dec a
	jr nz, .loop
	jp EnableLCD

INCLUDE "data/icon_pointers.asm"

WriteMonPartySpriteOAMByPartyIndex:
; Write OAM blocks for the party mon in [hPartyMonIndex].
	push hl
	push de
	push bc
	ldh a, [hPartyMonIndex]
	ld hl, wPartySpecies
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	call GetPartyMonSpriteID
	ld [wOAMBaseTile], a
	call WriteMonPartySpriteOAM
	pop bc
	pop de
	pop hl
	ret

WriteMonPartySpriteOAMBySpecies:
; Write OAM blocks for the party sprite of the species in
; [wMonPartySpriteSpecies].
	xor a
	ldh [hPartyMonIndex], a
	ld a, [wMonPartySpriteSpecies]
	call GetPartyMonSpriteID
	ld [wOAMBaseTile], a
	jr WriteMonPartySpriteOAM

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Removing unused function
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;UnusedPartyMonSpriteFunction:
; This function is unused and doesn't appear to do anything useful. It looks
; like it may have been intended to load the tile patterns and OAM data for
; the mon party sprite associated with the species in [wcf91].
; However, its calculations are off and it loads garbage data.
;	ld a, [wcf91]
;	call GetPartyMonSpriteID
;	push af
;	ld hl, vSprites tile $00
;	call .LoadTilePatterns
;	pop af
;	add $54
;	ld hl, vSprites tile $04
;	call .LoadTilePatterns
;	xor a
;	ld [wMonPartySpriteSpecies], a
;	jr WriteMonPartySpriteOAMBySpecies

;.LoadTilePatterns
;	push hl
;	add a
;	ld c, a
;	ld b, 0
;	ld hl, MonPartySpritePointers
;	add hl, bc
;	add hl, bc
;	add hl, bc
;	ld a, [hli]
;	ld e, a
;	ld a, [hli]
;	ld d, a
;	ld a, [hli]
;	ld c, a
;	ld a, [hli]
;	ld b, a
;	pop hl
;	jp CopyVideoData
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

WriteMonPartySpriteOAM:
; Write the OAM blocks for the first animation frame into the OAM buffer and
; make a copy at wMonPartySpritesSavedOAM.
	push af
	ld c, $10
	ld h, HIGH(wOAMBuffer)
	ldh a, [hPartyMonIndex]
	swap a
	ld l, a
	add $10
	ld b, a
	pop af
	cp ICON_HELIX << 2
	jr z, .helix
	call WriteSymmetricMonPartySpriteOAM
	jr .makeCopy
.helix
	call WriteAsymmetricMonPartySpriteOAM
; Make a copy of the OAM buffer with the first animation frame written so that
; we can flip back to it from the second frame by copying it back.
.makeCopy
	ld hl, wOAMBuffer
	ld de, wMonPartySpritesSavedOAM
	ld bc, $60
	jp CopyData

GetPartyMonSpriteID:
	ld [wd11e], a
	predef IndexToPokedex
	ld a, [wd11e]
	ld c, a
	dec a
	srl a
	ld hl, MonPartyData
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	bit 0, c
	jr nz, .skipSwap
	swap a ; use lower nybble if pokedex num is even
.skipSwap
	and $f0
	srl a ; value == ICON constant << 2
	srl a
	ret

INCLUDE "data/pokemon/menu_icons.asm"

INC_FRAME_1 EQUS "0, $20"
INC_FRAME_2 EQUS "$20, $20"

BugIconFrame1:       INCBIN "gfx/icons/bug.2bpp", INC_FRAME_1
PlantIconFrame1:     INCBIN "gfx/icons/plant.2bpp", INC_FRAME_1
BugIconFrame2:       INCBIN "gfx/icons/bug.2bpp", INC_FRAME_2
PlantIconFrame2:     INCBIN "gfx/icons/plant.2bpp", INC_FRAME_2
SnakeIconFrame1:     INCBIN "gfx/icons/snake.2bpp", INC_FRAME_1
QuadrupedIconFrame1: INCBIN "gfx/icons/quadruped.2bpp", INC_FRAME_1
SnakeIconFrame2:     INCBIN "gfx/icons/snake.2bpp", INC_FRAME_2
QuadrupedIconFrame2: INCBIN "gfx/icons/quadruped.2bpp", INC_FRAME_2

TradeBubbleIconGFX:  INCBIN "gfx/trade/bubble.2bpp"


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Adding All Unique Party Menu Sprite Icons
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
PUSHS

SECTION "Party Mon Sprites Routines", ROMX

; load and place the party mon icon according to wMonPartySpriteSpecies
LoadSinglePartyMonSprite:
	; load into the start of VRAM
	call DisableLCD
	ld a, [wMonPartySpriteSpecies]
	ld de, vSprites
	call LoadPartyMonSprite
	call EnableLCD

	; place into the start of OAM
	ld a, [hPartyMonIndex]
	push af
	xor a
	ld [hPartyMonIndex], a
	call PlacePartyMonSprite
	pop af
	ld [hPartyMonIndex], a
	ret

; load the party mon icon for all mon in the party
LoadPartyMonSprites:
	call DisableLCD
	ld de, vSprites
	ld hl, wPartySpecies
.loop
	ld a, [hli]
	cp -1
	jr z, .done
	push hl
	call LoadPartyMonSprite
	pop hl
	jr .loop
.done
	jp EnableLCD

; copy the 8-tile icon for the mon in register a to de
LoadPartyMonSprite:
	push de

	ld [wd11e], a
	predef IndexToPokedex

	; hMultiplicand = pokedex number - 1
	xor a
	ld [hMultiplicand], a
	ld [hMultiplicand + 1], a
	ld a, [wd11e]
	dec a
	ld [hMultiplicand + 2], a

	; hMultiplier = icon size, in bytes
	ld a, 8 tiles
	ld [hMultiplier], a

	call Multiply

	; hl = icon offset
	ld a, [hProduct + 2]
	ld h, a
	ld a, [hProduct + 3]
	ld l, a

	; if offset < $4000, use first icon bank
	bit 6, h
	set 6, h
	ld a, BANK(PartyMonSprites)
	jr z, .gotBank

	; otherwise, use second icon bank
;	inc a
	; don't know how i managed to get this to work
	ld a, BANK(PartyMonSprites2)

.gotBank
	ld bc, 8 tiles
	pop de
	jp FarCopyData

; copy 1 full entry (16 bytes) from PartyMonOAM into wOAMBuffer according to hPartyMonIndex
; and backup wOAMBuffer into wMonPartySpritesSavedOAM
PlacePartyMonSprite:
	push hl
	push de
	push bc

	; bc = hPartyMonIndex * 16
	ld a, [hPartyMonIndex]
	add a
	add a
	add a
	add a
	ld c, a
	ld b, 0

	; de = destination address
	ld hl, wOAMBuffer
	add hl, bc
	ld d, h
	ld e, l

	; hl = source address
	ld hl, PartyMonOAM
	add hl, bc

	ld bc, 4 * 4
	call CopyData

	; make backup
	ld hl, wOAMBuffer
	ld de, wMonPartySpritesSavedOAM
	ld bc, 4 * 4 * PARTY_LENGTH
	call CopyData

	pop bc
	pop de
	pop hl
	ret

PartyMonOAM:
	db $10, $10, $00, $00
	db $10, $18, $01, $00
	db $18, $10, $04, $00
	db $18, $18, $05, $00

	db $20, $10, $08, $00
	db $20, $18, $09, $00
	db $28, $10, $0c, $00
	db $28, $18, $0d, $00

	db $30, $10, $10, $00
	db $30, $18, $11, $00
	db $38, $10, $14, $00
	db $38, $18, $15, $00

	db $40, $10, $18, $00
	db $40, $18, $19, $00
	db $48, $10, $1c, $00
	db $48, $18, $1d, $00

	db $50, $10, $20, $00
	db $50, $18, $21, $00
	db $58, $10, $24, $00
	db $58, $18, $25, $00

	db $60, $10, $28, $00
	db $60, $18, $29, $00
	db $68, $10, $2c, $00
	db $68, $18, $2d, $00


SECTION "Party Mon Sprites Gfx 1", ROMX

PartyMonSprites:
;INCBIN "gfx/icons/party_mon_sprites.2bpp", $0, $4000
;INCBIN "gfx/icons/pokemon/null.2bpp"		; null
INCBIN "gfx/icons/pokemon/bulbasaur.2bpp"   ; bulbasaur
INCBIN "gfx/icons/pokemon/ivysaur.2bpp"     ; ivysaur
INCBIN "gfx/icons/pokemon/venusaur.2bpp"    ; venusaur
INCBIN "gfx/icons/pokemon/droserasaur.2bpp"    ; droserasaur
INCBIN "gfx/icons/pokemon/charmander.2bpp"  ; charmander
INCBIN "gfx/icons/pokemon/charmeleon.2bpp"  ; charmeleon
INCBIN "gfx/icons/pokemon/charizard.2bpp"   ; charizard
INCBIN "gfx/icons/pokemon/temp.2bpp"   ; charilisk
INCBIN "gfx/icons/pokemon/squirtle.2bpp"    ; squirtle
INCBIN "gfx/icons/pokemon/wartortle.2bpp"   ; wartortle
INCBIN "gfx/icons/pokemon/blastoise.2bpp"   ; blastoise
INCBIN "gfx/icons/pokemon/temp.2bpp"  ; spiritoise
INCBIN "gfx/icons/pokemon/caterpie.2bpp"    ; caterpie
INCBIN "gfx/icons/pokemon/metapod.2bpp"     ; metapod
INCBIN "gfx/icons/pokemon/butterfree.2bpp"  ; butterfree
INCBIN "gfx/icons/pokemon/weedle.2bpp"      ; weedle
INCBIN "gfx/icons/pokemon/kakuna.2bpp"      ; kakuna
INCBIN "gfx/icons/pokemon/beedrill.2bpp"    ; beedrill
INCBIN "gfx/icons/pokemon/pidgey.2bpp"      ; pidgey
INCBIN "gfx/icons/pokemon/pidgeotto.2bpp"   ; pidgeotto
INCBIN "gfx/icons/pokemon/pidgeot.2bpp"     ; pidgeot
INCBIN "gfx/icons/pokemon/rattata.2bpp"     ; rattata
INCBIN "gfx/icons/pokemon/raticate.2bpp"    ; raticate
INCBIN "gfx/icons/pokemon/spearow.2bpp"     ; spearow
INCBIN "gfx/icons/pokemon/fearow.2bpp"      ; fearow
INCBIN "gfx/icons/pokemon/ekans.2bpp"       ; ekans
INCBIN "gfx/icons/pokemon/arbok.2bpp"       ; arbok
INCBIN "gfx/icons/pokemon/pikachu.2bpp"     ; pikachu
INCBIN "gfx/icons/pokemon/raichu.2bpp"      ; raichu
INCBIN "gfx/icons/pokemon/sandshrew.2bpp"   ; sandshrew
INCBIN "gfx/icons/pokemon/sandslash.2bpp"   ; sandslash
INCBIN "gfx/icons/pokemon/nidoran_f.2bpp"   ; nidoran_f
INCBIN "gfx/icons/pokemon/nidorina.2bpp"    ; nidorina
INCBIN "gfx/icons/pokemon/nidoqueen.2bpp"   ; nidoqueen
INCBIN "gfx/icons/pokemon/nidoran_m.2bpp"   ; nidoran_m
INCBIN "gfx/icons/pokemon/nidorino.2bpp"    ; nidorino
INCBIN "gfx/icons/pokemon/nidoking.2bpp"    ; nidoking
INCBIN "gfx/icons/pokemon/clefairy.2bpp"    ; clefairy
INCBIN "gfx/icons/pokemon/clefable.2bpp"    ; clefable
INCBIN "gfx/icons/pokemon/vulpix.2bpp"      ; vulpix
INCBIN "gfx/icons/pokemon/ninetales.2bpp"   ; ninetales
INCBIN "gfx/icons/pokemon/jigglypuff.2bpp"  ; jigglypuff
INCBIN "gfx/icons/pokemon/wigglytuff.2bpp"  ; wigglytuff
INCBIN "gfx/icons/pokemon/zubat.2bpp"       ; zubat
INCBIN "gfx/icons/pokemon/golbat.2bpp"      ; golbat
INCBIN "gfx/icons/pokemon/crobat.2bpp"      ; crobat
INCBIN "gfx/icons/pokemon/oddish.2bpp"      ; oddish
INCBIN "gfx/icons/pokemon/gloom.2bpp"       ; gloom
INCBIN "gfx/icons/pokemon/vileplume.2bpp"   ; vileplume
INCBIN "gfx/icons/pokemon/bellossom.2bpp"   ; bellossom
INCBIN "gfx/icons/pokemon/paras.2bpp"       ; paras
INCBIN "gfx/icons/pokemon/parasect.2bpp"    ; parasect
INCBIN "gfx/icons/pokemon/venonat.2bpp"     ; venonat
INCBIN "gfx/icons/pokemon/venomoth.2bpp"    ; venomoth
INCBIN "gfx/icons/pokemon/diglett.2bpp"     ; diglett
INCBIN "gfx/icons/pokemon/dugtrio.2bpp"     ; dugtrio
INCBIN "gfx/icons/pokemon/meowth.2bpp"      ; meowth
INCBIN "gfx/icons/pokemon/persian.2bpp"     ; persian
INCBIN "gfx/icons/pokemon/psyduck.2bpp"     ; psyduck
INCBIN "gfx/icons/pokemon/golduck.2bpp"     ; golduck
INCBIN "gfx/icons/pokemon/mankey.2bpp"      ; mankey
INCBIN "gfx/icons/pokemon/primeape.2bpp"    ; primeape
INCBIN "gfx/icons/pokemon/annihilape.2bpp"  ; annihilape
INCBIN "gfx/icons/pokemon/growlithe.2bpp"   ; growlithe
INCBIN "gfx/icons/pokemon/arcanine.2bpp"    ; arcanine
INCBIN "gfx/icons/pokemon/poliwag.2bpp"     ; poliwag
INCBIN "gfx/icons/pokemon/poliwhirl.2bpp"   ; poliwhirl
INCBIN "gfx/icons/pokemon/poliwrath.2bpp"   ; poliwrath
INCBIN "gfx/icons/pokemon/politoed.2bpp"    ; politoed
INCBIN "gfx/icons/pokemon/poliking.2bpp"    ; poliking
INCBIN "gfx/icons/pokemon/abra.2bpp"        ; abra
INCBIN "gfx/icons/pokemon/kadabra.2bpp"     ; kadabra
INCBIN "gfx/icons/pokemon/alakazam.2bpp"    ; alakazam
INCBIN "gfx/icons/pokemon/machop.2bpp"      ; machop
INCBIN "gfx/icons/pokemon/machoke.2bpp"     ; machoke
INCBIN "gfx/icons/pokemon/machamp.2bpp"     ; machamp
INCBIN "gfx/icons/pokemon/bellsprout.2bpp"  ; bellsprout
INCBIN "gfx/icons/pokemon/weepinbell.2bpp"  ; weepinbell
INCBIN "gfx/icons/pokemon/victreebel.2bpp"  ; victreebel
INCBIN "gfx/icons/pokemon/tentacool.2bpp"   ; tentacool
INCBIN "gfx/icons/pokemon/tentacruel.2bpp"  ; tentacruel
INCBIN "gfx/icons/pokemon/geodude.2bpp"     ; geodude
INCBIN "gfx/icons/pokemon/graveler.2bpp"    ; graveler
INCBIN "gfx/icons/pokemon/golem.2bpp"       ; golem
INCBIN "gfx/icons/pokemon/ponyta.2bpp"      ; ponyta
INCBIN "gfx/icons/pokemon/rapidash.2bpp"    ; rapidash
INCBIN "gfx/icons/pokemon/slowpoke.2bpp"    ; slowpoke
INCBIN "gfx/icons/pokemon/slowbro.2bpp"     ; slowbro
INCBIN "gfx/icons/pokemon/slowking.2bpp"    ; slowking
INCBIN "gfx/icons/pokemon/magnemite.2bpp"   ; magnemite
INCBIN "gfx/icons/pokemon/magneton.2bpp"    ; magneton
INCBIN "gfx/icons/pokemon/farfetch_d.2bpp"  ; farfetch_d
INCBIN "gfx/icons/pokemon/swandoe.2bpp"     ; swandoe
INCBIN "gfx/icons/pokemon/doduo.2bpp"       ; doduo
INCBIN "gfx/icons/pokemon/dodrio.2bpp"      ; dodrio
INCBIN "gfx/icons/pokemon/seel.2bpp"        ; seel
INCBIN "gfx/icons/pokemon/dewgong.2bpp"     ; dewgong
INCBIN "gfx/icons/pokemon/grimer.2bpp"      ; grimer
INCBIN "gfx/icons/pokemon/muk.2bpp"         ; muk
INCBIN "gfx/icons/pokemon/shellder.2bpp"    ; shellder
INCBIN "gfx/icons/pokemon/cloyster.2bpp"    ; cloyster
INCBIN "gfx/icons/pokemon/murmuder.2bpp"    ; murmuder
INCBIN "gfx/icons/pokemon/gastly.2bpp"      ; gastly
INCBIN "gfx/icons/pokemon/haunter.2bpp"     ; haunter
INCBIN "gfx/icons/pokemon/gengar.2bpp"      ; gengar
INCBIN "gfx/icons/pokemon/onix.2bpp"        ; onix
INCBIN "gfx/icons/pokemon/steelix.2bpp"     ; steelix
INCBIN "gfx/icons/pokemon/drowzee.2bpp"     ; drowzee
INCBIN "gfx/icons/pokemon/hypno.2bpp"       ; hypno
INCBIN "gfx/icons/pokemon/krabby.2bpp"      ; krabby
INCBIN "gfx/icons/pokemon/kingler.2bpp"     ; kingler
INCBIN "gfx/icons/pokemon/voltorb.2bpp"     ; voltorb
INCBIN "gfx/icons/pokemon/electrode.2bpp"   ; electrode
INCBIN "gfx/icons/pokemon/exeggcute.2bpp"   ; exeggcute
INCBIN "gfx/icons/pokemon/exeggutor.2bpp"   ; exeggutor
INCBIN "gfx/icons/pokemon/cubone.2bpp"      ; cubone
INCBIN "gfx/icons/pokemon/marowak.2bpp"     ; marowak
INCBIN "gfx/icons/pokemon/ribclobber.2bpp"  ; riclobber
INCBIN "gfx/icons/pokemon/hitmon.2bpp" 		; hitmon
INCBIN "gfx/icons/pokemon/hitmonlee.2bpp"   ; hitmonlee
INCBIN "gfx/icons/pokemon/hitmonchan.2bpp"  ; hitmonchan
INCBIN "gfx/icons/pokemon/hitmontop.2bpp"   ; hitmontop
INCBIN "gfx/icons/pokemon/lickitung.2bpp"   ; lickitung
INCBIN "gfx/icons/pokemon/lickilong.2bpp"   ; lickilong
INCBIN "gfx/icons/pokemon/koffing.2bpp"     ; koffing
INCBIN "gfx/icons/pokemon/weezing.2bpp"     ; weezing
INCBIN "gfx/icons/pokemon/rhyhorn.2bpp"     ; rhyhorn
INCBIN "gfx/icons/pokemon/rhydon.2bpp"      ; rhydon

SECTION "Party Mon Sprites Gfx 2", ROMX

PartyMonSprites2:
;INCBIN "gfx/icons/party_mon_sprites.2bpp", $4000
INCBIN "gfx/icons/pokemon/chansey.2bpp"     ; chansey
INCBIN "gfx/icons/pokemon/blissey.2bpp"     ; blissey
INCBIN "gfx/icons/pokemon/tangela.2bpp"     ; tangela
INCBIN "gfx/icons/pokemon/tangaline.2bpp"   ; tangaline
INCBIN "gfx/icons/pokemon/kangaskhan.2bpp"  ; kangaskhan
INCBIN "gfx/icons/pokemon/horsea.2bpp"      ; horsea
INCBIN "gfx/icons/pokemon/seadra.2bpp"      ; seadra
INCBIN "gfx/icons/pokemon/kingdra.2bpp"     ; seadra
INCBIN "gfx/icons/pokemon/goldeen.2bpp"     ; goldeen
INCBIN "gfx/icons/pokemon/seaking.2bpp"     ; seaking
INCBIN "gfx/icons/pokemon/staryu.2bpp"      ; staryu
INCBIN "gfx/icons/pokemon/starmie.2bpp"     ; starmie
INCBIN "gfx/icons/pokemon/mr__mime.2bpp"    ; mr__mime
INCBIN "gfx/icons/pokemon/scyther.2bpp"     ; scyther
INCBIN "gfx/icons/pokemon/scizor.2bpp"      ; scizor
INCBIN "gfx/icons/pokemon/kleavor.2bpp"     ; kleavor
INCBIN "gfx/icons/pokemon/jynx.2bpp"        ; jynx
INCBIN "gfx/icons/pokemon/electabuzz.2bpp"  ; electabuzz
INCBIN "gfx/icons/pokemon/electabuzz.2bpp"   ; electivire
INCBIN "gfx/icons/pokemon/magmar.2bpp"      ; magmar
INCBIN "gfx/icons/pokemon/magmar.2bpp"   ; magmortar
INCBIN "gfx/icons/pokemon/pinsir.2bpp"      ; pinsir
INCBIN "gfx/icons/pokemon/tauros.2bpp"      ; tauros
INCBIN "gfx/icons/pokemon/miltank.2bpp"    ; milktank
INCBIN "gfx/icons/pokemon/magikarp.2bpp"    ; magikarp
INCBIN "gfx/icons/pokemon/gyarados.2bpp"    ; gyarados
INCBIN "gfx/icons/pokemon/temp.2bpp"    ; mogurados
INCBIN "gfx/icons/pokemon/lapras.2bpp"      ; lapras
INCBIN "gfx/icons/pokemon/ditto.2bpp"       ; ditto
INCBIN "gfx/icons/pokemon/eevee.2bpp"       ; eevee
INCBIN "gfx/icons/pokemon/vaporeon.2bpp"    ; vaporeon
INCBIN "gfx/icons/pokemon/jolteon.2bpp"     ; jolteon
INCBIN "gfx/icons/pokemon/flareon.2bpp"     ; flareon
INCBIN "gfx/icons/pokemon/leafeon.2bpp"     ; leafeon
INCBIN "gfx/icons/pokemon/espeon.2bpp"      ; espeon
INCBIN "gfx/icons/pokemon/umbreon.2bpp"     ; umbreon
INCBIN "gfx/icons/pokemon/glaceon.2bpp"     ; glaceon
INCBIN "gfx/icons/pokemon/sylveon.2bpp"     ; sylveon
INCBIN "gfx/icons/pokemon/porygon.2bpp"     ; porygon
INCBIN "gfx/icons/pokemon/porygon2.2bpp"    ; porygon2
INCBIN "gfx/icons/pokemon/porygonz.2bpp"    ; porygonz
INCBIN "gfx/icons/pokemon/omanyte.2bpp"     ; omanyte
INCBIN "gfx/icons/pokemon/omastar.2bpp"     ; omastar
INCBIN "gfx/icons/pokemon/kabuto.2bpp"      ; kabuto
INCBIN "gfx/icons/pokemon/kabutops.2bpp"    ; kabutops
INCBIN "gfx/icons/pokemon/aerodactyl.2bpp"  ; aerodactyl
INCBIN "gfx/icons/pokemon/snorlax.2bpp"     ; snorlax
INCBIN "gfx/icons/pokemon/articuno.2bpp"    ; articuno
INCBIN "gfx/icons/pokemon/zapdos.2bpp"      ; zapdos
INCBIN "gfx/icons/pokemon/moltres.2bpp"     ; moltres
INCBIN "gfx/icons/pokemon/dratini.2bpp"     ; dratini
INCBIN "gfx/icons/pokemon/dragonair.2bpp"   ; dragonair
INCBIN "gfx/icons/pokemon/dragonite.2bpp"   ; dragonite
INCBIN "gfx/icons/pokemon/mewtwo.2bpp"      ; mewtwo
INCBIN "gfx/icons/pokemon/mew.2bpp"         ; mew
INCBIN "gfx/icons/pokemon/temp.2bpp"      ; manboo 
INCBIN "gfx/icons/pokemon/temp.2bpp"      ; molaee
INCBIN "gfx/icons/pokemon/temp.2bpp"     ; molaugg 
INCBIN "gfx/icons/pokemon/temp.2bpp"      ; sankor
INCBIN "gfx/icons/pokemon/temp.2bpp"    ; sharpoon
INCBIN "gfx/icons/pokemon/temp.2bpp"   ; grotesque
INCBIN "gfx/icons/pokemon/temp.2bpp"  	; grublet
INCBIN "gfx/icons/pokemon/temp.2bpp" 	; sirpupa
INCBIN "gfx/icons/pokemon/temp.2bpp" 	; baronsect
INCBIN "gfx/icons/pokemon/hopneko.2bpp"  	; hopneko
INCBIN "gfx/icons/pokemon/skipneko.2bpp" 	; skipneko
INCBIN "gfx/icons/pokemon/temp.2bpp"  	; leapneko
INCBIN "gfx/icons/pokemon/temp.2bpp" 		; snopup
INCBIN "gfx/icons/pokemon/temp.2bpp"  		; hailhowl
INCBIN "gfx/icons/pokemon/snubbull.2bpp" 	; snubbull
INCBIN "gfx/icons/pokemon/granbull.2bpp"  	; granbull
INCBIN "gfx/icons/pokemon/temp.2bpp" 		; pinpan
INCBIN "gfx/icons/pokemon/temp.2bpp"  		; panhex
POPS
