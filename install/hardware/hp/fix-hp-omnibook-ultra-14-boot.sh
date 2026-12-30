# Display power management on the HP OmniBook Ultra Laptop 14-kg0xxx
# (Snapdragon X2 Elite, Glymur / Mahua).

limine_config_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_14_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}
cmdline_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_14_CMDLINE_DIR:-/etc/cmdline.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  # Preserve user customizations, masks, and explicit PSR opt-outs on rerun.
  mapfile -t backends < <(omarchy-boot-backend --managed 2>/dev/null || true)
  if ((${#backends[@]} == 0)) || [[ ${backends[*]} == "none" ]]; then
    backends=(limine)
  fi

  customized=0
  existing=$(OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir OMARCHY_BOOT_CMDLINE_DIR=$cmdline_dir \
    omarchy-boot-cmdline get hp-omnibook-ultra-14-psr 2>/dev/null || true)
  if [[ -n $existing && $existing != "msm.psr_enabled=1" ]]; then
    customized=1
  fi

  for backend in "${backends[@]}"; do
    case $backend in
    limine) dropin=$limine_config_dir/hp-omnibook-ultra-14-psr.conf ;;
    systemd-boot) dropin=$cmdline_dir/hp-omnibook-ultra-14-psr.conf ;;
    *) continue ;;
    esac

    if [[ -L $dropin || -e $dropin ]]; then
      if [[ -f $dropin && ! -L $dropin && -r $dropin ]]; then
        content=$(<"$dropin")
        if [[ $content != 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1"' && $content != "msm.psr_enabled=1" ]]; then
          customized=1
        fi
      else
        customized=1
      fi
    fi
  done

  if ((!customized)); then
    # Enable Panel Self Refresh (msm.psr_enabled=1) on the Samsung 2880x1800
    # 120 Hz OLED panel (SDC 0x4215, DPCD 0x70 = 0x04, PSR2 + Early Transport)
    # so ae01000.display-controller runtime-suspends on static screens
    # (~1.1-1.7 W idle power savings).
    OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir OMARCHY_BOOT_CMDLINE_DIR=$cmdline_dir \
      omarchy-boot-cmdline set hp-omnibook-ultra-14-psr msm.psr_enabled=1
  fi
fi
