BankswitchHome::
; switches to bank # in a
; Only use this when in the home bank!
	ld [wBankswitchHomeTemp], a
	ldh a, [hLoadedROMBank]
	ld [wBankswitchHomeSavedROMBank], a
	ld a, [wBankswitchHomeTemp]
;==================================
; Free some space in the Home BANK
;==================================;
	call SetCurBank
;	ldh [hLoadedROMBank], a
;	ld [MBC1RomBank], a
;==================================	
	ret

BankswitchBack::
; returns from BankswitchHome
	ld a, [wBankswitchHomeSavedROMBank]
;==================================
; Free some space in the Home BANK
;==================================;
	call SetCurBank
;	ldh [hLoadedROMBank], a
;	ld [MBC1RomBank], a
;==================================	
	ret

Bankswitch::
; self-contained bankswitch, use this when not in the home bank
; switches to the bank in b
	ldh a, [hLoadedROMBank]
	push af
	ld a, b
;==================================
; Free some space in the Home BANK
;==================================;
	call SetCurBank
;	ldh [hLoadedROMBank], a
;	ld [MBC1RomBank], a
;==================================	
	ld bc, .Return
	push bc
	jp hl
.Return
	pop bc
	ld a, b
;==================================
; Free some space in the Home BANK
;==================================;		
	call SetCurBank
;	ldh [hLoadedROMBank], a
;	ld [MBC1RomBank], a
;==================================	
	ret

;==================================
; Free some space in the Home BANK
;==================================	
SetCurBank::
	ldh [hLoadedROMBank], a
	ld [MBC1RomBank], a
	ret
;==================================	
