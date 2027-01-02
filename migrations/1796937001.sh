echo "Install and select the Omarchy icon theme for existing users"

omarchy-pkg-drop papirus-icon-theme || true
"$OMARCHY_PATH/bin/omarchy-icons-seed-theme"
# A dconf lock on org.gnome.desktop.interface icon-theme, as a managed desktop
# sets, makes the gsettings write fail. A migration that fails stays pending
# and holds back every later one, and a lock survives reboots, so leave the
# locked setting to its owner and let the queue go on.
omarchy-theme-set-gnome || true
omarchy-theme-set-qt || true
