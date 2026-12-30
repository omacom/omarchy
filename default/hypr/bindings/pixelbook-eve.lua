local paths = require("default.hypr.paths")

if not o.shell_succeeds(o.shell_quote(paths.omarchy_path .. "/bin/omarchy-hw-google-pixelbook-eve")) then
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
  local fn = "F" .. index
  o.bind("SUPER + " .. key, "Send " .. fn, send_shortcut_once("", fn))
end
