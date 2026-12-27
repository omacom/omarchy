echo "Color Microsoft Edge to match the current theme"

[[ -f ${XDG_CONFIG_HOME:-$HOME/.config}/microsoft-edge-stable-flags.conf ]] || exit 0

# Keep this per-user. Writing system browser policies can prompt for a password.
omarchy-theme-set-browser --edge-only || true
