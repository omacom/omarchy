echo "Bypass dm-crypt workqueues on encrypted NVMe installs"

(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

if [[ $(systemd-detect-virt 2>/dev/null || true) != "none" ]] || systemd-detect-virt --chroot -q 2>/dev/null; then
  exit 0
fi

eligible=$(/usr/bin/python3 -B "$OMARCHY_PATH/install/helpers/luks_workqueue.py" --eligible)
[[ -n $eligible ]] || exit 0

if (( EUID == 0 )); then
  updated=$(/usr/bin/python3 -B "$OMARCHY_PATH/install/helpers/luks_workqueue.py")
elif ! sudo -n true 2>/dev/null; then
  if [[ ${OMARCHY_UPDATE_LOGGED:-} == "1" ]]; then
    echo "Skipping dm-crypt workqueue update without reusable sudo authorization."
    exit 0
  fi
  echo "Waiting for sudo authorization to update dm-crypt workqueues. Run omarchy update as a wheel user."
  exit 75
else
  updated=$(sudo -n /usr/bin/python3 -B "$OMARCHY_PATH/install/helpers/luks_workqueue.py")
fi

if [[ -n $updated ]]; then
  printf '%s\n' "$updated"
  omarchy-state set reboot-required
fi
