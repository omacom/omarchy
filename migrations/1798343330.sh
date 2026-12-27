echo "Color Microsoft Edge to match the current theme"

[[ -f ~/.config/microsoft-edge-stable-flags.conf ]] || exit 0
omarchy-theme-set-browser
