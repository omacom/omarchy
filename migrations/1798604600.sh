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

# Inspect running cmdline and active managed boot-loader configs as root so 0600
# files do not fail under set -e, and remove conflicting generated enablements
# on opt-out. Any read error exits non-zero so the migration stays pending.
action=$(sudo bash -euo pipefail -s -- "$pending_marker" "${backends[@]}" <<'EOF'
shopt -s nullglob
pending_marker=$1
shift

extract_psr_values() {
  awk -v mode="$1" '{
    out=$0
    if (mode == "dropin") {
      if (out ~ /^[[:space:]]*#/) next
    } else if (mode == "limine") {
      out=""; q=""
      for (i=1; i<=length($0); i++) {
        c=substr($0, i, 1)
        if (q == "\"" && c == "\\" && i < length($0)) { out=out c substr($0, ++i, 1) }
        else if (q != "") { if (c == q) q=""; out=out c }
        else if (c == "\"" || c == "\047") { q=c; out=out c }
        else if (c == "#") break
        else out=out c
      }
    }
    while (match(out, /(^|[[:space:]"'\''=])msm\.psr[_-]enabled=(\\?["'\''])?[^[:space:]"'\''\\]*/)) {
      tok = substr(out, RSTART, RLENGTH)
      out = substr(out, RSTART + RLENGTH)
      sub(/^.*msm\.psr[_-]enabled=(\\?["'\''])?/, "", tok)
      print tok
    }
  }' "$2"
}

missing=0
optout=0
customized=0
running_enabled=0
managed_enablements=()

cmdline_vals=$(extract_psr_values raw /proc/cmdline)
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
  entries=()
  case $backend in
  limine)
    for f in /etc/default/limine /etc/limine-entry-tool.conf; do
      if [[ -f $f ]]; then
        entries+=("limine:$f")
      fi
    done
    for f in /usr/share/limine-entry-tool.d/*.conf /etc/limine-entry-tool.d/*.conf; do
      entries+=("limine:$f")
    done
    ;;
  systemd-boot)
    if [[ -f /etc/kernel/cmdline ]]; then
      entries+=("raw:/etc/kernel/cmdline")
    fi
    for f in /etc/cmdline.d/*.conf; do
      entries+=("dropin:$f")
    done
    ;;
  esac

  enabled=0
  for entry in "${entries[@]}"; do
    mode=${entry%%:*}
    f=${entry#*:}
    [[ -f $f ]] || continue
    vals=$(extract_psr_values "$mode" "$f")
    if [[ -n $vals ]]; then
      while IFS= read -r v; do
        if [[ -n $v && $v != "1" ]]; then
          optout=1
        elif [[ $v == "1" ]]; then
          enabled=1
        fi
      done <<<"$vals"
    fi

    if [[ $f == "/etc/limine-entry-tool.d/hp-omnibook-ultra-14-psr.conf" || $f == "/etc/cmdline.d/hp-omnibook-ultra-14-psr.conf" ]]; then
      content=$(<"$f")
      if [[ $content == 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1"' || $content == "msm.psr_enabled=1" ]]; then
        managed_enablements+=("$f")
      else
        customized=1
      fi
    fi
  done

  if ((!enabled)); then
    missing=1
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
