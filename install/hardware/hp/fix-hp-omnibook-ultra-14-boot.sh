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
  psr_has_optout() {
    local v
    while IFS= read -r v; do
      if [[ -n $v && $v != "1" ]]; then
        return 0
      fi
    done < <(awk '{
      out=""; q=""
      for (i=1; i<=length($0); i++) {
        c=substr($0, i, 1)
        if (q != "") { if (c == q) q=""; out=out c }
        else if (c == "\"" || c == "\047") { q=c; out=out c }
        else if (c == "#") break
        else out=out c
      }
      print out
    }' | grep -Eo '(^|[[:space:]"'\''=])msm\.psr[_-]enabled=["'\'']?[^[:space:]"'\'']*' | sed 's/^.*msm\.psr[_-]enabled=["'\'']\{0,1\}//' || true)
    return 1
  }

  optout=0
  existing=$(OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir OMARCHY_BOOT_CMDLINE_DIR=$cmdline_dir \
    omarchy-boot-cmdline get hp-omnibook-ultra-14-psr 2>/dev/null || true)
  if printf '%s\n' "$existing" | psr_has_optout; then
    optout=1
  fi

  shopt -s nullglob
  for f in "$limine_default" "$limine_config_dir"/*.conf "$kernel_cmdline" "$cmdline_dir"/*.conf; do
    [[ -r $f ]] || continue
    if psr_has_optout <"$f"; then
      optout=1
      break
    fi
  done
  shopt -u nullglob

  if ((optout)); then
    found_file=0
    for f in "$limine_config_dir/hp-omnibook-ultra-14-psr.conf" "$cmdline_dir/hp-omnibook-ultra-14-psr.conf"; do
      if [[ -e $f ]]; then
        found_file=1
        if [[ -r $f ]]; then
          content=$(<"$f")
          if [[ $content == 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1"' || $content == "msm.psr_enabled=1" ]]; then
            rm -f "$f"
          fi
        fi
      fi
    done
    if ((!found_file)) && [[ $existing == "msm.psr_enabled=1" ]]; then
      OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir OMARCHY_BOOT_CMDLINE_DIR=$cmdline_dir \
        omarchy-boot-cmdline unset hp-omnibook-ultra-14-psr
    fi
  else
    customized=0
    if [[ -n $existing && $existing != "msm.psr_enabled=1" ]]; then
      customized=1
    fi
    for f in "$limine_config_dir/hp-omnibook-ultra-14-psr.conf" "$cmdline_dir/hp-omnibook-ultra-14-psr.conf"; do
      if [[ -e $f ]]; then
        if [[ ! -r $f ]]; then
          customized=1
        else
          content=$(<"$f")
          if [[ $content != 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1"' && $content != "msm.psr_enabled=1" ]]; then
            customized=1
          fi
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

  unset -f psr_has_optout
fi
