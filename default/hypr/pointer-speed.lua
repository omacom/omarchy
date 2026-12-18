-- Pointer speed picked in the menu (Setup > Pointer Speed), saved by
-- omarchy-hyprland-pointer-speed as Hyprland's input sensitivity (-1 to 1,
-- 0 being the default) in a state file.
--
-- Applied here, after the toggles and so after hypr/input.lua: a level picked
-- in the menu wins over the file. A sensitivity set per device in
-- hypr/input.lua still overrides it for that device.

local paths = require("default.hypr.paths")

local STATE_FILE = paths.state_home .. "/omarchy/input/pointer-speed"

local file = io.open(STATE_FILE, "r")
if not file then
  return
end

local value = tonumber((file:read("*l") or ""):match("^%s*(.-)%s*$"))
file:close()

if value and value >= -1 and value <= 1 then
  hl.config({ input = { sensitivity = value } })
end
