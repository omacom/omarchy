# Speakers, headset and microphones for the Acer Aspire 14 AI A14-11M
# (Snapdragon X X1-26-100).
#
# The sound card asks for a board-named topology that linux-firmware doesn't
# carry, so without the package it never registers and there is no speaker or
# microphone. Its UCM profile comes with alsa-ucm-conf.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match "Aspire A14-11M"; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add acer-aspire-14-ai-audio
fi
