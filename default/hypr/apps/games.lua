-- Every game window carries the "game" tag, so rules for games (here and in
-- the user's own config) target { tag = "game" } instead of a list of classes.
-- Windows that declare the game content type are tagged directly; most games
-- run under Xwayland and never do, so known game classes are listed too.
-- Native Linux Steam games are tagged from SteamGameId in steam.lua.
-- Proton names a game's window steam_app_<id> when Steam gives it an app id,
-- and steam_proton when another launcher (Epic, Heroic, Lutris) runs it.
o.window({ content = "game" }, { tag = "+game" })
o.window("^steam_app_\\d+$", { tag = "+game" })
o.window("^steam_proton$", { tag = "+game" })
o.window("^(com\\.mojang\\.minecraft|Minecraft\\*? \\d.*)$", { tag = "+game" })
o.window("^com\\.libretro\\.RetroArch$", { tag = "+game" })
o.window("^chrome-127\\.0\\.0\\.1__game-vibes-Default$", { tag = "+game" })
o.window("^chrome-_.*_Games_vibes_index\\.html-Default$", { tag = "+game" })

-- Keep the screen awake while any game is fullscreen.
o.window({ tag = "game" }, { idle_inhibit = "fullscreen" })

-- Holding movement keys pauses the touchpad while typing, which leaves aiming
-- or looking around with it dead in games. Turn that off while a game has
-- focus and put back whatever the config set once it loses focus.
local typing_setting = nil

local function follow_focus(window)
  local in_game = window ~= nil and o.has_tag(window, "game")

  if in_game and typing_setting == nil then
    typing_setting = hl.get_config("input.touchpad.disable_while_typing")
    if typing_setting then
      hl.config({ input = { touchpad = { disable_while_typing = false } } })
    end
  elseif not in_game and typing_setting ~= nil then
    if typing_setting then
      hl.config({ input = { touchpad = { disable_while_typing = true } } })
    end
    typing_setting = nil
  end
end

hl.on("window.active", follow_focus)

-- A reload applies the configured value again, even with a game focused.
hl.on("config.reloaded", function()
  typing_setting = nil
  follow_focus(hl.get_active_window())
end)
