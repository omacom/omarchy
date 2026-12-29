echo "Install the Qualcomm Wi-Fi card package on machines an earlier migration skipped"

# 1794417300 looked for the card with `lspci | grep -q` under pipefail, which can
# fail on a machine with many PCI devices although the card is there. Such a
# machine has no ath12k-board-fallback, and so not the working WCN6855 firmware
# it ships either. The driver loads both when it probes the card, so a copy the
# package installs takes effect after a reboot.
if omarchy-pkg-missing ath12k-board-fallback; then
  bash -euo pipefail -c 'source "$OMARCHY_PATH/install/hardware/fix-ath12k-board-data.sh"'
  if omarchy-pkg-present ath12k-board-fallback && [[ -s /var/lib/ath12k-board-fallback/installed ]]; then
    omarchy-state set reboot-required
  fi
fi
