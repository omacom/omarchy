# Toasts stack newest-on-top, so the theme invitation goes first to sit below
# the keybindings one.
if ! omarchy-done check welcome-theme; then
  omarchy-notification-send -u critical -g 󰸌 "$(omarchy-i18n firstRun.themeTitle)" \
    "$(omarchy-i18n firstRun.themeBody)" \
    --exec omarchy-shell shell summon omarchy.image-picker '{"source":"themes"}'
fi

# The catalog entry holds a real newline, not a literal \n: the card renders the
# body as it arrives, and elides past three lines.
if ! omarchy-done check welcome-keybindings; then
  omarchy-notification-send -u critical -g  "$(omarchy-i18n firstRun.keybindingsTitle)" \
    "$(omarchy-i18n firstRun.keybindingsBody)" \
    --exec omarchy-menu-keybindings
fi
