-- Hyprland loads bindings on its main thread, so don't wait for a shell probe.
local function dmi(field)
  local dir = os.getenv("OMARCHY_DMI_DIR") or "/sys/class/dmi/id"
  local file = io.open(dir .. "/" .. field, "r")
  if not file then return end
  local value = file:read("*l")
  file:close()
  return value
end

if dmi("sys_vendor") ~= "Google" or dmi("product_name") ~= "Eve" then
  return
end

-- systemd's Eve keyboard map gives the top row its printed actions. The
-- Pixelbook has no Fn key, so hold Search (Super) for F1 through F10.
local send_shortcut_once = require("default.hypr.send-shortcut")
local top_row = {
  "XF86Back", "XF86Reload", "XF86FullScreen", "XF86LaunchA", "XF86MonBrightnessDown",
  "XF86MonBrightnessUp", "XF86AudioPlay", "XF86AudioMute", "XF86AudioLowerVolume", "XF86AudioRaiseVolume",
}

for index, key in ipairs(top_row) do
  o.bind("SUPER + " .. key, "Send F" .. index, send_shortcut_once("", "F" .. index))
end
