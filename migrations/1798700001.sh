echo "Install Lenovo IdeaPad Slim 5 15Q8Y11 4-FE AudioReach topology"

# See install/hardware/lenovo/fix-lenovo-ideapad-slim-5-15q8y11-audio.sh.
# Migrations run once per user, so a later user finds the package installed and
# leaves the machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree lenovo,ideapad-slim5x-15q8y11 || omarchy-pkg-present lenovo-ideapad-slim-5-15q8y11-audio; then
  exit 0
fi

if ! LC_ALL=C pacman -Si lenovo-ideapad-slim-5-15q8y11-audio >/dev/null 2>&1; then
  echo "Waiting for lenovo-ideapad-slim-5-15q8y11-audio to land in the configured repositories"
  exit 75
fi

# Record the reboot before an interrupted install can leave the package present.
omarchy-state set reboot-required
omarchy-pkg-add lenovo-ideapad-slim-5-15q8y11-audio
