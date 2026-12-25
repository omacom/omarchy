# Power budget on AC for the Lenovo Yoga Pro 9 15N1X11 (83SR, NVIDIA RTX Spark
# N1X).
#
# Booted with the charger plugged in, the platform firmware keeps the SoC on a
# low power budget: under load the GPU stays at 13-17 W and 1.5-1.7 GHz. Booted
# on battery it gets the full budget, and unplugging and replugging the charger
# lifts the limit until the next boot. The USB-C contract is the same before and
# after (20 V 7 A), and no ACPI notification reaches the GPU or NVPCF: the
# firmware recomputes the budget only when the contract is negotiated again.
#
# omarchy-apply-yoga-pro9-n1x-power renegotiates it with a UCSI
# CONNECTOR_RESET once at boot. On BIOS TUCN28WW with the 140 W charger the GPU
# then reaches 2.5 GHz and 44-47 W under load, and local LLM inference goes from
# 83 to 114 tokens/s. This is a firmware bug, reported to Lenovo; remove this
# fix once a BIOS update applies the budget at boot.

systemd_dir=${OMARCHY_YOGA_PRO9_N1X_SYSTEMD_DIR:-/etc/systemd/system}

if omarchy-hw-aarch64-n1x && omarchy-hw-match "Yoga Pro 9 15N1X11"; then
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-yoga-pro9-n1x-power.service" \
    "$systemd_dir/omarchy-yoga-pro9-n1x-power.service" || return
  systemctl enable omarchy-yoga-pro9-n1x-power.service || return

  # Deferred setup runs after the first boot's start jobs were queued.
  # If starting fails, the enabled unit still runs on the next boot.
  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    systemctl start --no-block omarchy-yoga-pro9-n1x-power.service || true
  fi
fi
