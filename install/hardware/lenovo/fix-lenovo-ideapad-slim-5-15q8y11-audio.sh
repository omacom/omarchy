# Speakers, microphones, WCD9378 headset jack, and DisplayPort audio topology
# for the Lenovo IdeaPad Slim 5 15Q8Y11 (83RL, Snapdragon X2 Plus / Kalambo).
#
# Installs lenovo-ideapad-slim-5-15q8y11-audio (4-FE AudioReach topology under
# /usr/lib/firmware/updates/qcom/glymur/) so the two WSA8845 speakers, internal
# DMICs, WCD9378 3.5 mm combo jack, and USB-C DisplayPort audio outputs work
# together with alsa-ucm-conf's Lenovo IdeaPad Slim 5 15Q8Y11 profile.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree lenovo,ideapad-slim5x-15q8y11; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add lenovo-ideapad-slim-5-15q8y11-audio
fi
