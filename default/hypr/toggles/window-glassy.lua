-- Frosted glass from the glassy Starship (#14726): whatever is behind a
-- see-through window or shell surface is blurred. omarchy-theme-set-glass has
-- the terminals and GTK apps that must ask for that blur do so.
require("default.hypr.glass")()

-- Every window fades as a whole, since most apps draw their backgrounds solid.
-- GTK apps, such as Nautilus, get their blur from the backdrop-filter Glassy
-- adds to the user's gtk.css. Floating workspaces leave their opacity to this.
-- Windows fade to 85% opacity in Glassy mode. Foot terminals are exempted:
-- their app ids are shared between emulators and TUI windows, so singling one
-- out would affect all of them. omarchy-theme-set-glass adds the see-through
-- background foot needs to blur.
o.window(".*", { opacity = "0.85 0.85" })
o.window("foot", { opacity = "1.0 override 1.0 override" })

hl.layer_rule({
  match = { namespace = "^(omarchy-bar|omarchy-menu|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-clipboard|omarchy-emojis|omarchy-image-selector|omarchy-theme-browser|omarchy-keyboard-panel|omarchy-network-qr)$" },
  blur = true,
  ignore_alpha = 0.3,
})
