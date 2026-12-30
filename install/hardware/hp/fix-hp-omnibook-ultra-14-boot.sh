# Display power management on the HP OmniBook Ultra Laptop 14-kg0xxx
# (Snapdragon X2 Elite, Glymur / Mahua).

limine_default=${OMARCHY_HP_OMNIBOOK_ULTRA_14_LIMINE_DEFAULT:-/etc/default/limine}
limine_config_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_14_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}
kernel_cmdline=${OMARCHY_HP_OMNIBOOK_ULTRA_14_KERNEL_CMDLINE:-/etc/kernel/cmdline}
cmdline_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_14_CMDLINE_DIR:-/etc/cmdline.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  # Respect any explicit msm.psr_enabled / msm.psr-enabled opt-out (value != 1)
  # in this group or other boot-loader configs so rerunning
  # omarchy-apply-hardware never re-enables PSR after the user disabled it.
  psr_opted_out=0
  existing=$(OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir OMARCHY_BOOT_CMDLINE_DIR=$cmdline_dir \
    omarchy-boot-cmdline get hp-omnibook-ultra-14-psr 2>/dev/null || true)
  while IFS= read -r v; do
    [[ -n $v && $v != "1" ]] && psr_opted_out=1
  done < <(printf '%s\n' "$existing" | grep -Eo '(^|[[:space:]"'\''])msm\.psr[_-]enabled=["'\'']?[^[:space:]"'\'']*' | sed 's/^.*msm\.psr[_-]enabled=["'\'']\{0,1\}//' || true)

  if ((!psr_opted_out)); then
    shopt -s nullglob
    for f in "$limine_default" "$limine_config_dir"/*.conf "$kernel_cmdline" "$cmdline_dir"/*.conf; do
      [[ -r $f ]] || continue
      while IFS= read -r v; do
        if [[ -n $v && $v != "1" ]]; then
          psr_opted_out=1
          break 2
        fi
      done < <(grep -v '^[[:space:]]*#' "$f" | grep -Eo '(^|[[:space:]"'\''])msm\.psr[_-]enabled=["'\'']?[^[:space:]"'\'']*' | sed 's/^.*msm\.psr[_-]enabled=["'\'']\{0,1\}//' || true)
    done
    shopt -u nullglob
  fi

  if ((!psr_opted_out)); then
    # Enable Panel Self Refresh (msm.psr_enabled=1) on the Samsung 2880x1800
    # 120 Hz OLED panel (SDC 0x4215, DPCD 0x70 = 0x04, PSR2 + Early Transport)
    # so ae01000.display-controller runtime-suspends on static screens
    # (~1.1-1.7 W idle power savings).
    OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir OMARCHY_BOOT_CMDLINE_DIR=$cmdline_dir \
      omarchy-boot-cmdline set hp-omnibook-ultra-14-psr msm.psr_enabled=1
  fi
fi
