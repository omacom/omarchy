echo "Install Capitaine cursors for existing Omarchy users"

omarchy-pkg-add capitaine-cursors

# GTK apps reading the GNOME preference keep the old theme until it is set.
gsettings set org.gnome.desktop.interface cursor-theme "capitaine-cursors" 2>/dev/null || true
