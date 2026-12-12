#!/bin/bash
# XRING O3 SoC sleep hook: quiesce MT6653 Wi-Fi PCIe (wlan_drv_gen4m_eap_6653)
# before s2idle so mtk_pci_suspend does not abort with -EAGAIN (-11).
set -u

case "${1:-}" in
  pre)
    if [[ -d /sys/class/net/wlan0 ]]; then
      iw dev wlan0 disconnect 2>/dev/null || true
      for _ in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20; do
        IFS= read -r state 2>/dev/null < /sys/class/net/wlan0/operstate || state=down
        [[ $state == "down" ]] && break
        sleep 0.05
      done
      # Allow wlan_drv_gen4m_eap_6653 aisFsm -> IDLE and HIF/FW-own to settle.
      sleep 0.35
    fi
    ;;
  post)
    # Re-apply active power profile (including wlan0 power_save) after resume.
    if [[ -x /usr/lib/loa/power-profile.sh ]]; then
      /usr/lib/loa/power-profile.sh apply >/dev/null 2>&1 || true
    fi
    ;;
esac

exit 0
