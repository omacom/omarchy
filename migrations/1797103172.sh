echo "Hard-protect the desktop session's memory and kill apps on pressure alone"

# These drop-ins are not pacman backup files, so their content only lacks
# MemoryMin until the omarchy-settings package that ships it lands; any value
# counts, so a hand edit never holds the queue.
for req in \
  /etc/systemd/system/user.slice.d/10-omarchy-memory.conf \
  /etc/systemd/system/user-.slice.d/10-omarchy-memory.conf \
  /etc/systemd/system/user@.service.d/20-omarchy-memory.conf; do
  if ! grep -q '^MemoryMin=' "$req" 2>/dev/null; then
    echo "Waiting for the omarchy-settings package that hard-protects session.slice" >&2
    exit 75
  fi
done

uid=$(id -u)
for unit in user.slice "user-$uid.slice" "user@$uid.service"; do
  cur_min=$(systemctl show -p MemoryMin --value "$unit" 2>/dev/null || true)
  if [[ -z $cur_min || $cur_min == "0" || $cur_min == "infinity" ]]; then
    sudo systemctl daemon-reload
    break
  fi
done

if systemctl --user show-environment >/dev/null 2>&1; then
  systemctl --user daemon-reload
fi
