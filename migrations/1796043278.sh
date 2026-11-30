echo "Install the default ZIP extractor"

omarchy-pkg-add ark
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
mkdir -p "$apps"
if [[ ! -e $apps/omarchy-extract-zip.desktop && ! -L $apps/omarchy-extract-zip.desktop ]]; then
  install -m 644 "$OMARCHY_PATH/applications/omarchy-extract-zip.desktop" "$apps/"
fi
update-desktop-database "$apps"
