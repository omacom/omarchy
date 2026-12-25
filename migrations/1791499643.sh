echo "Fix display brightness controls on the ASUS ROG Zephyrus G16 GU605MY"

rebuild_marker=/var/lib/omarchy/migrations/1791499643
cmdline_group=asus-gu605my-display-backlight
backlight_param=i915.enable_dpcd_backlight=3

omarchy-hw-match "GU605MY" || exit 0
[[ ! -e $rebuild_marker ]] || exit 0

backends=$(omarchy-boot-backend --managed)
[[ -n $backends && $backends != "none" ]] || exit 0

# Fresh installs already boot with the option, but only mark migrations for the first user.
if [[ $(omarchy-boot-cmdline get "$cmdline_group") == "$backlight_param" ]] &&
  grep -Eqs '(^|[[:space:]])i915\.enable_dpcd_backlight=3([[:space:]]|$)' /proc/cmdline; then
  exit 0
fi

sudo omarchy-boot-cmdline set "$cmdline_group" "$backlight_param"
if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$rebuild_marker"
