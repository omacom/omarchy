echo "Allow TRIM through dm-crypt on encrypted installs and enable weekly fstrim"

if systemd-detect-virt --chroot -q 2>/dev/null || systemd-detect-virt --container -q 2>/dev/null; then
  exit 0
fi

updated=$(sudo /usr/bin/python3 -B "$OMARCHY_PATH/install/helpers/luks_trim.py")
if [[ -n $updated ]]; then
  printf '%s\n' "$updated"
  omarchy-state set reboot-required
fi

state=$(systemctl is-enabled fstrim.timer 2>/dev/null || true)
case $state in
  masked | masked-runtime) exit 0 ;;
esac

if [[ $state != "enabled" ]]; then
  enable_args=(enable)
  [[ -n $updated ]] || enable_args+=(--now)
  sudo systemctl "${enable_args[@]}" fstrim.timer
elif [[ -z $updated ]] && ! systemctl is-active --quiet fstrim.timer 2>/dev/null; then
  sudo systemctl start fstrim.timer
fi

if [[ -n $updated ]]; then
  sudo install -d -m 755 /var/lib/systemd/timers
  sudo touch -d '@86400' /var/lib/systemd/timers/stamp-fstrim.timer
fi
