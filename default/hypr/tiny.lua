-- Tiny (omarchy-system-tiny): Hyprland alone, for a machine with little memory
-- or one that gives its memory to one job, such as a local model. Hyprland
-- stays whole (hyprctl, keybindings, real windows, screenshots), but without
-- animations, blur or shadows, and without Xwayland: browsers, Omarchy's apps
-- and agents' tools are all Wayland. At start it shows its background, the
-- logo with TINY beneath it (tiny.pam, made with ImageMagick from the Omarchy
-- font's logo glyph), and a terminal; autostart.lua and o.exec_on_start start
-- nothing else. Loads after the theme and before ~/.config/hypr.

if o.tiny() then
  require("default.hypr.toggles.no-animations")
  hl.config({
    xwayland = {
      enabled = false,
    },
  })

  local image = require("default.hypr.paths").omarchy_path .. "/default/hypr/tiny.pam"
  hl.on("hyprland.start", function()
    hl.exec_cmd(o.launch("omarchy-tiny-background " .. o.shell_quote(image)))
    hl.exec_cmd("omarchy-launch-terminal")
  end)
end
