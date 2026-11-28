-- Omarchy's monitor defaults: every monitor at its preferred mode, placed
-- automatically, at the scale Hyprland picks for it. The display panel's
-- choices for a monitor (default/hypr/monitor-settings.lua) and anything in
-- hypr/monitors.lua load after these and win.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- GDK_SCALE is the factor GTK draws its own UI at, which sizes X11/XWayland
-- windows: Omarchy leaves those unscaled by the compositor so they stay crisp.
-- 1 keeps them usable on 1080p and 1440p screens, where 2 would double them;
-- a scale chosen in the display panel replaces it with one following the
-- lowest monitor scale.
hl.env("GDK_SCALE", "1")
