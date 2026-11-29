-- Monk mode (omarchy-system-monk): Hyprland alone, for a machine that gives
-- its memory to one job, such as a local model and the agents using it.
-- Hyprland stays whole (hyprctl, keybindings, real windows, screenshots), but
-- without animations, blur or shadows, and without Xwayland: browsers,
-- Omarchy's apps and agents' tools are all Wayland. default/hypr/autostart.lua and o.exec_on_start start
-- nothing but the background. Loads after the theme and before ~/.config/hypr.

if o.monk_mode() then
  require("default.hypr.toggles.no-animations")
  hl.config({
    xwayland = {
      enabled = false,
    },
  })
end
