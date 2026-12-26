-- The dock's layer takes no keyboard focus, so a click there never sees
-- Shift. In Hyprland 0.57.2, hl.dsp.global takes only the shortcut name and
-- calls requestBindRelease. The press stores this bind on that Shift key's
-- releaseCallbacks, and key-up runs the same bind with the key released.
-- non_consuming leaves the key for the focused window.
local opts = { non_consuming = true, ignore_mods = true, description = "Shift held for the dock" }

hl.bind("SHIFT + Shift_L", hl.dsp.global("omarchy:dock.shift"), opts)
hl.bind("SHIFT + Shift_R", hl.dsp.global("omarchy:dock.shift"), opts)
