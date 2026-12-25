gsettings set org.gnome.desktop.interface gtk-theme "Adwaita-dark"
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
gsettings set org.gnome.desktop.interface icon-theme "Adwaita"
# The ISO applies the initial theme headlessly, which skips
# omarchy-theme-set-gnome, so GTK would keep its default cursor until a switch.
gsettings set org.gnome.desktop.interface cursor-theme "capitaine-cursors"
