-- Every game window carries the "game" tag, so rules for games (here and in
-- the user's own config) target { tag = "game" } instead of a list of classes.
-- Windows that declare the game content type are tagged directly; most games
-- run under Xwayland and never do, so known game classes are listed too.
-- Native Linux Steam games are tagged from SteamGameId in steam.lua.
-- Proton names a game's window steam_app_<id> when Steam gives it an app id,
-- and steam_proton when another launcher (Heroic, Lutris) runs it.
-- The Epic Games Launcher runs games in its own GE-Proton, which names the
-- window after the game's exe instead.
o.window({ content = "game" }, { tag = "+game" })
o.window("^steam_app_\\d+$", { tag = "+game" })
o.window("^steam_proton$", { tag = "+game" })
o.window("^fortniteclient-win64-shipping\\.exe$", { tag = "+game" })
o.window("^(com\\.mojang\\.minecraft|Minecraft\\*? \\d.*)$", { tag = "+game" })
o.window("^com\\.libretro\\.RetroArch$", { tag = "+game" })
o.window("^chrome-127\\.0\\.0\\.1__game-vibes-Default$", { tag = "+game" })
o.window("^chrome-_.*_Games_vibes_index\\.html-Default$", { tag = "+game" })

-- Keep the screen awake while any game is fullscreen.
o.window({ tag = "game" }, { idle_inhibit = "fullscreen" })

-- Two settings change while a game has focus, and go back to whatever the
-- config set once it loses focus.
--
-- Holding movement keys pauses the touchpad while typing, which leaves aiming
-- or looking around with it dead in games, so that is turned off.
--
-- A game played with a controller never moves the mouse or presses a key, so
-- nothing hides a cursor parked on top of it. It hides once the mouse has been
-- still for a moment and shows again when the mouse moves. A cursor timeout
-- the user set themselves is left alone.
local CURSOR_HIDE_SECONDS = 2
local typing_setting, cursor_setting = nil, nil

local function follow_focus(window)
  local in_game = window ~= nil and o.has_tag(window, "game")

  if in_game and typing_setting == nil then
    typing_setting = hl.get_config("input.touchpad.disable_while_typing")
    cursor_setting = hl.get_config("cursor.inactive_timeout")
    if typing_setting then
      hl.config({ input = { touchpad = { disable_while_typing = false } } })
    end
    if cursor_setting == 0 then
      hl.config({ cursor = { inactive_timeout = CURSOR_HIDE_SECONDS } })
    end
  elseif not in_game and typing_setting ~= nil then
    if typing_setting then
      hl.config({ input = { touchpad = { disable_while_typing = true } } })
    end
    if cursor_setting == 0 then
      hl.config({ cursor = { inactive_timeout = 0 } })
    end
    typing_setting, cursor_setting = nil, nil
  end
end

hl.on("window.active", follow_focus)

-- steam.lua tags a native Steam game as it opens, when it already has focus.
hl.on("window.update_rules", function(window)
  local active = hl.get_active_window()
  if window and active and window.address == active.address then
    follow_focus(active)
  end
end)

-- A reload applies the configured value again, even with a game focused.
hl.on("config.reloaded", function()
  typing_setting, cursor_setting = nil, nil
  follow_focus(hl.get_active_window())
end)
