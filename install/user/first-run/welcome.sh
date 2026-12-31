# Toasts stack newest-on-top, so the tour goes first, at the bottom.
if omarchy-voice available; then
  omarchy-notification-send -u critical -g  "$(omarchy-i18n firstRun.tourTitle)" \
    "$(omarchy-i18n firstRun.tourBody)" \
    --exec omarchy-tour
fi

# The catalog entry holds a real newline, not a literal \n: the card renders the
# body as it arrives, and elides past three lines.
if ! omarchy-done check welcome-keybindings; then
  omarchy-notification-send -u critical -g  "$(omarchy-i18n firstRun.keybindingsTitle)" \
    "$(omarchy-i18n firstRun.keybindingsBody)" \
    --exec omarchy-menu-keybindings
fi

if ! omarchy-done check welcome-theme; then
  omarchy-notification-send -u critical -g 󰸌 "$(omarchy-i18n firstRun.themeTitle)" \
    "$(omarchy-i18n firstRun.themeBody)" \
    --exec omarchy-shell shell summon omarchy.image-picker '{"source":"themes"}'
fi
