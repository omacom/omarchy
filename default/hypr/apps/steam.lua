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

-- Proton games can open on the left monitor's workspace while Big Picture
-- stays fullscreen on another. Hyprland then leaves both fullscreen, and
-- Steam's blanked Big Picture surface covers the game. Move the game onto
-- Big Picture's workspace so the two share a stack.
local function follow_big_picture(window)
  if type(hl.get_windows) ~= "function" then
    return
  end

  local workspace
  for _, other in ipairs(hl.get_windows() or {}) do
    -- fullscreen = 1 is maximized. Only true fullscreen is Big Picture.
    if other.class == "steam" and (other.fullscreen or 0) == 2 and other.workspace and other.workspace.id then
      workspace = other.workspace.id
      break
    end
  end
  if not workspace then
    return
  end

  local current = window.workspace and window.workspace.id
  if current and current ~= workspace then
    hl.dispatch(hl.dsp.window.move({ workspace = tostring(workspace), follow = true, window = window }))
  end
end

hl.on("window.open", function(window)
  local class = window.class or ""
  -- steam_app_* has its own rules above; skip the client without a /proc read.
  if class == "steam" then
    return
  end
  if class:match("^steam_app_%d+$") then
    follow_big_picture(window)
    return
  end
  if class:match("^steam_app_") then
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
  follow_big_picture(window)
end)

-- XWayland can place the game on Big Picture's workspace, then a later
-- configure request moves it to the left monitor's workspace. Follow again
-- so the blanked Big Picture surface does not cover the game.
local function follow_if_steam_game(window)
  local class = window.class or ""
  if o.has_tag(window, "chromium-based-browser") or o.has_tag(window, "firefox-based-browser") or o.has_tag(window, "terminal") then
    return
  end
  if class:match("^steam_app_%d+$") or steam_game_id(window.pid) then
    follow_big_picture(window)
  end
end

local function follow_after_move(window, workspace)
  -- Minimizing parks the game on a special workspace. Leave that move alone.
  local name = workspace and (workspace.name or workspace)
  if type(name) == "string" and name:match("^special:") then
    return
  end

  -- The move event still reports the source workspace. Check again after it lands.
  if type(hl.timer) == "function" then
    hl.timer(function()
      follow_if_steam_game(window)
    end, { type = "oneshot", timeout = 1 })
  else
    follow_if_steam_game(window)
  end
end

hl.on("window.move_to_workspace", follow_after_move)
hl.on("window.fullscreen", follow_if_steam_game)
