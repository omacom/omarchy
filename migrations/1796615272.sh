echo "Install omarchy-splashd for the native DRM boot splash"

# omarchy-settings switches the busybox HOOKS baseline to omarchy-splash once
# /usr/lib/omarchy-splash/omarchy-splashd is present, and 90-omarchy-boot-splash.hook
# rebuilds the boot images when it installs. Wait until that baseline is in place.
if ! grep -qF /usr/lib/omarchy-splash/omarchy-splashd /etc/mkinitcpio.conf.d/00-omarchy-hooks.conf 2>/dev/null; then
  echo "Waiting for omarchy-settings with the native omarchy-splashd boot splash"
  exit 75
fi

if omarchy-pkg-missing omarchy-splashd; then
  # Record the reboot before an interrupted install can leave the package present.
  omarchy-state set reboot-required
  omarchy-pkg-add omarchy-splashd
fi
