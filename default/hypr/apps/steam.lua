-- Float Steam's secondary windows (Friends List, Settings, dialogs, etc.),
-- while tiling the main Steam client so it has no duplicate titlebar and
-- never sits on top of tiled games.
o.window("steam", { float = true, idle_inhibit = "fullscreen" })
o.window({ class = "steam", title = "^Steam$" }, { tile = true })
o.window({ class = "steam", title = "Friends List" }, { size = { 460, 800 } })

-- Games running under Proton get class steam_app_<appid>. Float them
-- rather than tiling them beside other windows. Battle.net's launcher
-- (steam_app_battlenet) keeps its own float rules.
o.window("^steam_app_\\d+$", { float = true })

-- Native Linux Steam games keep their own window class rather than
-- steam_app_<appid>, so they would open tiled beside other windows.
-- Steam exports SteamGameId to every game it launches (never to the Steam
-- client itself), so fullscreen non-floating game windows as they open and
-- tag them as games (see games.lua, which also keeps them from idling).

local function steam_game_id(pid)
  local file = pid and pid > 0 and io.open("/proc/" .. tostring(pid) .. "/environ", "rb")
  if not file then
    return nil
  end
  local env = "\0" .. (file:read("*a") or "")
  file:close()
  local id = env:match("%zSteamGameId=(%d+)%z")
  return id ~= "0" and id or nil
end

-- A tiled game can displace Big Picture before window.open runs.
-- Remember the fullscreen Steam client while the workspace still has it.
local displaced = {}

hl.on("window.open_early", function(window)
  local workspace = window.workspace
  local client = workspace and workspace.fullscreen_window
  if client and client.class == "steam" and client.fullscreen == 2 then
    displaced[window.address] = { address = client.address, workspace = workspace.id }
  end
end)

-- A launcher or dialog can share the game's class without ever taking fullscreen.
hl.on("window.fullscreen", function(window)
  local client = displaced[window.address]
  if client and window.fullscreen == 2 then client.taken = true end
end)

hl.on("window.close", function(window)
  local client = displaced[window.address]
  if not client then return end
  displaced[window.address] = nil
  if not client.taken then return end
  if not (window.class or ""):match("^steam_app_%d+$") and not o.has_tag(window, "steam-game") then return end

  -- Let Hyprland finish transferring focus. Never pull the user back
  -- from another window or workspace.
  hl.timer(function()
    local active = hl.get_active_window()
    if active and active.address == client.address and active.class == "steam"
      and active.workspace and active.workspace.id == client.workspace and active.fullscreen == 0 then
      hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "set", window = active }))
    end
  end, { type = "oneshot", timeout = 1 })
end)

hl.on("window.open", function(window)
  local class = window.class or ""
  -- steam_app_* has its own rules above; skip the client without a /proc read.
  if class == "steam" or class:match("^steam_app_") then
    return
  end

  -- Ignore browsers and terminals cold-started from a game (they inherit SteamGameId).
  if o.has_tag(window, "chromium-based-browser") or o.has_tag(window, "firefox-based-browser") or o.has_tag(window, "terminal") then
    return
  end

  -- Leave dialogs and windows that floated on their own alone, while still
  -- catching normal windows that a floating workspace rule floated.
  if window.floating and not o.has_tag(window, "omarchy-mode-opened") then
    return
  end

  if not steam_game_id(window.pid) then
    return
  end

  hl.dispatch(hl.dsp.window.tag({ tag = "+steam-game", window = window }))
  hl.dispatch(hl.dsp.window.tag({ tag = "+game", window = window }))
  if (window.fullscreen or 0) == 0 then
    hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "set", window = window }))
  end
end)
