echo "Move the Fcitx Unicode shortcuts to SUPER, freeing Ctrl+Alt+Shift+U and Ctrl+Shift+U for apps"

omarchy-input-method configure --defaults

# Fcitx's ReloadConfig skips add-on settings, so reload the Unicode add-on itself.
busctl --user call org.fcitx.Fcitx5 /controller org.fcitx.Fcitx.Controller1 ReloadAddonConfig s unicode 2>/dev/null || true
