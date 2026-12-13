echo "Give the HP OmniBook 5 (Snapdragon X Plus) working speakers, headset and microphones"

# See install/hardware/hp/fix-hp-omnibook-5-speakers.sh. Migrations run once
# per user, so a later user finds the package installed and leaves the machine
# as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-5 || omarchy-pkg-present hp-omnibook-5-audio; then
  exit 0
fi

if ! pacman -Si hp-omnibook-5-audio &>/dev/null; then
  echo "Waiting for hp-omnibook-5-audio to land in the configured repositories"
  exit 75
fi

# Record the reboot before an interrupted install can leave the package present.
omarchy-state set reboot-required
omarchy-pkg-add hp-omnibook-5-audio
