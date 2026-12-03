; Value macros

percent EQUS "* $ff / 100"

bcd2: MACRO
	dn ((\1) / 1000) % 10, ((\1) / 100) % 10
	dn ((\1) / 10) % 10, (\1) % 10
ENDM

bcd3: MACRO
	dn ((\1) / 100000) % 10, ((\1) / 10000) % 10
	dn ((\1) / 1000) % 10, ((\1) / 100) % 10
	dn ((\1) / 10) % 10, (\1) % 10
ENDM

coins EQUS "bcd2"
money EQUS "bcd3"

; used in data/pokemon/base_stats/*.asm
tmhm: MACRO
; initialize bytes to 0
n = 0
REPT (NUM_TM_HM + 7) / 8
_TM_BYTE EQUS "_tm{d:n}"
_TM_BYTE = 0
PURGE _TM_BYTE
n = n + 1
ENDR
; set bits of bytes
REPT _NARG
	IF DEF(\1_TMNUM)
n = (\1_TMNUM - 1) / 8
i = (\1_TMNUM - 1) % 8
_TM_BYTE EQUS "_tm{d:n}"
_TM_BYTE = _TM_BYTE | (1 << i)
PURGE _TM_BYTE
	ELSE
		FAIL "\1 is not a TM or HM move"
	ENDC
	SHIFT
ENDR
; output bytes
n = 0
REPT (NUM_TM_HM + 7) / 8
_TM_BYTE EQUS "_tm{d:n}"
	db _TM_BYTE
PURGE _TM_BYTE
n = n + 1
ENDR
ENDM

;===============================
; Adding Move Tutor NPC
; Modified Mateos tutor system
;===============================
; Packs tutor move constants into a 32-bit bitmask emitted as 4 bytes (little-endian)
tutor_flags: MACRO
; initialize bytes to 0
_tutor_n = 0
REPT 4
_TUTOR_BYTE EQUS "_tutor{d:_tutor_n}"
_TUTOR_BYTE = 0
PURGE _TUTOR_BYTE
_tutor_n = _tutor_n + 1
ENDR

; set bits of bytes
REPT _NARG
	IF DEF(\1_TUTORNUM)
_tutor_n = (\1_TUTORNUM - 1) / 8
_tutor_i = (\1_TUTORNUM - 1) % 8
_TUTOR_BYTE EQUS "_tutor{d:_tutor_n}"
_TUTOR_BYTE = _TUTOR_BYTE | (1 << _tutor_i)
PURGE _TUTOR_BYTE
	ELSE
		FAIL "\1 is not a Move Tutor move"
	ENDC
	SHIFT
ENDR

; output bytes
_tutor_n = 0
REPT 4
_TUTOR_BYTE EQUS "_tutor{d:_tutor_n}"
	db _TUTOR_BYTE
PURGE _TUTOR_BYTE
_tutor_n = _tutor_n + 1
ENDR
ENDM
;===============================

; Constant data (db, dw, dl) macros

dn: MACRO ; nybbles
rept _NARG / 2
	db ((\1) << 4) | (\2)
	shift
	shift
endr
ENDM

dbw: MACRO
	db \1
	dw \2
ENDM

dba: MACRO
	dbw BANK(\1), \1
ENDM

dwb: MACRO
	dw \1
	db \2
ENDM

dab: MACRO
	dwb \1, BANK(\1)
ENDM

dbbw: MACRO
	db \1, \2
	dw \3
ENDM
