echo "Enable eDP Panel Self Refresh (PSR2) on HP OmniBook Ultra 14"

# Machine-wide markers so a second user does not re-prompt sudo or rebuild, and
# any failed omarchy-boot-rebuild (enable or rollback) stays retryable.
done_marker=/var/lib/omarchy/migrations/1798604600-done
pending_marker=/var/lib/omarchy/migrations/1798604600-pending

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  exit 0
fi

# Only managed boot loaders can pick up the drop-in and rebuild.
mapfile -t backends < <(omarchy-boot-backend --managed 2>/dev/null || true)
((${#backends[@]} > 0)) && [[ ${backends[*]} != "none" ]] || exit 0

# Inspect active managed boot-loader configs as root so 0600 files do not fail
# under set -e.
# Return codes:
#   0  - already enabled outside our drop-in on every managed loader
#   10 - enable hp-omnibook-ultra-14-psr and rebuild
#   20 - explicit opt-out (msm.psr_enabled / msm.psr-enabled != 1) found;
#        if our own drop-in still enables PSR it must be removed on pending recovery
#   21 - explicit opt-out found in hp-omnibook-ultra-14-psr.conf itself
status=0
sudo bash -euo pipefail -s -- "${backends[@]}" <<'EOF' || status=$?
shopt -s nullglob
missing=0
external_optout=0
for backend in "$@"; do
  files=()
  case $backend in
  limine)
    if [[ -f /etc/default/limine ]]; then
      files+=(/etc/default/limine)
    fi
    files+=(/etc/limine-entry-tool.d/*.conf)
    ;;
  systemd-boot)
    if [[ -f /etc/kernel/cmdline ]]; then
      files+=(/etc/kernel/cmdline)
    fi
    files+=(/etc/cmdline.d/*.conf)
    ;;
  esac

  other_enabled=0
  for f in "${files[@]}"; do
    [[ -f $f ]] || continue
    while IFS= read -r v; do
      if [[ -n $v && $v != "1" ]]; then
        if [[ ${f##*/} == "hp-omnibook-ultra-14-psr.conf" ]]; then
          exit 21
        fi
        external_optout=1
      elif [[ $v == "1" && ${f##*/} != "hp-omnibook-ultra-14-psr.conf" ]]; then
        other_enabled=1
      fi
    done < <(grep -v '^[[:space:]]*#' "$f" | grep -Eo '(^|[[:space:]"'\''])msm\.psr[_-]enabled=["'\'']?[^[:space:]"'\'']*' | sed 's/^.*msm\.psr[_-]enabled=["'\'']\{0,1\}//' || true)
  done

  if ((!other_enabled)); then
    missing=1
  fi
done

if ((external_optout)); then
  exit 20
fi
if ((!missing)); then
  exit 0
fi
exit 10
EOF

if ((status == 20 || status == 21)); then
  if [[ -e $pending_marker ]]; then
    if ((status == 20)); then
      sudo omarchy-boot-cmdline unset hp-omnibook-ultra-14-psr
    fi
    if ! sudo omarchy-boot-rebuild; then
      echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
      exit 1
    fi
    omarchy-state set reboot-required
    sudo rm -f "$pending_marker"
  fi
  sudo install -Dm644 /dev/null "$done_marker"
  exit 0
elif ((status == 0)); then
  if [[ -e $pending_marker ]]; then
    if ! sudo omarchy-boot-rebuild; then
      echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
      exit 1
    fi
    omarchy-state set reboot-required
    sudo rm -f "$pending_marker"
  fi
  sudo install -Dm644 /dev/null "$done_marker"
  exit 0
elif ((status != 10)); then
  exit "$status"
fi

sudo install -Dm644 /dev/null "$pending_marker"
sudo omarchy-boot-cmdline set hp-omnibook-ultra-14-psr msm.psr_enabled=1

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo rm -f "$pending_marker"
sudo install -Dm644 /dev/null "$done_marker"
