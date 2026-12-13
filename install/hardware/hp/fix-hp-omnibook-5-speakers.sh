# Speakers, headset and microphones for the HP OmniBook 5 (14-he0xxx and
# 16-bf0xxx, Snapdragon X Plus X1P-42-100).
#
# The sound card asks for a board-named AudioReach topology that linux-firmware
# does not carry, so without the package it never registers and there are no
# internal speakers, headset or microphones. alsa-ucm-conf already carries the
# HP-OMNIBOOK-5 UCM profile.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-5; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add hp-omnibook-5-audio
fi
