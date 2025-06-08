farcall: MACRO
	ld b, BANK(\1)
	ld hl, \1
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Free some space in the Home BANK
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 	rst _Bankswitch
;	call Bankswitch
ENDM

callfar: MACRO
	ld hl, \1
	ld b, BANK(\1)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Free some space in the Home BANK
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 	rst _Bankswitch
;	call Bankswitch
ENDM

farjp: MACRO
	ld b, BANK(\1)
	ld hl, \1
	jp Bankswitch
ENDM

jpfar: MACRO
	ld hl, \1
	ld b, BANK(\1)
	jp Bankswitch
ENDM

homecall: MACRO
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(\1)
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Free some space in the Home BANK
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;	
	ldh [hLoadedROMBank], a
	ld [MBC1RomBank], a
	call SetCurBank
	
	call \1
	pop af
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Free some space in the Home BANK
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;	
	ldh [hLoadedROMBank], a
	ld [MBC1RomBank], a
	call SetCurBank
ENDM

homecall_sf: MACRO ; homecall but save flags by popping into bc instead of af
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(\1)
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Free some space in the Home BANK
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;	
	ldh [hLoadedROMBank], a
	ld [MBC1RomBank], a
	call SetCurBank
	
	call \1
	pop bc
	ld a, b
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Free some space in the Home BANK
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;	
	ldh [hLoadedROMBank], a
	ld [MBC1RomBank], a
	call SetCurBank
ENDM
