---@meta _
-- grabbing our dependencies,
-- these funky (---@) comments are just there
--	 to help VS Code find the definitions of things

---@diagnostic disable-next-line: undefined-global
local mods = rom.mods

---@module 'LuaENVY-ENVY-auto'
mods['LuaENVY-ENVY'].auto()
-- ^ this gives us `public` and `import`, among others
--	and makes all globals we define private to this plugin.
---@diagnostic disable: lowercase-global

---@diagnostic disable-next-line: undefined-global
rom = rom
---@diagnostic disable-next-line: undefined-global
_PLUGIN = _PLUGIN

-- get definitions for the game's globals
---@module 'game'
game = rom.game
---@module 'game-import'
import_as_fallback(game)

---@module 'SGG_Modding-SJSON'
sjson = mods['SGG_Modding-SJSON']
---@module 'SGG_Modding-ModUtil'
modutil = mods['SGG_Modding-ModUtil']

---@module 'SGG_Modding-Chalk'
chalk = mods["SGG_Modding-Chalk"]
---@module 'SGG_Modding-ReLoad'
reload = mods['SGG_Modding-ReLoad']

---@module 'config'
config = chalk.auto 'config.lua'
-- ^ this updates our `.cfg` file in the config folder!
public.config = config -- so other mods can access our config

---@module 'zerp-MelSkin'
melskin = rom.mods["zerp-MelSkin"]
---@module 'NikkelM-Zagreus_Journey'
ZagJourney = rom.mods["NikkelM-Zagreus_Journey"]

local function on_ready()
	-- what to do when we are ready, but not re-do on reload.
	if config.enabled == false then return end
	mod = modutil.mod.Mod.Register(_PLUGIN.guid)

	import "Chronos/text.lua"
	import "Nemesis/text.lua"

	import "Chronos/Animations.lua"
	import "Nemesis/Animations.lua"
	
	--import "Nemesis/GodVFX.lua"

	import "Chronos/PortraitAnimations.lua"
	import "Nemesis/PortraitAnimations.lua"

	import "Chronos/Projectiles.lua"
	import "Nemesis/Projectiles.lua"
	import "Nemesis/WeaponEffects.lua"

	import "Chronos/DashBoons.lua"
	import "Nemesis/DashBoons.lua"

	import "Chronos/CastBoons.lua"
	import "Nemesis/CastBoons.lua"

	import "Chronos/VoiceLines.lua"
	import "Nemesis/VoiceLines.lua"

	import "Chronos/ManaIndicator.lua"

	import "Modify_god_VFX.lua"
	import "Hexes.lua"
	import 'ready.lua'

	import "Chronos/EncounterData.lua"

	modutil.once_loaded.game(function()
		import "Cosmetics.lua"
		import "Chronos/Costumes.lua"
		import "Nemesis/Costumes.lua"

		import "Chronos/Hammers.lua"
		import "Nemesis/Hammers.lua"

		import "Quests.lua"
		import "WeaponShop.lua"

		import "Nemesis/Encounters_Nemesis.lua"
		
	end)
	if melskin and melskin.RegisterCustomCharacter then
		import 'Chronos/MelSkin.lua'
		import "Nemesis/MelSkin.lua"
	end
		SetupRunData()
		--end
end

local function on_reload()
	-- what to do when we are ready, but also again on every reload.
	-- only do things that are safe to run over and over.
	if config.enabled == false then return end
	import "Chronos/PresentationFunctions.lua"
	import "Nemesis/PresentationFunctions.lua"
	import 'reload.lua'
end

local function on_ready_late()
	-- what to do when we are ready after all other mods
	--   but not re-do on reload.
	if config.enabled == false then return end
	--import 'Costumes_late.lua'
	import 'ready_late.lua'
	import "Chronos/ManaIndicatorLate.lua"
	import "ChronosPresentationFunctionsLate.lua"
end

local function on_reload_late()
	-- what to do when we are ready after all other mods
	--   but also again on every reload.
	-- only do things that are safe to run over and over.
	if config.enabled == false then return end

	import 'reload_late.lua'
end

-- this allows us to limit certain functions to not be reloaded.
local loader = reload.auto_multiple()

-- this runs only when modutil and the game's lua is ready
modutil.once_loaded.game(function()
	loader.load("early", on_ready, on_reload)
end)

-- again but loaded later than other mods
mods.on_all_mods_loaded(function()
	modutil.once_loaded.game(function()
		loader.load("late", on_ready_late, on_reload_late)
	end)
end)