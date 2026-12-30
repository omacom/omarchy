# Display power management on the HP OmniBook Ultra Laptop 14-kg0xxx
# (Snapdragon X2 Elite, Glymur / Mahua).

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  # Enable Panel Self Refresh (msm.psr_enabled=1) on the Samsung 2880x1800
  # 120 Hz OLED panel (SDC 0x4215, DPCD 0x70 = 0x04, PSR2 + Early Transport)
  # so ae01000.display-controller runtime-suspends on static screens
  # (~1.1-1.7 W idle power savings).
  omarchy-hw-msm-psr-sync --allow-early-install hp-omnibook-ultra-14-psr >/dev/null
fi
