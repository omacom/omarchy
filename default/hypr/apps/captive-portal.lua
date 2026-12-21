-- Captive portal sign-in: a small floating window, like macOS's, that
-- omarchy-network-captive-portal closes once the internet is reachable.
-- Any browser: a web app's class starts with its browser's executable name.
local captive_portal = "^[a-z0-9]+-ping\\.omacom\\.io__.*$"
o.window(captive_portal, { tag = "-chromium-based-browser" })
o.window(captive_portal, { float = true, center = true, size = { 900, 760 } })
