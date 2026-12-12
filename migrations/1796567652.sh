echo "Give the HP OmniBook 3 16-ct0 (Snapdragon C1) working speakers, headset and microphones"

# See install/hardware/hp/fix-hp-omnibook-3-16-ct0-speakers.sh. 1794675791
# matched this model by its product name and installed the X1 OmniBook 3's
# package, whose topology its sound card never asks for.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-3-16-ct0; then
  exit 0
fi

if omarchy-pkg-missing hp-omnibook-3-16-ct0-audio; then
  # Record the reboot before an interrupted install can leave the package present.
  omarchy-state set reboot-required
  omarchy-pkg-add hp-omnibook-3-16-ct0-audio
fi

omarchy-pkg-drop hp-omnibook-3-audio
