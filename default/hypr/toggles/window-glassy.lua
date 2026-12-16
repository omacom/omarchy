-- Glassy windows: every window fades a little (0.88 active / 0.84 inactive)
-- over the shared deep blur, browsers and content apps included. Terminals
-- override the fade back to full opacity because they carry their own 0.82
-- background-only alpha (omarchy-theme-set-glass), keeping their text solid.
require("default.hypr.glass")()

o.window(".*", { opacity = "0.88 0.84" })
-- Class match, not the terminal tag: tags land after class rules at window
-- creation, so a tag rule would miss the catch-all until a later reload.
o.window(
  "(Alacritty|kitty|com\\.mitchellh\\.ghostty|foot|org\\.codeberg\\.dnkl\\.foot|wezterm|org\\.omarchy\\..*|TUI\\..*)",
  { opacity = "1.0 override 1.0 override" }
)

hl.layer_rule({
  match = { namespace = "^(omarchy-bar|omarchy-menu|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-clipboard|omarchy-emojis|omarchy-image-selector|omarchy-keyboard-panel|omarchy-network-qr)$" },
  blur = true,
  ignore_alpha = 0.3,
})
