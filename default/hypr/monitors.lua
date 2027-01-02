-- Omarchy's monitor defaults: every monitor at its preferred mode, placed
-- automatically, at the scale Hyprland picks for it. The display panel's
-- choices for a monitor (default/hypr/monitor-settings.lua) and anything in
-- hypr/monitors.lua load after these and win.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- Clear the previous scale on reload so monitor-settings.lua can distinguish
-- an explicit value from hypr/monitors.lua from one Omarchy computed earlier.
hl.env("GDK_SCALE", "")
