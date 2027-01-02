-- Window and layer rules for the Omarchy Quickshell surfaces. The
-- shell-wide bar / menu / popouts are layer-shell.

-- Keep the bar and action marker instant: no layer-shell fade/slide animation.
hl.layer_rule({ match = { namespace = "(omarchy-bar|omarchy-agent-action)" }, no_anim = true, animation = "none" })

-- Launcher, image selector, emojis, clipboard overlays, the OSD, reminders, the
-- Wi-Fi QR code and keyboard-driven panels should pop without compositor layer
-- animations. Overlays open as soon as their scale is ready, without a
-- compositor fade or slide. Panels keep their own QML opacity transition
-- for normal open/close, and skip it for panel handoff.
hl.layer_rule({ match = { namespace = "^(omarchy-menu|omarchy-image-selector|omarchy-theme-browser|omarchy-emojis|omarchy-clipboard|omarchy-keyboard-panel|omarchy-notifications|omarchy-osd|omarchy-reminders|omarchy-network-qr|omarchy-dock|omarchy-dock-preview|omarchy-dock-apps|omarchy-voice|omarchy-dictation|omarchy-visible-hotkeys)$" }, no_anim = true, animation = "none" })

-- Hyprland draws higher-order layers first within the same layer. Keep bar
-- panels and their dismissal surfaces behind the notification deck.
hl.layer_rule({ match = { namespace = "^omarchy-keyboard-panel(-dismiss)?$" }, order = 1 })

-- A boot intro hands the desktop between OWE's video layer and the shell's
-- background layer. The media fades itself, so a compositor fade on either
-- layer only dips the screen toward the empty desktop during the handoff.
hl.layer_rule({ match = { namespace = "^(omarchy-background|owe-background)$" }, no_anim = true, animation = "none" })

-- The shutdown cover fades itself into the Plymouth logo before poweroff/reboot.
hl.layer_rule({ match = { namespace = "omarchy-shutdown" }, no_anim = true, animation = "none" })

-- The restart cover is a still of the screen it covers and fades itself out.
hl.layer_rule({ match = { namespace = "omarchy-restart-cover" }, no_anim = true, animation = "none" })

-- Dev gallery is the main shell workbench; open it maximized like
-- SUPER+ALT+F so component previews have the whole workspace.
o.window({ class = "^org.quickshell$", title = "^Omarchy shell – dev gallery$" }, { maximize = true })

-- A dock in the bar stands on it, whichever of the two came last.
hl.layer_rule({ match = { namespace = "^omarchy-dock$" }, order = -1 })
