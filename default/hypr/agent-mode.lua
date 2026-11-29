-- Monk mode (omarchy-system-monk): Hyprland alone, for a machine that gives
-- its memory to one job, such as a local model and the agents using it.
-- Hyprland stays whole (hyprctl, keybindings, real windows, screenshots), but
-- without animations, blur or shadows, and without Xwayland: browsers,
-- Omarchy's apps and agents' tools are all Wayland. At start it shows only its
-- background, the logo with MONK beneath it (monk-mode.pam, made with
-- ImageMagick from the Omarchy font's logo glyph); autostart.lua and
-- o.exec_on_start start nothing else. Loads after the theme and before
-- ~/.config/hypr.

if o.monk_mode() then
  require("default.hypr.toggles.no-animations")
  hl.config({
    xwayland = {
      enabled = false,
    },
  })

  local image = require("default.hypr.paths").omarchy_path .. "/default/hypr/monk-mode.pam"
  hl.on("hyprland.start", function()
    hl.exec_cmd(o.launch("omarchy-tiny-background " .. o.shell_quote(image)))
  end)
end
