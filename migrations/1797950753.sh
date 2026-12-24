echo "Give the Lenovo Yoga Slim 7 14Q8Y11 and Slim 7x Gen 11 working speakers and microphones"

# See install/hardware/lenovo/fix-lenovo-yoga-slim-7-14q8y11-speakers.sh.
# Migrations run once per user, so a later user finds the package installed and
# leaves the machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree lenovo,yoga-slim7x-gen11-kalambo lenovo,yoga-slim7x-gen11 || omarchy-pkg-present lenovo-yoga-slim-7-14q8y11-audio; then
  exit 0
fi

if ! LC_ALL=C pacman -Si lenovo-yoga-slim-7-14q8y11-audio >/dev/null 2>&1; then
  echo "Waiting for lenovo-yoga-slim-7-14q8y11-audio to land in the configured repositories"
  exit 75
fi

# Record the reboot before an interrupted install can leave the package present.
omarchy-state set reboot-required
omarchy-pkg-add lenovo-yoga-slim-7-14q8y11-audio
