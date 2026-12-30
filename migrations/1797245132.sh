echo "Scale the desktop's memory floors to RAM on machines under 9 GiB"

total_kib=$(awk '$1 == "MemTotal:" { print $2; exit }' /proc/meminfo 2>/dev/null)
[[ $total_kib =~ ^[0-9]+$ ]] && (( total_kib > 0 && total_kib <= 9437184 )) || exit 0

if ! grep -Fqx 'MemoryMin=12.5%' /etc/systemd/user/session.slice.d/zz-omarchy-low-memory.conf 2>/dev/null; then
  sudo bash -e "$OMARCHY_PATH/install/hardware/low-memory.sh"
fi

# Only while systemd has not loaded the floors yet, so a second user without sudo
# finds the machine-wide part already done.
uid=$(id -u)
for unit in user.slice "user-$uid.slice" "user@$uid.service"; do
  if ! systemctl show -p DropInPaths --value "$unit" 2>/dev/null | grep -q 'zz-omarchy-low-memory\.conf'; then
    sudo systemctl daemon-reload
    break
  fi
done

if systemctl --user show-environment >/dev/null 2>&1; then
  systemctl --user daemon-reload
fi
