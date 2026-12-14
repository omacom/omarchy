echo "Scale the desktop's memory floors to RAM on machines under 9 GiB"

total_kib=$(awk '$1 == "MemTotal:" { print $2; exit }' /proc/meminfo 2>/dev/null)
[[ $total_kib =~ ^[0-9]+$ ]] && (( total_kib > 0 && total_kib <= 9437184 )) || exit 0

if ! grep -Fqx 'MemoryMin=12.5%' /etc/systemd/user/session.slice.d/zz-omarchy-low-memory.conf 2>/dev/null; then
  sudo bash -e "$OMARCHY_PATH/install/hardware/low-memory.sh"
fi

sudo systemctl daemon-reload
if systemctl --user show-environment >/dev/null 2>&1; then
  systemctl --user daemon-reload
fi
