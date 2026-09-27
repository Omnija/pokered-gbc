;================================
; Adding Start menu descriptions
;================================
StartMenuDescriptionTable:
	dw .Pokedex
	dw .Pokemon
	dw .Item
	dw .Key
	dw .Player
	dw .Save
	dw .Option
	dw .Exit

.Pokedex:
	db "#MON"
	next "database@"

.Pokemon:
	db "#MON"
	next "party@"

.Item:
	db "Usable"
	next "items@"

.Key:
	db "Backpack"
	next "items@"

.Player:
	db "Player"
	next "info@"

.Save:
	db "Save"
	next "progress@"

;.Reset:
;	db "Soft-reset"
;	next "the game@"

.Option:
	db "Change"
	next "settings@"

.Exit:
	db "Close"
	next "menu@"