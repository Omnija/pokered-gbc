_CableClubNPCPleaseComeAgainText::
	text "Please come again!"
	done

_CableClubNPCMakingPreparationsText::
	text "We're making"
	line "preparations."
	cont "Please wait."
	done

;=======================================	
; Adding Use HM's action by interation
;=======================================
_RequiresStrengthText::
	text "This requires"
	line "STRENGTH to move!"
	done

_LikeToUseStrengthText::
	text "Would you like to"
	line "use STRENGTH?"
	done
;=======================================

_UsedStrengthText::
	text_ram wcd6d
	text " used"
	line "STRENGTH.@"
	text_end

_CanMoveBouldersText::
	text_ram wcd6d
	text " can"
	line "move boulders."
	prompt

;=======================================	
; Adding Use HM's action by interation
;=======================================
_BouldersCanBeMovedText::
	text "Boulders can now"
	line "be moved."
	done

_TreeCanBeCutText::
	text "This tree can be"
	line "CUT."
	done

_LikeToUseCutText::
	text "Would you like to"
	line "use CUT?"
	done

_WaterIsCalmText::
	text "The water is calm."
	done

_LikeToUseSurfText::
	text "Would you like to"
	line "use SURF?"
	done

;====================================
; Adding HM Use / Teach interceptor
;====================================	
_UseHMText::
	text "Use this HM now?"
	prompt

;_UseHMCutText::
;	text "You used CUT!"
;	prompt	

;_UseHMFlyText::
;	text "You used FLY!"
;	done

_UseHMCannotUseText::
	text_ram wcd6d
	text " cannot be"
	line "used right now!"
	prompt

;_UseHMFlyNoMapText::
;	text "FLY cannot be"
;	line "used right now!"
;	prompt

_UseHMStrengthText::
	text "You used STRENGTH!"
	prompt

_UseHMFlashText::
	text "You used FLASH!"
	prompt
	
_UseHMFlashNoText::
	text "FLASH can't be"
	line "used here!"
	done
;====================================		

_CurrentTooFastText::
	text "The current is"
	line "much too fast!"
	prompt

_CyclingIsFunText::
	text "Cycling is fun!"
	line "Forget SURFing!"
	prompt

_FlashLightsAreaText::
	text "A blinding FLASH"
	line "lights the area!"
	prompt

_WarpToLastPokemonCenterText::
	text "Warp to the last"
	line "#MON CENTER."
	done

_CannotUseTeleportNowText::
	text_ram wcd6d
	text " can't"
	line "use TELEPORT now."
	prompt

_CannotFlyHereText::
	text_ram wcd6d
	text " can't"
	line "FLY here."
	prompt

_NotHealthyEnoughText::
	text "Not healthy"
	line "enough."
	prompt

_NewBadgeRequiredText::
;====================================
; Adding HM Use / Teach interceptor
;====================================
	text "You need a BADGE"
	line "to use that move."
;	text "No! A new BADGE"
;	line "is required."
;====================================
	prompt

_CannotUseItemsHereText::
	text "You can't use items"
	line "here."
	prompt

_CannotGetOffHereText::
	text "You can't get off"
	line "here."
	prompt

_GotMonText::
	text "<PLAYER> got"
	line "@"
	text_ram wcd6d
	text "!@"
	text_end

_SentToBoxText::
	text "There's no more"
	line "room for #MON!"
	cont "@"
	text_ram wBoxMonNicks
	text " was"
	cont "sent to #MON"
	cont "BOX @"
	text_ram wcf4b
	text " on PC!"
	done

_BoxIsFullText::
	text "There's no more"
	line "room for #MON!"

	para "The #MON BOX"
	line "is full and can't"
	cont "accept any more!"

	para "Change the BOX at"
	line "a #MON CENTER!"
	done
