echo "Bypass dm-crypt workqueues on encrypted NVMe installs"

(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

if [[ $(systemd-detect-virt 2>/dev/null || true) != "none" ]] || systemd-detect-virt --chroot -q 2>/dev/null; then
  exit 0
fi

eligible=$(/usr/bin/python3 -B "$OMARCHY_PATH/install/helpers/luks_workqueue.py" --eligible)
[[ -n $eligible ]] || exit 0

if (( EUID == 0 )); then
  updated=$(/usr/bin/python3 -B "$OMARCHY_PATH/install/helpers/luks_workqueue.py")
else
  updated=$(sudo /usr/bin/python3 -B "$OMARCHY_PATH/install/helpers/luks_workqueue.py")
fi

if [[ -n $updated ]]; then
  printf '%s\n' "$updated"
  omarchy-state set reboot-required
fi
