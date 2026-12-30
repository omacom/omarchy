# Display power management on the HP OmniBook Ultra Laptop 14-kg0xxx
# (Snapdragon X2 Elite, Glymur / Mahua).

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  # Enable Panel Self Refresh (msm.psr_enabled=1) on the Samsung 2880x1800
  # 120 Hz OLED panel (SDC 0x4215, DPCD 0x70 = 0x04, PSR2 + Early Transport)
  # so ae01000.display-controller runtime-suspends on static screens
  # (~1.1-1.7 W idle power savings).
  if [[ ${OMARCHY_FIRST_INSTALL:-0} == "1" || ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-0} == "1" ]]; then
    action=$(omarchy-hw-msm-psr-sync --allow-early-install hp-omnibook-ultra-14-psr) && {
      if [[ ($action == "rebuild" || $action == "rebuild-rollback") && -n ${OMARCHY_IMAGE_BOOT_REBUILD:-} ]]; then
        : >"$OMARCHY_IMAGE_BOOT_REBUILD"
      fi
    }
  else
    pending_marker=/var/lib/omarchy/hp-omnibook-ultra-14-psr-pending
    synced_marker=/var/lib/omarchy/hp-omnibook-ultra-14-psr-synced
    if ((EUID != 0)); then
      pending_marker=${OMARCHY_HP_OMNIBOOK_ULTRA_14_PSR_PENDING_MARKER:-$pending_marker}
      synced_marker=${OMARCHY_HP_OMNIBOOK_ULTRA_14_PSR_SYNCED_MARKER:-$synced_marker}
    fi
    action=$(omarchy-hw-msm-psr-sync --pending-marker "$pending_marker" --synced-marker "$synced_marker" hp-omnibook-ultra-14-psr) && {
      if [[ $action == "rebuild" ]]; then
        omarchy-boot-rebuild && rm -f "$pending_marker" && install -Dm644 /dev/null "$synced_marker"
      elif [[ $action == "rebuild-rollback" ]]; then
        omarchy-boot-rebuild && rm -f "$pending_marker"
      fi
    }
  fi
fi
