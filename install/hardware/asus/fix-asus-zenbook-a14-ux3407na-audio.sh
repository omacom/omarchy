# Headphone jack for the ASUS Zenbook A14 X2 (UX3407NA, Snapdragon X2 Elite / Glymur).
#
# linux-firmware-qcom's topology for this laptop only carries the speakers and
# internal microphones, so the sound card registers without the headphone
# output and headset microphone. The package's topology adds both.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add asus-zenbook-a14-ux3407na-audio
fi
