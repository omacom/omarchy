-- Minimized windows wait on special:minimized, a store the dock brings them
-- back from onto the workspace in front of the user. The store is never meant
-- to be looked at. Anything else that focuses a minimized window, such as an
-- app asking to be brought forward when a link opens in it, has Hyprland show
-- the whole store over the screen instead: the window stays above everything,
-- cannot be minimized again, and a window that opens meanwhile lands in the
-- store without the floating mode or a titlebar.
--
-- So a minimized window that gets focus comes back the way the dock brings it.
-- Hyprland focuses a window in the store whenever it shows it, so the store
-- never stays on screen.

local STORE = "minimized"
local STORE_WORKSPACE = "special:" .. STORE

local M = {}

local function in_store(window)
  return window ~= nil and window.workspace ~= nil and window.workspace.name == STORE_WORKSPACE
end

local function showing_store(monitor)
  local special = monitor and monitor.active_special_workspace
  return special ~= nil and special.name == STORE_WORKSPACE
end

-- The dock's own steps: onto the workspace in front, without animating in,
-- focused and on top.
function M.bring_back(window)
  local monitor = hl.get_active_monitor()
  local workspace = monitor and monitor.active_workspace
  if not workspace or workspace.id < 1 then
    return
  end

  hl.dispatch(hl.dsp.window.set_prop({ prop = "no_anim", value = "1", window = window }))
  hl.dispatch(hl.dsp.window.move({ workspace = tostring(workspace.id), window = window }))

  -- Hyprland closes the store once its last window leaves; one still holding
  -- other minimized windows would stay over the screen.
  if showing_store(hl.get_active_monitor()) then
    hl.dispatch(hl.dsp.workspace.toggle_special(STORE))
  end

  hl.dispatch(hl.dsp.focus({ window = window }))
  hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = window }))

  hl.timer(function()
    hl.dispatch(hl.dsp.window.set_prop({ prop = "no_anim", value = "unset", window = window }))
  end, { type = "oneshot", timeout = 400 })
end

-- Focus is reported while Hyprland is still showing the store, first for the
-- window last focused there and then for the one asked for. Moving a window or
-- closing the store from inside that leaves Hyprland to finish showing a store
-- it no longer counts as shown: drawn over the screen with nothing to close it,
-- and the other window brought back too. So the window holding focus once
-- Hyprland is done is the one that comes back.
local pending = false

hl.on("window.active", function(window)
  if pending or not in_store(window) then
    return
  end

  pending = true
  hl.timer(function()
    pending = false
    local active = hl.get_active_window()
    if in_store(active) then
      M.bring_back(active)
    end
  end, { type = "oneshot", timeout = 1 })
end)

-- Hyprland draws a special workspace on every frame until it has faded out,
-- and the store, never shown, never fades out. Hidden, it shows nothing, unless
-- it holds a maximized or fullscreen window: then every window Hyprland lets
-- over that one is drawn over the screen, above everything, while it waits in
-- the store. So a window waits there at its own size. Its fullscreen state is
-- kept on a tag and given back when it leaves, whichever way it leaves.
local FULLSCREEN_TAG = "omarchy-minimized-fullscreen-"
local FULLSCREEN_TAG_PATTERN = "^omarchy%-minimized%-fullscreen%-(%d+)%-(%d+)$"

local function tag(window, change)
  hl.dispatch(hl.dsp.window.tag({ tag = change, window = window }))
end

local function set_fullscreen(window, internal, client)
  hl.dispatch(hl.dsp.window.fullscreen_state({ internal = internal, client = client, action = "set", window = window }))
end

local function put_away_fullscreen(window)
  local internal, client = window.fullscreen or 0, window.fullscreen_client or 0
  if internal == 0 then
    return
  end

  tag(window, "+" .. FULLSCREEN_TAG .. internal .. "-" .. client)
  set_fullscreen(window, 0, 0)
end

local function give_back_fullscreen(window)
  for _, name in ipairs(window.tags or {}) do
    local internal, client = name:match(FULLSCREEN_TAG_PATTERN)
    if internal then
      tag(window, "-" .. name)
      set_fullscreen(window, tonumber(internal), tonumber(client))
      return
    end
  end
end

-- A move is still being committed when this fires. Let it land first.
hl.on("window.move_to_workspace", function(window)
  hl.timer(function()
    if not window.mapped then
      return
    end

    if in_store(window) then
      put_away_fullscreen(window)
    else
      give_back_fullscreen(window)
    end
  end, { type = "oneshot", timeout = 1 })
end)

-- Windows minimized before this was loaded.
for _, window in ipairs(hl.get_windows()) do
  if in_store(window) then
    put_away_fullscreen(window)
  end
end

return M
