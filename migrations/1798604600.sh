echo "Enable eDP Panel Self Refresh (PSR2) on HP OmniBook Ultra 14"

# Machine-wide markers so a second user does not re-prompt sudo or rebuild, and
# a partially failed omarchy-boot-rebuild remains retryable even after booting a
# rebuilt image.
done_marker=/var/lib/omarchy/migrations/1798604600-done
pending_marker=/var/lib/omarchy/migrations/1798604600-pending

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  exit 0
fi

# Only managed boot loaders can pick up the drop-in and rebuild.
mapfile -t backends < <(omarchy-boot-backend --managed 2>/dev/null || true)
((${#backends[@]} > 0)) && [[ ${backends[*]} != "none" ]] || exit 0

# Already active on the running kernel (fresh install or explicit user setting),
# unless a previous rebuild attempt failed partway through.
cmdline=" $(</proc/cmdline) "
if [[ ! -e $pending_marker && ($cmdline == *" msm.psr_enabled="* || $cmdline == *" msm.psr-enabled="*) ]]; then
  exit 0
fi

# Inspect active managed boot-loader drop-ins as root so 0600 files do not fail
# under set -e. Respect any explicit opt-out (msm.psr_enabled / msm.psr-enabled
# != 1) anywhere in a managed loader, or an existing value of 1 outside our own
# drop-in on every managed loader. Ignoring our own drop-in when set to 1
# ensures a retry after a failed omarchy-boot-rebuild still rebuilds images.
status=0
sudo bash -euo pipefail -s -- "${backends[@]}" <<'EOF' || status=$?
shopt -s nullglob
missing=0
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
        exit 0
      fi
      if [[ ${f##*/} != "hp-omnibook-ultra-14-psr.conf" && $v == "1" ]]; then
        other_enabled=1
      fi
    done < <(grep -v '^[[:space:]]*#' "$f" | grep -Eo '(^|[[:space:]"'\''])msm\.psr[_-]enabled=["'\'']?[^[:space:]"'\'']*' | sed 's/^.*msm\.psr[_-]enabled=["'\'']\{0,1\}//' || true)
  done

  if ((!other_enabled)); then
    missing=1
  fi
done

if ((!missing)); then
  exit 0
fi
exit 10
EOF

if ((status == 0)); then
  sudo rm -f "$pending_marker"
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
