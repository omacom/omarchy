echo "Enable Panel Self Refresh on the HP OmniBook Ultra 14 (X2 Elite)"

# Machine-wide markers so a second user does not re-prompt sudo or rebuild, and
# any failed omarchy-boot-rebuild (enable or rollback) stays retryable.
done_marker=/var/lib/omarchy/migrations/1798604600-done
pending_marker=/var/lib/omarchy/migrations/1798604600-pending

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  exit 0
fi

# Only managed boot loaders can pick up the drop-in and rebuild.
backend_output=$(omarchy-boot-backend --managed)
mapfile -t backends <<<"$backend_output"
if ((${#backends[@]} == 0)) || [[ -z ${backends[0]} ]]; then
  exit 1
fi
if [[ ${backends[*]} == "none" ]]; then
  exit 0
fi

# Inspect the running kernel and each managed boot loader's effective command
# line, and remove conflicting generated enablements on opt-out. Any inspection
# failure exits non-zero so the migration stays pending.
action=$(sudo bash -euo pipefail -s -- "$pending_marker" "${backends[@]}" <<'EOF'
shopt -s nullglob
pending_marker=$1
shift

extract_psr_values() {
  awk '{
    out=$0
    while (match(out, /(^|[[:space:]"'\''])msm\.psr[_-]enabled=["'\'']?[^[:space:]"'\'']*/)) {
      tok = substr(out, RSTART, RLENGTH)
      out = substr(out, RSTART + RLENGTH)
      sub(/^.*msm\.psr[_-]enabled=["'\'']?/, "", tok)
      print tok
    }
  }'
}

limine_entries() {
  local fallback="" kernel_dir k entries=()
  if [[ -r /usr/lib/limine/limine-common-functions ]]; then
    fallback=$(bash -c 'source "$1" && load_config >/dev/null && printf "%s\n" "${MKINITCPIO_FALLBACK:-}"' _ /usr/lib/limine/limine-common-functions) || return 1
  fi
  for kernel_dir in /usr/lib/modules/*/; do
    [[ -f ${kernel_dir}modules.builtin ]] || continue
    k=$(pacman -Qqo "${kernel_dir}modules.builtin" 2>/dev/null) || continue
    entries+=("$k")
    if [[ $fallback == "yes" || $fallback == "$k" ]]; then
      entries+=("$k-fallback")
    fi
  done
  if ((${#entries[@]} == 0)); then
    entries=(default)
  fi
  printf '%s\n' "${entries[@]}"
}

missing=0
optout=0
customized=0
running_enabled=0
managed_enablements=()

cmdline_vals=$(extract_psr_values </proc/cmdline)
if [[ -n $cmdline_vals ]]; then
  while IFS= read -r v; do
    if [[ -n $v && $v != "1" ]]; then
      optout=1
    elif [[ $v == "1" ]]; then
      running_enabled=1
    fi
  done <<<"$cmdline_vals"
fi

for backend in "$@"; do
  case $backend in
  limine)
    dropin=/etc/limine-entry-tool.d/hp-omnibook-ultra-14-psr.conf
    limine_entry_list=$(limine_entries)
    cmdlines=()
    while IFS= read -r entry; do
      [[ -n $entry ]] || continue
      line=$(limine-entry-tool --get-cmdline "$entry" | tail -n 1)
      cmdlines+=("$line")
    done <<<"$limine_entry_list"
    ;;
  systemd-boot)
    dropin=/etc/cmdline.d/hp-omnibook-ultra-14-psr.conf
    cmdlines=("$(omarchy-boot-sync cmdline)")
    ;;
  *)
    continue
    ;;
  esac

  for effective in "${cmdlines[@]}"; do
    entry_enabled=0
    vals=$(printf '%s\n' "$effective" | extract_psr_values)
    if [[ -n $vals ]]; then
      while IFS= read -r v; do
        if [[ -n $v && $v != "1" ]]; then
          optout=1
        elif [[ $v == "1" ]]; then
          entry_enabled=1
        fi
      done <<<"$vals"
    fi
    if ((!entry_enabled)); then
      missing=1
    fi
  done

  if [[ -L $dropin || -e $dropin ]]; then
    if [[ -f $dropin && ! -L $dropin ]]; then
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
  if ((${#managed_enablements[@]} > 0)) || [[ -e $pending_marker ]]; then
    install -Dm644 /dev/null "$pending_marker"
    for f in "${managed_enablements[@]}"; do
      rm -f "$f"
    done
    echo rebuild
    exit 0
  fi
  echo done
  exit 0
fi

if ((!missing)); then
  if [[ -e $pending_marker ]] || ((!running_enabled)); then
    install -Dm644 /dev/null "$pending_marker"
    echo rebuild
    exit 0
  fi
  echo done
  exit 0
fi

if ((customized)); then
  if [[ -e $pending_marker ]]; then
    echo rebuild
    exit 0
  fi
  echo done
  exit 0
fi

echo enable
EOF
)

case $action in
done)
  sudo install -Dm644 /dev/null "$done_marker"
  exit 0
  ;;
enable)
  sudo install -Dm644 /dev/null "$pending_marker"
  sudo omarchy-boot-cmdline set hp-omnibook-ultra-14-psr msm.psr_enabled=1
  ;;
rebuild)
  ;;
*)
  exit 1
  ;;
esac

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo rm -f "$pending_marker"
sudo install -Dm644 /dev/null "$done_marker"
