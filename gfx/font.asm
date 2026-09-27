IF GEN_2_GRAPHICS
PokemonLogoGraphics: INCBIN "gfx/gs/new_pokemon_logo.2bpp"
FontGraphics:: INCBIN "gfx/gs/font.1bpp"
FontGraphicsEnd::
ELSE
PokemonLogoGraphics: INCBIN "gfx/title/pokemon_logo.2bpp"
FontGraphics:: INCBIN "gfx/font/font.1bpp"
FontGraphicsEnd::
ENDC

; unused?
;ABTiles: INCBIN "gfx/font/AB.2bpp"

IF GEN_2_GRAPHICS
HpBarAndStatusGraphics:: INCBIN "gfx/gs/gen2_hp_bar_and_status.2bpp"
HpBarAndStatusGraphicsEnd::

BattleHudTiles1: INCBIN "gfx/gs/gen2_battle_arrow.1bpp"
BattleHudTiles1End:
BattleHudTiles2: INCBIN "gfx/gs/gen2_battle_arrow_lines.1bpp"
BattleHudTiles3: INCBIN "gfx/gs/gen2_battle_arrow_more_lines.1bpp"
BattleHudTiles3End:
ELSE
HpBarAndStatusGraphics:: INCBIN "gfx/font/font_battle_extra.2bpp"
HpBarAndStatusGraphicsEnd::

BattleHudTiles1: INCBIN "gfx/battle/battle_hud_1.1bpp"
BattleHudTiles1End:
BattleHudTiles2: INCBIN "gfx/battle/battle_hud_2.1bpp"
BattleHudTiles3: INCBIN "gfx/battle/battle_hud_3.1bpp"
BattleHudTiles3End:
ENDC

NintendoCopyrightLogoGraphics: INCBIN "gfx/splash/copyright.2bpp"

GamefreakLogoGraphics: INCBIN "gfx/title/gamefreak_inc.2bpp"
GamefreakLogoGraphicsEnd:

IF GEN_2_GRAPHICS
TextBoxGraphics:: INCBIN "gfx/gs/text_box.2bpp"
TextBoxGraphicsEnd::
ELSE
TextBoxGraphics:: INCBIN "gfx/font/font_extra.2bpp"
TextBoxGraphicsEnd::
ENDC

PokedexTileGraphics: INCBIN "gfx/pokedex/pokedex.2bpp"
PokedexTileGraphicsEnd:

WorldMapTileGraphics: INCBIN "gfx/town_map/town_map.2bpp"
WorldMapTileGraphicsEnd:

If DEF(_RED)
PlayerCharacterTitleGraphics: INCBIN "gfx/title/red_player_title.2bpp"
ELSE
PlayerCharacterTitleGraphics: INCBIN "gfx/title/blue_player_title.2bpp"
ENDC
PlayerCharacterTitleGraphicsEnd:
