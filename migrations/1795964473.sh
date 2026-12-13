echo "Start Chromium browsers that have no profile yet on the system title bar"

# The earlier switch reached the profiles that existed when it ran. A browser
# that was installed and never opened, as Chrome is on a fresh install, had
# none, and made its first on a frame of its own. This gives such a browser a
# first profile on the system title bar, and switches the ones made since.
#
# A running browser writes its own Preferences back when it exits, so one that
# is open is queued for the next login, which runs before it is open again.
if ! running=$(omarchy-install-chromium-system-title-bar); then
  # It names the running browsers when they are why it failed. Failing with
  # none named is a write that did not go through, which stays pending.
  [[ -n $running ]] || exit 1

  omarchy-provision-next-boot add omarchy-install-chromium-system-title-bar
  omarchy-state set reboot-required
fi
