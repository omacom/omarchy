echo "Pick up the removal of the desktop TCP send queue limit"

lowat=/proc/sys/net/ipv4/tcp_notsent_lowat
dropin=/etc/sysctl.d/99-omarchy-desktop.conf

[[ -r $lowat && $(<"$lowat") == "131072" ]] || exit 0

if [[ -r $dropin ]] && grep -Fxq 'net.ipv4.tcp_notsent_lowat = 131072' "$dropin"; then
  # NoUpgrade keeps the old file even after omarchy-settings catches up.
  while read -r pattern; do
    [[ ${dropin#/} == $pattern ]] && exit 0
  done < <(pacman-conf NoUpgrade)

  echo "Waiting for omarchy-settings to drop net.ipv4.tcp_notsent_lowat"
  exit 75
fi

# Reloading sysctl.d leaves the old value live. Let boot apply the kernel or administrator default.
omarchy-state set reboot-required
