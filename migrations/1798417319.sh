echo "Install ThinkPad T14s Gen 7 7-FE AudioReach topology"

# See install/hardware/lenovo/fix-lenovo-thinkpad-t14s-gen7-audio.sh.
# Migrations run once per user, so a later user finds the package installed and
# leaves the machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree lenovo,thinkpad-t14s-gen7 || omarchy-pkg-present lenovo-thinkpad-t14s-gen7-audio; then
  exit 0
fi

if ! LC_ALL=C pacman -Si lenovo-thinkpad-t14s-gen7-audio >/dev/null 2>&1; then
  echo "Waiting for lenovo-thinkpad-t14s-gen7-audio to land in the configured repositories"
  exit 75
fi

# Record the reboot before an interrupted install can leave the package present.
omarchy-state set reboot-required
omarchy-pkg-add lenovo-thinkpad-t14s-gen7-audio
