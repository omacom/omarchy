-- Bind middle-click only while a floating workspace is focused. Tiled apps
-- retain their normal middle-click behavior (paste, open link, close tab, ...).
local paths = require("default.hypr.paths")
local modes = require("default.hypr.workspace-modes")
local enabled = io.open(paths.home .. "/.local/state/omarchy/toggles/window-overview-middle-click", "r")
if not enabled then return end
enabled:close()

-- Any unbind or override of mouse:274 expires this handle, and Hyprland 0.56
-- dereferences an expired handle in every method but tostring().
local function bind_alive(keybind)
  return keybind ~= nil and tostring(keybind) ~= "HL.Keybind(expired)"
end

local binding = hl.bind("mouse:274", hl.dsp.exec_cmd("omarchy-hyprland-window-overview"))
local function update()
  if not bind_alive(binding) then return end
  local workspace = hl.get_active_workspace()
  local floating = workspace and modes.is_floating(workspace.id)
  binding:set_enabled(floating == true)
end

-- Focus events can arrive before the active monitor/workspace is committed.
-- Coalesce them and inspect the destination once the dispatch has finished.
local pending = false
local function schedule_update()
  if pending then return end
  pending = true
  hl.timer(function()
    pending = false
    update()
  end, { type = "oneshot", timeout = 1 })
end

modes.on_change(schedule_update)
hl.on("workspace.active", schedule_update)
hl.on("monitor.focused", schedule_update)
update()
