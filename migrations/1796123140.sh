echo "Show an unframed pulse icon in Activity Monitor's titlebar"

# Activity Monitor's launcher icon is a full btop dashboard inside a terminal
# window, which reads as cramped on a titlebar. The shipped launcher now names
# an unframed pulse icon for titlebars; an existing install's copy gets the
# same line unless it already sets one.
shipped="$OMARCHY_PATH/applications/Activity Monitor.desktop"
installed="$HOME/.local/share/applications/Activity Monitor.desktop"

if [[ -f $installed ]] && key=$(grep -m1 '^X-Omarchy-Titlebar-Icon=' "$shipped") && ! grep -q '^X-Omarchy-Titlebar-Icon=' "$installed"; then
  KEY=$key awk '!done && /^Icon=/ { print; print ENVIRON["KEY"]; done = 1; next } { print }' "$installed" >"$installed.omarchy-migrate" &&
    cat "$installed.omarchy-migrate" >"$installed"
  rm -f "$installed.omarchy-migrate"
fi

# Drawing the icon set puts the unframed pulse icon where titlebars look for it
# right away, where it would otherwise wait for the next theme switch.
omarchy-theme-set-icons || true
