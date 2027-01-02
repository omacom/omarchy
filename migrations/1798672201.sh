echo "Install Acer Swift Spin 14 AI 4-FE AudioReach topology"

# See install/hardware/acer/fix-acer-swift-spin-14-ai-audio.sh.
# Migrations run once per user, so a later user finds the package installed and
# leaves the machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree acer,swift-sfsp14-q51t || omarchy-pkg-present acer-swift-spin-14-ai-audio; then
  exit 0
fi

if ! LC_ALL=C pacman -Si acer-swift-spin-14-ai-audio >/dev/null 2>&1; then
  echo "Waiting for acer-swift-spin-14-ai-audio to land in the configured repositories"
  exit 75
fi

# Record the reboot before an interrupted install can leave the package present.
omarchy-state set reboot-required
omarchy-pkg-add acer-swift-spin-14-ai-audio
