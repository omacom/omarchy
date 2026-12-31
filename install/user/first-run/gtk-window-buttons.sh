# Windows are closed, moved and tiled with keybindings and Omarchy's titlebar,
# so GTK apps and Firefox leave their own close button out of the header bar.
omarchy-gtk-settings gtk-3.0 gtk-decoration-layout=:
omarchy-gtk-settings gtk-4.0 gtk-decoration-layout=:
gsettings set org.gnome.desktop.wm.preferences button-layout ":" >/dev/null 2>&1 || true
