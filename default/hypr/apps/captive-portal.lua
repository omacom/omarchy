-- Captive portal sign-in: a floating window, like macOS's, that
-- omarchy-network-captive-portal closes once the internet is reachable.
-- Make room for the 768px CSS breakpoint at larger text sizes.
local captive_portal = "^chrome-ping\\.omacom\\.io__.*$"
o.window(captive_portal, { tag = "-chromium-based-browser" })
o.window(captive_portal, { float = true, center = true, size = { "min(1100,monitor_w)", 760 } })
