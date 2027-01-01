-- Lutris sets LUTRIS_GAME_UUID on every game it starts. umu and GE-Proton often
-- leave the window class as the exe name, and those windows float, so the
-- steam_proton rule misses them and steam.lua leaves floating windows alone.
-- A controller never resets the idle timer, so an untagged game still starts
-- the screensaver. Walk the window's process and its parents: gamescope and
-- pressure-vessel children often do not carry the variable themselves.
-- Skip the Steam client itself: if Lutris cold-starts Steam, the Steam process
-- inherits LUTRIS_GAME_UUID, while Steam games are tagged by steam.lua and
-- games.lua.

local function process_has_lutris_game(pid)
  local file = pid and pid > 0 and io.open("/proc/" .. tostring(pid) .. "/environ", "rb")
  if not file then
    return false
  end
  local env = "\0" .. (file:read("*a") or "")
  file:close()
  return env:match("%zLUTRIS_GAME_UUID=([^%z]+)") ~= nil
end

local function parent_pid(pid)
  local status = io.open("/proc/" .. tostring(pid) .. "/status", "r")
  if not status then
    return nil
  end
  local text = status:read("*a") or ""
  status:close()
  return tonumber(text:match("PPid:%s+(%d+)"))
end

local function launched_from_lutris(pid)
  local seen = 0
  while pid and pid > 1 and seen < 16 do
    if process_has_lutris_game(pid) then
      return true
    end
    local next_pid = parent_pid(pid)
    if not next_pid or next_pid == pid then
      return false
    end
    pid = next_pid
    seen = seen + 1
  end
  return false
end

local function tag_lutris_game(window)
  if window == nil or o.has_tag(window, "game") then
    return
  end
  -- If Lutris cold-starts Steam, the Steam client inherits LUTRIS_GAME_UUID.
  if window.class == "steam" then
    return
  end
  -- A browser or terminal started from a game inherits the variable.
  if o.has_tag(window, "chromium-based-browser") or o.has_tag(window, "firefox-based-browser") or o.has_tag(window, "terminal") then
    return
  end
  if not launched_from_lutris(window.pid) then
    return
  end
  hl.dispatch(hl.dsp.window.tag({ tag = "+game", window = window }))
end

hl.on("window.open", tag_lutris_game)

for _, window in ipairs(hl.get_windows()) do
  tag_lutris_game(window)
end
