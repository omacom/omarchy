-- Monk mode (omarchy-system-monk): Hyprland alone, for a machine that gives
-- its memory to one job, such as a local model and the agents using it.
-- Hyprland stays whole (hyprctl, keybindings, real windows, screenshots), but
-- without animations, blur or shadows, and without Xwayland: browsers,
-- Omarchy's apps and agents' tools are all Wayland. At start it shows only its
-- background, the logo and MONK that omarchy-system-monk drew when monk mode
-- was armed; autostart.lua and o.exec_on_start start nothing else. Loads after
-- the theme and before ~/.config/hypr.

if o.monk_mode() then
  require("default.hypr.toggles.no-animations")
  hl.config({
    xwayland = {
      enabled = false,
    },
  })

  hl.on("hyprland.start", function()
    local cache = os.getenv("XDG_CACHE_HOME") or (os.getenv("HOME") .. "/.cache")
    hl.exec_cmd(o.launch("omarchy-tiny-background " .. o.shell_quote(cache .. "/omarchy/monk-mode/background.pam")))
  end)
end
