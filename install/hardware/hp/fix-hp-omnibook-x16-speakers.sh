# Speakers and microphones for the HP OmniBook X 14 (14-kr1xxx) and
# HP OmniBook X 16 (16-cp1xxx), board 8F46 (Snapdragon X2).
#
# Both device trees name the sound card HP-OmniBook-X16, which asks for a
# board-named AudioReach topology and UCM profile that linux-firmware and
# alsa-ucm-conf do not carry yet. Without the package the card never registers
# and there are no internal speakers or microphones.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-x14-kr1xxx hp,omnibook-x16-cp1; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add hp-omnibook-x16-audio
fi
