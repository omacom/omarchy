dofile("/usr/share/omarchy/default/hypr/bootstrap.lua")
require("default.hypr.helpers")
require("default.hypr.looknfeel")
require("default.hypr.monitor-workspaces")
require("default.hypr.bindings.tiling")
hl.monitor({ output = "Virtual-1", mode = "1024x768@30", position = "0x0", scale = 1 })
hl.config({
  ecosystem = { no_update_news = true, no_donation_nag = true },
  animations = { enabled = false },
  decoration = { blur = { enabled = false }, shadow = { enabled = false } },
  misc = { disable_hyprland_logo = true, disable_splash_rendering = true },
})
o.bind("SUPER + Return", "Terminal", "foot")
hl.on("hyprland.start", function()
  hl.exec_cmd("dbus-update-activation-environment WAYLAND_DISPLAY DISPLAY HYPRLAND_INSTANCE_SIGNATURE XDG_CURRENT_DESKTOP && /usr/local/lib/touchpad-omarchy/panel.py")
  hl.exec_cmd("/usr/local/lib/touchpad-omarchy/stream.py")
end)
