echo "Switch Chromium browsers that never chose a frame to the system title bar"

# On the system title bar a Chromium browser drops its own frame and gets
# Omarchy's titlebar when it floats, in place of only the empty end of its tab
# strip to drag it by. New profiles start that way; this brings along the ones
# that already exist and never chose.
#
# A running browser writes its own Preferences back when it exits, so one that
# is open can only be switched once it is closed. Rather than ask for that
# mid-update, ask for a reboot and switch it on the way down: a transient unit
# ordered before app.slice stops only once every app in it has exited, and it
# is gone after the reboot. A browser killed before it could exit cleanly
# leaves its lock behind, and keeps its own frame.
if ! running=$(omarchy-install-chromium-system-title-bar); then
  # It names the running browsers when they are why it failed. Failing with
  # none named is a write that did not go through, which stays pending.
  [[ -n $running ]] || exit 1

  unit=omarchy-chromium-system-title-bar.service
  if systemctl --user --quiet is-active "$unit" ||
    systemd-run --user --quiet --unit="$unit" --property=Type=oneshot --property=RemainAfterExit=yes \
      --property=Before=app.slice --property=ExecStop="$OMARCHY_PATH/bin/omarchy-install-chromium-system-title-bar" true; then
    omarchy-state set reboot-required
  else
    echo "Left the running browsers on their own frame."
    echo "To switch one later: Settings > Appearance > Use system title bar and borders."
  fi
fi
