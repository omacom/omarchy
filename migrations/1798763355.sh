echo "Let Grok Build use the GNOME keyring, which it can't find by itself on Hyprland"

conf=~/.config/cursor-flags.conf
if [[ ! -f $conf ]]; then
  cp "$OMARCHY_PATH/config/cursor-flags.conf" "$conf"
elif ! grep -q -- '^--password-store=' "$conf"; then
  [[ -n $(tail -c1 "$conf") ]] && echo >>"$conf"
  cat "$OMARCHY_PATH/config/cursor-flags.conf" >>"$conf"
fi
