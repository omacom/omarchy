echo "Disable amdgpu memory stutter and scatter-gather scanout on Minisforum V3"

# See install/hardware/minisforum/fix-minisforum-v3-display.sh.
rebuild_marker="${OMARCHY_LIMINE_REBUILD_MARKER:-/var/lib/omarchy/migrations/1798604534}"

if [[ -e $rebuild_marker ]] || ! omarchy-hw-minisforum-v3; then
  exit 0
fi

mapfile -t backends < <(omarchy-boot-backend --managed 2>/dev/null || true)
if (( ${#backends[@]} == 0 )) || [[ ${backends[*]} == "none" ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/minisforum/fix-minisforum-v3-display.sh"
'

# A marker records the machine-wide rebuild: another user's run must not repeat
# it, while a missing marker still retries a failed or interrupted rebuild.
if [[ ! -e $rebuild_marker ]]; then
  if ! sudo omarchy-boot-rebuild; then
    echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
    exit 1
  fi

  sudo install -Dm644 /dev/null "$rebuild_marker"
  omarchy-state set reboot-required
fi
