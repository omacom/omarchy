echo "Give the HP OmniBook X 14 (2026) and X 16 (2026) working speakers and microphones"

# See install/hardware/hp/fix-hp-omnibook-x16-speakers.sh. Migrations run
# once per user, so a later user finds the package installed and leaves the
# machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-x14-kr1xxx hp,omnibook-x16-cp1 || omarchy-pkg-present hp-omnibook-x16-audio; then
  exit 0
fi

omarchy-pkg-add hp-omnibook-x16-audio
omarchy-state set reboot-required
