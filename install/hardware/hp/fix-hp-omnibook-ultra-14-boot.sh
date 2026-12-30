# Display power management on the HP OmniBook Ultra Laptop 14-kg0xxx
# (Snapdragon X2 Elite, Glymur / Mahua).

limine_config_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_14_LIMINE_CONFIG_DIR:-/etc/limine-entry-tool.d}
cmdline_dir=${OMARCHY_HP_OMNIBOOK_ULTRA_14_CMDLINE_DIR:-/etc/cmdline.d}

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  # Preserve user customizations, masks, and explicit PSR opt-outs on rerun.
  early_install=0
  inspect_failed=0
  if backend_output=$(omarchy-boot-backend --managed 2>/dev/null); then
    mapfile -t backends <<<"$backend_output"
    if ((${#backends[@]} == 0)) || [[ -z ${backends[0]} ]]; then
      backends=()
      inspect_failed=1
    elif [[ ${backends[*]} == "none" ]]; then
      backends=(limine)
      early_install=1
    fi
  else
    backends=()
    inspect_failed=1
  fi

  hp_psr_has_optout() {
    local vals v
    vals=$(awk '{
      out=$0
      while (match(out, /(^|[[:space:]"'\''])msm\.psr[_-]enabled=["'\'']?[^[:space:]"'\'']*/)) {
        tok = substr(out, RSTART, RLENGTH)
        out = substr(out, RSTART + RLENGTH)
        sub(/^.*msm\.psr[_-]enabled=["'\'']?/, "", tok)
        print tok
      }
    }')
    if [[ -n $vals ]]; then
      while IFS= read -r v; do
        if [[ -n $v && $v != "1" ]]; then
          return 0
        fi
      done <<<"$vals"
    fi
    return 1
  }

  customized=0
  optout=0
  managed_enablements=()
  existing=$(OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir OMARCHY_BOOT_CMDLINE_DIR=$cmdline_dir \
    omarchy-boot-cmdline get hp-omnibook-ultra-14-psr 2>/dev/null || true)
  if [[ -n $existing && $existing != "msm.psr_enabled=1" ]]; then
    customized=1
  fi

  for backend in "${backends[@]}"; do
    case $backend in
    limine)
      dropin=$limine_config_dir/hp-omnibook-ultra-14-psr.conf
      if ((!early_install)); then
        if ! command -v limine-entry-tool >/dev/null 2>&1; then
          inspect_failed=1
        else
          fallback=""
          if [[ -r /usr/lib/limine/limine-common-functions ]]; then
            if ! fallback=$(bash -c 'source "$1" && load_config >/dev/null && printf "%s\n" "${MKINITCPIO_FALLBACK:-}"' _ /usr/lib/limine/limine-common-functions 2>/dev/null); then
              inspect_failed=1
            fi
          fi
          entries=()
          shopt -s nullglob
          for pkgbase in /usr/lib/modules/*/pkgbase; do
            [[ -f $pkgbase ]] || continue
            k=$(<"$pkgbase")
            [[ -n $k ]] || continue
            entries+=("$k")
            if [[ $fallback == "yes" || $fallback == "$k" ]]; then
              entries+=("$k-fallback")
            fi
          done
          shopt -u nullglob
          if ((${#entries[@]} == 0)); then
            entries=(default)
          fi
          for entry in "${entries[@]}"; do
            if line=$(limine-entry-tool --get-cmdline "$entry" 2>/dev/null); then
              line=$(printf '%s\n' "$line" | tail -n 1)
              if printf '%s\n' "$line" | hp_psr_has_optout; then
                optout=1
              fi
            else
              inspect_failed=1
            fi
          done
        fi
      fi
      ;;
    systemd-boot)
      dropin=$cmdline_dir/hp-omnibook-ultra-14-psr.conf
      if ! command -v omarchy-boot-sync >/dev/null 2>&1; then
        inspect_failed=1
      elif line=$(omarchy-boot-sync cmdline 2>/dev/null); then
        if printf '%s\n' "$line" | hp_psr_has_optout; then
          optout=1
        fi
      else
        inspect_failed=1
      fi
      ;;
    *)
      continue
      ;;
    esac

    if [[ -L $dropin || -e $dropin ]]; then
      if [[ -f $dropin && ! -L $dropin && -r $dropin ]]; then
        content=$(<"$dropin")
        if [[ $content == 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1"' || $content == "msm.psr_enabled=1" ]]; then
          managed_enablements+=("$dropin")
        else
          customized=1
        fi
      else
        customized=1
      fi
    fi
  done

  if ((optout)); then
    if ((${#managed_enablements[@]} > 0)); then
      for f in "${managed_enablements[@]}"; do
        rm -f "$f"
      done
    elif [[ $existing == "msm.psr_enabled=1" && ! -L $limine_config_dir/hp-omnibook-ultra-14-psr.conf && ! -e $limine_config_dir/hp-omnibook-ultra-14-psr.conf && ! -L $cmdline_dir/hp-omnibook-ultra-14-psr.conf && ! -e $cmdline_dir/hp-omnibook-ultra-14-psr.conf ]]; then
      OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir OMARCHY_BOOT_CMDLINE_DIR=$cmdline_dir \
        omarchy-boot-cmdline unset hp-omnibook-ultra-14-psr
    fi
  elif ((!customized && !inspect_failed)); then
    # Enable Panel Self Refresh (msm.psr_enabled=1) on the Samsung 2880x1800
    # 120 Hz OLED panel (SDC 0x4215, DPCD 0x70 = 0x04, PSR2 + Early Transport)
    # so ae01000.display-controller runtime-suspends on static screens
    # (~1.1-1.7 W idle power savings).
    OMARCHY_BOOT_LIMINE_DROPINS=$limine_config_dir OMARCHY_BOOT_CMDLINE_DIR=$cmdline_dir \
      omarchy-boot-cmdline set hp-omnibook-ultra-14-psr msm.psr_enabled=1
  fi

  unset -f hp_psr_has_optout
fi
