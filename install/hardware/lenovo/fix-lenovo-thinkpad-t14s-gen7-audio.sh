# Speakers, microphones, WCD9378 headset jack, and HDMI audio topology for the
# Lenovo ThinkPad T14s Gen 7 (Snapdragon X2 / Mahua).
#
# Installs lenovo-thinkpad-t14s-gen7-audio (7-FE AudioReach topology under
# /usr/lib/firmware/updates/qcom/glymur/) overriding linux-firmware-qcom's 4-FE
# copy so WCD9378 headphones/headset mic and onboard HDMI audio work alongside
# the two WSA8845 speakers and internal DMICs.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree lenovo,thinkpad-t14s-gen7; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add lenovo-thinkpad-t14s-gen7-audio
fi
