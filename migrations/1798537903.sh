echo "Install the Qualcomm Wi-Fi card package on machines an earlier migration skipped"

# 1794417300 looked for the card with `lspci | grep -q` under pipefail, which can
# fail on a machine with many PCI devices although the card is there. Such a
# machine has no ath12k-board-fallback, and so not the working WCN6855 firmware
# it ships either. The driver loads both when it probes the card, so board data
# takes effect after a reboot. A card that failed to start on the broken firmware
# can stay off through one, so that asks for a shutdown instead, also
# when a new kernel makes the update offer a reboot.
if omarchy-pkg-missing ath12k-board-fallback; then
  bash -euo pipefail -c 'source "$OMARCHY_PATH/install/hardware/fix-ath12k-board-data.sh"'
  installed=/var/lib/ath12k-board-fallback/installed
  if omarchy-pkg-present ath12k-board-fallback && [[ -s $installed ]]; then
    if grep -q '/amss\.bin ' "$installed"; then
      gum style --border rounded --border-foreground 3 --padding "1 2" --margin "1 0" \
        "If Wi-Fi does not work, shut this machine down and start it again." \
        "A reboot may not be enough, so answer No if the update offers one."
    else
      omarchy-state set reboot-required
    fi
  fi
fi
