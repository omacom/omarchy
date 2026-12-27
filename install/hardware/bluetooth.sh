# FastConnectable keeps the adapter answerable to incoming pages right after
# bluetoothd starts and on resume from sleep, so paired keyboards and mice
# reconnect faster. Only the exact stock commented default is flipped, so a
# hand-set value survives; writing beside readlink -f preserves symlinks.
# Run before starting bluetooth.service so first-boot deferred hardware setup
# picks up the change immediately.
if [[ -f /etc/bluetooth/main.conf ]] &&
  grep -q '^#FastConnectable = false$' /etc/bluetooth/main.conf &&
  ! grep -qE '^[[:space:]]*FastConnectable[[:space:]]*=' /etc/bluetooth/main.conf; then
  (
    target=$(readlink -f /etc/bluetooth/main.conf)
    target_dir=$(dirname -- "$target")
    if mountpoint -q "$target" || [[ ! -w $target_dir || ! -w $target ]] || ! staged=$(mktemp "$target.XXXXXX" 2>/dev/null); then
      echo "Skipping FastConnectable: cannot replace $target" >&2
      exit 0
    fi
    trap 'rm -f -- "$staged"' EXIT
    sed 's/^#FastConnectable = false$/FastConnectable = true/' "$target" >"$staged"
    chmod --reference="$target" "$staged"
    chown --reference="$target" "$staged"
    mv -f "$staged" "$target"
    trap - EXIT
  )
fi

systemctl enable bluetooth.service

# An image's first boot runs this after the adapter has brought up (or queued)
# bluetooth.target, and a target never starts a unit enabled after its start
# job was made, so Bluetooth would stay off until the next boot. Only there
# (omarchy-provision-hardware sets the marker): an install or a rerun of
# hardware setup leaves the service as it finds it. Without Bluetooth support
# the unit's own condition skips it.
if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
  systemctl start --no-block bluetooth.service || true
fi

# AutoEnable stays at its stock default on purpose. It was set to false here to
# persist the power state, which it never did: BlueZ has no such behaviour, so
# all it bought was Bluetooth coming up off on every boot. omarchy-bluetooth-power
# holds the state in the rfkill soft block instead, and leaving AutoEnable alone
# is what lets bluetoothd bring the adapter back up when that block is lifted.
