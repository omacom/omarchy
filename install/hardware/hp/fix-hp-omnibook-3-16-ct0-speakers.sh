# Speakers, headset and microphones for the HP OmniBook 3 16-ct0 (Snapdragon
# C1, sc7280).
#
# The sound card asks for a board-named topology and UCM profile that
# linux-firmware and alsa-ucm-conf do not carry, so without the package it never
# registers and there is no speaker, headset or microphone.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-3-16-ct0; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add hp-omnibook-3-16-ct0-audio
fi
