echo "Move Fcitx Quick Phrase off the German notification shortcut"

omarchy-input-method configure --defaults ||
  echo "Could not update the Fcitx Quick Phrase shortcut; leaving the rest of the migration queue to continue." >&2
