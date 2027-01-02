echo "Enable Bluetooth FastConnectable for quicker peripheral reconnection after boot and sleep"

(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0

marker="${OMARCHY_BLUETOOTH_FASTCONNECTABLE_MARKER:-/var/lib/omarchy/migrations/1798315907}"
main_conf="${OMARCHY_BLUETOOTH_MAIN_CONF:-/etc/bluetooth/main.conf}"

# Machine-wide work, but migration completion is recorded per user, so a second
# account would run it again and re-touch a file an administrator may have
# edited in between. Written last, so an interrupted run is retried rather than
# skipped.
if [[ -e $marker ]]; then
  exit 0
fi

# Exit before checking sudo whenever there is nothing to change (missing or
# unreadable config, explicit FastConnectable setting, or stock line absent).
if [[ ! -f $main_conf || ! -r $main_conf ]] ||
  ! grep -q '^#FastConnectable = false$' "$main_conf" ||
  grep -qE '^[[:space:]]*FastConnectable[[:space:]]*=' "$main_conf"; then
  exit 0
fi

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo -n "$@"
  fi
}

# Never prompt interactively from a migration (omarchy update caches sudo
# before running omarchy-migrate). During a root-run Quattro upgrade
# (OMARCHY_UPGRADE_TO_QUATTRO_LIVE=1), migrations run as the target user who
# may lack cached sudo credentials — skip cleanly rather than deferring with 75
# and failing run_post_upgrade_migrations(); otherwise defer with 75 until the
# next omarchy update.
if (( EUID != 0 )) && ! sudo -n true 2>/dev/null; then
  if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-0} == "1" ]]; then
    echo "Skipping Bluetooth FastConnectable during Quattro upgrade without cached sudo authorization."
    exit 0
  else
    echo "Waiting for sudo authorization to enable Bluetooth FastConnectable. Run omarchy update to apply."
    exit 75
  fi
fi

# bluetoothd reads main.conf only at start, so the change lands on the next
# start; restarting here would drop live audio for no urgency.
#
# Only the exact stock commented default is flipped so a hand-set value
# survives, and writing beside readlink -f preserves a symlinked main.conf.
# If the resolved target is bind-mounted, on a read-only filesystem, or not
# writable, skip cleanly instead of wedging omarchy-migrate.
(
  target=$(readlink -f "$main_conf")
  target_dir=$(dirname -- "$target")
  if mountpoint -q "$target" || ! as_root test -w "$target_dir" || ! as_root test -w "$target" || ! staged=$(as_root mktemp "$target.XXXXXX" 2>/dev/null); then
    echo "Skipping FastConnectable: cannot replace $target" >&2
    exit 0
  fi
  trap 'as_root rm -f -- "$staged"' EXIT
  sed 's/^#FastConnectable = false$/FastConnectable = true/' "$target" | as_root tee "$staged" >/dev/null
  as_root chmod --reference="$target" "$staged"
  as_root chown --reference="$target" "$staged"
  as_root mv -f "$staged" "$target"
  trap - EXIT
)

as_root install -Dm644 /dev/null "$marker"
