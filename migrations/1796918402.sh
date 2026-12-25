echo "Enable event-driven NVIDIA N1x IRQ affinity and AC LPI tuning"

# See install/hardware/n1x.sh and bin/omarchy-n1x-hw-tune.
omarchy-hw-aarch64-n1x || exit 0

done_marker=/var/lib/omarchy/migrations/1796918402-done
unit=/etc/systemd/system/omarchy-n1x-hw-tune.service

# Respect an already-completed migration, a pre-enabled install, or an
# administrator masking the unit to /dev/null.
if [[ -e $done_marker ]] ||
  [[ -L $unit && $(readlink -f "$unit" 2>/dev/null || true) == "/dev/null" ]] ||
  ([[ -f $unit ]] && systemctl is-enabled --quiet omarchy-n1x-hw-tune.service 2>/dev/null); then
  exit 0
fi

# Wait for the packaged command if a dev checkout runs ahead of the package.
if [[ ! -x /usr/bin/omarchy-n1x-hw-tune ]]; then
  echo "Waiting for /usr/bin/omarchy-n1x-hw-tune to be installed before enabling omarchy-n1x-hw-tune.service"
  exit 75
fi

sudo install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-n1x-hw-tune.service" "$unit"
sudo systemctl daemon-reload
sudo systemctl enable --now omarchy-n1x-hw-tune.service
sudo install -Dm644 /dev/null "$done_marker"
