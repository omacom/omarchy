echo "Enable Bluetooth FastConnectable for quicker peripheral reconnection after boot and sleep"

marker="${OMARCHY_BLUETOOTH_FASTCONNECTABLE_MARKER:-/var/lib/omarchy/migrations/1798315907}"
main_conf="${OMARCHY_BLUETOOTH_MAIN_CONF:-/etc/bluetooth/main.conf}"

# Machine-wide work, but migration completion is recorded per user, so a second
# account would run it again and re-touch a file an administrator may have
# edited in between. Written last, so an interrupted run is retried rather than
# skipped.
if [[ -e $marker ]]; then
  exit 0
fi

# Exit before calling sudo whenever there is nothing to change (missing or
# unreadable config, explicit FastConnectable setting, or stock line absent),
# so a user without sudo on an already-configured machine is never blocked
# trying to write the machine marker.
if [[ ! -f $main_conf || ! -r $main_conf ]] ||
  ! grep -q '^#FastConnectable = false$' "$main_conf" ||
  grep -qE '^[[:space:]]*FastConnectable[[:space:]]*=' "$main_conf"; then
  exit 0
fi

# bluetoothd reads main.conf only at start, so the change lands on the next
# start; restarting here would drop live audio for no urgency.
#
# Only the exact stock commented default is flipped so a hand-set value
# survives, and writing beside readlink -f preserves a symlinked main.conf.
# If the resolved target lives on a read-only filesystem or is not writable,
# skip cleanly instead of wedging omarchy-migrate.
sudo true
(
  target=$(readlink -f "$main_conf")
  target_dir=$(dirname -- "$target")
  if mountpoint -q "$target" || ! sudo test -w "$target_dir" || ! sudo test -w "$target" || ! staged=$(sudo mktemp "$target.XXXXXX" 2>/dev/null); then
    echo "Skipping FastConnectable: cannot replace $target" >&2
    exit 0
  fi
  trap 'sudo rm -f -- "$staged"' EXIT
  sed 's/^#FastConnectable = false$/FastConnectable = true/' "$target" | sudo tee "$staged" >/dev/null
  sudo chmod --reference="$target" "$staged"
  sudo chown --reference="$target" "$staged"
  sudo mv -f "$staged" "$target"
  trap - EXIT
)

sudo install -Dm644 /dev/null "$marker"
