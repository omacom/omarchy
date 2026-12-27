echo "Color Microsoft Edge to match the current theme"

[[ -f ${XDG_CONFIG_HOME:-$HOME/.config}/microsoft-edge-stable-flags.conf ]] || exit 0

# Only cosmetic, and the next theme change redoes it. A user who may not write
# the other browsers' policy would otherwise never get past this migration.
omarchy-theme-set-browser || true
