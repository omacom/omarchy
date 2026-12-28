echo "Open GTK file choosers on Recent Files instead of Documents by default"

# Make the GTK file picker ("add file" dialogs) start in Recent Files so the
# user's latest screenshot (added to recently-used.xbel by omarchy-capture-screenshot)
# is visible right away instead of falling back to the Documents folder.
if command -v gsettings >/dev/null; then
  gsettings set org.gtk.Settings.FileChooser startup-mode 'recent' || true
  # Remember nothing by default so recent files stay the landing spot.
  gsettings set org.gtk.Settings.FileChooser last-folder-uri '' || true
fi
