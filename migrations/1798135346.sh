echo "Add Theme Studio to the app launcher"

# New installs get the launcher with the other default ones; existing ones
# get it here.
launcher="$HOME/.local/share/applications/Theme Studio.desktop"
if [[ ! -e $launcher ]]; then
  mkdir -p "${launcher%/*}"
  cp "$OMARCHY_PATH/applications/Theme Studio.desktop" "$launcher"
fi

# Drawing the icon set puts its themed icon in the launcher right away, where
# it would otherwise wait for the next theme switch.
omarchy-theme-set-icons || true
