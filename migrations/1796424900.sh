echo "Allow TRIM through dm-crypt on encrypted installs and enable weekly fstrim"

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo "$@"
  fi
}

can_root() {
  (( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]]
}

# Unprivileged so an unencrypted root stays untouched and a second user on an
# already repaired machine needs no sudo.
probe=$(/usr/bin/python3 -B "$OMARCHY_PATH/install/helpers/luks_trim.py" --probe 2>/dev/null) || probe=unknown
if [[ $probe == none ]]; then
  exit 0
fi

updated=""
if [[ $probe == pending || $probe == unknown ]]; then
  if ! can_root; then
    echo "Skipping TRIM setup: an administrator update will apply it." >&2
    exit 0
  fi
  updated=$(as_root /usr/bin/python3 -B "$OMARCHY_PATH/install/helpers/luks_trim.py")
  if [[ -z $updated && $probe == unknown ]]; then
    exit 0
  fi
fi

if [[ -n $updated ]]; then
  printf '%s\n' "$updated"
  omarchy-state set reboot-required
fi

timer_state=$(systemctl is-enabled fstrim.timer 2>/dev/null || true)
service_state=$(systemctl is-enabled fstrim.service 2>/dev/null || true)
case $timer_state in
  masked | masked-runtime) exit 0 ;;
esac
# A timer whose trigger service is masked cannot start; leave both alone
# rather than failing the migration and holding back later ones.
case $service_state in
  masked | masked-runtime) exit 0 ;;
esac

# In a chroot or a container without a live manager, enabling the timer still
# works offline; starting or stopping units does not.
systemd_live=0
if ! systemd-detect-virt -q --chroot 2>/dev/null && [[ -S /run/systemd/private ]]; then
  systemd_live=1
fi

if [[ -n $updated ]]; then
  if [[ $timer_state != "enabled" ]]; then
    as_root systemctl enable fstrim.timer
  fi
  if (( systemd_live )); then
    # An active timer firing before the reboot would update the stamp while the
    # live root still rejects discards; keep it stopped until the next boot.
    as_root systemctl stop fstrim.timer
  fi
  as_root install -d -m 755 /var/lib/systemd/timers
  as_root touch -d '@86400' /var/lib/systemd/timers/stamp-fstrim.timer
  exit 0
fi

if [[ $timer_state != "enabled" ]]; then
  if ! can_root; then
    echo "Skipping fstrim.timer enable: an administrator update will apply it." >&2
    exit 0
  fi
  if (( systemd_live )); then
    as_root systemctl enable --now fstrim.timer
  else
    as_root systemctl enable fstrim.timer
  fi
elif (( systemd_live )) && ! systemctl is-active --quiet fstrim.timer 2>/dev/null; then
  if ! can_root; then
    exit 0
  fi
  as_root systemctl start fstrim.timer
fi
