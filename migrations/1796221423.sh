echo "Give the HP OmniBook Ultra 14 working speakers and microphones"

# See install/hardware/hp/fix-hp-omnibook-ultra-14-speakers.sh. Migrations run
# once per user, so a later user finds the package installed and leaves the
# machine as it is.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx || omarchy-pkg-present hp-omnibook-ultra-14-audio; then
  exit 0
fi

omarchy-pkg-add hp-omnibook-ultra-14-audio
omarchy-state set reboot-required
