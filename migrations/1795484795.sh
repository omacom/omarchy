echo "Fix display brightness controls on the Razer Blade 16 RZ09-0581"

rebuild_marker=/var/lib/omarchy/migrations/1795484795

# The marker, written only after the rebuild succeeds, retries an interrupted rebuild and stops another user's run repeating it.
# A machine already booted with the option (a fresh install, which only marks the first user's migrations) needs nothing.
if omarchy-hw-match "RZ09-0581" && omarchy-hw-intel-ptl && [[ ! -e $rebuild_marker ]] &&
  ! { grep -Eqs '(^| )xe\.enable_dpcd_backlight=1( |$)' /proc/cmdline; }; then
  source "$OMARCHY_PATH/install/hardware/razer/fix-razer-blade16-ptl-display-backlight.sh"

  sudo omarchy-boot-rebuild

  omarchy-state set reboot-required
  sudo install -Dm644 /dev/null "$rebuild_marker"
fi
