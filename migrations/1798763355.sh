echo "Let Grok Build use the GNOME keyring, which it can't find by itself on Hyprland"

# A dotfile manager may keep this file read-only; that mustn't hold back later migrations.
conf=~/.config/cursor-flags.conf
if [[ ! -f $conf ]]; then
  cp "$OMARCHY_PATH/config/cursor-flags.conf" "$conf" || true
elif ! grep -q -- '^--password-store=' "$conf"; then
  printf '\n%s\n' "$(<"$OMARCHY_PATH/config/cursor-flags.conf")" >>"$conf" || true
fi
