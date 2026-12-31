# Speakers, microphones, WCD9378 headset jack, and DisplayPort audio topology
# for the Acer Swift Spin 14 AI (SFSP14-Q51T, Snapdragon X2 Elite / Mahua).
#
# Installs acer-swift-spin-14-ai-audio (4-FE AudioReach topology under
# /usr/lib/firmware/updates/qcom/glymur/) so the two WSA8845 speakers, internal
# DMICs, WCD9378 3.5 mm combo jack, and USB-C DisplayPort audio outputs work
# together with alsa-ucm-conf's Acer Swift Spin 14 AI profile.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree acer,swift-sfsp14-q51t; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add acer-swift-spin-14-ai-audio
fi
