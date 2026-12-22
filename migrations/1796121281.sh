echo "Show the terminal prompt and cursor in Foot's titlebar"

# Foot's launcher icon is its footprint inside a terminal window, which on the
# titlebar of a terminal is a window inside a window. The shipped launcher now
# names the unframed terminal prompt and cursor for titlebars; an existing
# install's copy gets the same line unless it already sets one.
shipped=$OMARCHY_PATH/applications/foot.desktop
installed=$HOME/.local/share/applications/foot.desktop

if [[ -f $installed ]] && key=$(grep -m1 '^X-Omarchy-Titlebar-Icon=' "$shipped") && ! grep -q '^X-Omarchy-Titlebar-Icon=' "$installed"; then
  KEY=$key awk '!done && /^Icon=/ { print; print ENVIRON["KEY"]; done = 1; next } { print }' "$installed" >"$installed.omarchy-migrate" &&
    cat "$installed.omarchy-migrate" >"$installed"
  rm -f "$installed.omarchy-migrate"
fi

# Drawing the icon set puts the unframed terminal icon where titlebars look for
# it right away, where it would otherwise wait for the next theme switch.
omarchy-theme-set-icons || true
