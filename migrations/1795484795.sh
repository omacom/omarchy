echo "Fix display brightness controls on the Razer Blade 16 RZ09-0581"

# See install/hardware/razer/fix-razer-blade16-ptl-display-backlight.sh.
# The marker, written only after the rebuild succeeds, retries an interrupted
# rebuild and stops another user's run repeating it. A machine already booted
# with the option and drop-in in place (such as a fresh install) needs nothing.
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1795484795}"

if [[ -e $rebuild_marker ]]; then
  exit 0
fi

backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
if ! omarchy-hw-match "RZ09-0581" || ! omarchy-hw-intel-ptl || [[ -z $backends || $backends == "none" ]]; then
  exit 0
fi

if [[ " $(omarchy-boot-cmdline get razer-blade16-ptl-display-backlight) " == *" xe.enable_dpcd_backlight=1 "* ]] &&
  grep -Eqs '(^|[[:space:]])xe\.enable_dpcd_backlight=1([[:space:]]|$)' /proc/cmdline; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/razer/fix-razer-blade16-ptl-display-backlight.sh"
'

if ! sudo env PATH="$PATH" omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

sudo install -Dm644 /dev/null "$rebuild_marker"
omarchy-state set reboot-required
