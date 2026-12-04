echo "Allow lone Shift to restore an input method after external deactivation"

# Update only installs still carrying the shipped ActivateKeys entry (`0=Henkan`)
# alongside `Shift_L` in AltTriggerKeys, leaving custom hotkey setups alone.
config="${XDG_CONFIG_HOME:-$HOME/.config}/fcitx5/config"
if [[ -f $config ]] && awk '
  /^\[Hotkey\/ActivateKeys\]$/ { section = "activate"; next }
  /^\[Hotkey\/AltTriggerKeys\]$/ { section = "alt"; next }
  /^\[/ { section = ""; next }
  section == "activate" && /^[[:space:]]*[^#[:space:]]/ {
    if ($0 ~ /^0=Henkan$/) has_henkan = 1
    else has_other_activate = 1
  }
  section == "alt" && /=Shift_L([[:space:]]|$)/ { has_alt_shift = 1 }
  END { exit !(has_alt_shift && has_henkan && !has_other_activate) }
' "$config"; then
  sed -i --follow-symlinks '/^\[Hotkey\/ActivateKeys\]$/,/^$/ s/^0=Henkan$/0=Henkan\n1=Shift_L/' "$config"
  busctl --user call org.fcitx.Fcitx5 /controller org.fcitx.Fcitx.Controller1 ReloadConfig 2>/dev/null || true
fi
