echo "Hide the close button GTK apps and Firefox draw in their own header bar"

# Leave a layout the user picked alone; only GNOME's default changes.
if [[ $(gsettings get org.gnome.desktop.wm.preferences button-layout) == "'appmenu:close'" ]]; then
  gsettings set org.gnome.desktop.wm.preferences button-layout ":"
fi
