echo "Give the HP OmniBook 3 16-ct0 (Snapdragon C1) working speakers, headset and microphones"

# See install/hardware/hp/fix-hp-omnibook-3-16-ct0-speakers.sh. 1794675791
# matched this model by its product name and installed the X1 OmniBook 3's
# package, whose topology its sound card never asks for, so swap it for the
# right one. Migrations run once per user, so a later user finds the package
# installed and leaves the machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-3-16-ct0 || omarchy-pkg-present hp-omnibook-3-16-ct0-audio; then
  exit 0
fi

omarchy-pkg-add hp-omnibook-3-16-ct0-audio
if omarchy-pkg-present hp-omnibook-3-audio; then
  omarchy-pkg-drop hp-omnibook-3-audio
fi
omarchy-state set reboot-required
