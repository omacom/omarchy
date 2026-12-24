-- Captive portal sign-in: a small floating window, like macOS's, that
-- omarchy-network-captive-portal closes once the internet is reachable.
-- A web app's class starts with a browser-specific prefix.
local captive_portal = "^[a-z0-9]+-ping\\.omacom\\.io__.*$"
o.window(captive_portal, { tag = "-chromium-based-browser" })
o.window(captive_portal, { float = true, center = true, size = { 900, 760 } })
