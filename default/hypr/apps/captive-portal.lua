-- Captive portal sign-in: a floating window, like macOS's, that
-- omarchy-network-captive-portal closes once the internet is reachable.
-- Wide enough to stay above common 768px desktop CSS breakpoints even when
-- omarchy-display-text-size raises GTK's text-scaling-factor.
local captive_portal = "^chrome-ping\\.omacom\\.io__.*$"
o.window(captive_portal, { tag = "-chromium-based-browser" })
o.window(captive_portal, { float = true, center = true, size = { 1100, 760 } })
