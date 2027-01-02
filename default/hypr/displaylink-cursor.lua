local evdi_module = os.getenv("OMARCHY_EVDI_MODULE_PATH") or "/sys/module/evdi"

local function evdi_loaded()
  local initstate = io.open(evdi_module .. "/initstate", "r")
  if initstate then
    initstate:close()
    return true
  end

  return false
end

local loaded_at_config = evdi_loaded()
if loaded_at_config then
  -- DisplayLink can leave a hardware cursor on the output the pointer left.
  hl.config({ cursor = { no_hardware_cursors = true } })
end

local reload_requested = false
local function refresh_cursor_default()
  if not reload_requested and evdi_loaded() ~= loaded_at_config then
    reload_requested = true
    hl.exec_cmd("omarchy-hyprland-reload-guard paused || OMARCHY_RELOAD_SKIP_REPLACED=1 omarchy-restart-hyprctl")
  end
end

hl.on("hyprland.start", refresh_cursor_default)
hl.on("monitor.added", refresh_cursor_default)
hl.on("monitor.removed", refresh_cursor_default)
