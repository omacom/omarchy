echo "Move the Fcitx Unicode and preedit shortcuts to SUPER, freeing Ctrl+Alt+Shift+U, Ctrl+Shift+U and Ctrl+Alt+P for apps"

omarchy-input-method configure --defaults

# Existing installs keep their hotkey sections as the user's choice, so add the
# preedit toggle only where the config has none and Fcitx's Ctrl+Alt+P applies.
config="${XDG_CONFIG_HOME:-$HOME/.config}/fcitx5/config"
if [[ -f $config ]] && ! grep -q '^\[Hotkey/TogglePreedit\]$' "$config"; then
  printf '\n[Hotkey/TogglePreedit]\n0=Control+Alt+Super+P\n' >>"$(readlink -f "$config")"
fi

# ReloadConfig covers the global hotkeys but skips add-on settings, so reload the Unicode add-on itself.
busctl --user call org.fcitx.Fcitx5 /controller org.fcitx.Fcitx.Controller1 ReloadConfig 2>/dev/null || true
busctl --user call org.fcitx.Fcitx5 /controller org.fcitx.Fcitx.Controller1 ReloadAddonConfig s unicode 2>/dev/null || true
