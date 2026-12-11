echo "Derive swap, reclaim and OOM tuning from the machine's RAM at every boot"

# Replaces the fixed <=8 GiB overrides and the >=56 GiB app-graphical.slice cap.
command -v omarchy-apply-memory-profile >/dev/null 2>&1 || exit 75

sudo rm -f /etc/systemd/zram-generator.conf.d/95-omarchy-low-memory.conf \
  /etc/sysctl.d/zz-omarchy-low-memory.conf

# The unit ships in omarchy-settings; enable it once the package provides it.
if systemctl cat omarchy-memory-profile.service >/dev/null 2>&1; then
  sudo systemctl enable omarchy-memory-profile.service || true
fi

# Apply now what can be applied live: sysctl (in full boot precedence order),
# MGLRU/THP tmpfiles, user.slice MemoryLow, and oomd's swap limit.
sudo omarchy-apply-memory-profile
sudo sysctl --system >/dev/null ||
  echo "Warning: could not apply the memory sysctl profile" >&2
if [[ -f /etc/tmpfiles.d/omarchy-thp.conf ]]; then
  sudo systemd-tmpfiles --create --boot /etc/tmpfiles.d/omarchy-thp.conf || true
fi
sudo systemctl daemon-reload || true

# The user manager read its slice drop-ins at login: reload it, then compare each
# running slice against systemd's own merged unit config (which respects /etc and
# ~/.config overrides and /dev/null masks) so custom overrides never cause a reboot.
live_limit() { systemctl --user show -p "$2" --value "$1" 2>/dev/null; }
effective_limit() {
  local val num
  val=$(systemctl --user cat "$1" 2>/dev/null | sed -n "s/^$2=//p" | tail -n1)
  case $val in
    ""|infinity)
      if [[ $2 == MemoryMax ]]; then
        echo infinity
      fi
      ;;
    *[KkMmGgTt])
      num=${val%[KkMmGgTt]}
      if [[ $num =~ ^[0-9]+$ ]]; then
        case ${val#"$num"} in
          [Kk]) echo $(( num * 1024 )) ;;
          [Mm]) echo $(( num * 1048576 )) ;;
          [Gg]) echo $(( num * 1073741824 )) ;;
          [Tt]) echo $(( num * 1099511627776 )) ;;
        esac
      fi
      ;;
    *)
      if [[ $val =~ ^[0-9]+$ ]]; then
        echo "$val"
      fi
      ;;
  esac
  return 0
}
if systemctl --user daemon-reload 2>/dev/null; then
  for limit in session.slice:MemoryLow app-graphical.slice:MemoryMax; do
    IFS=: read -r slice property <<<"$limit"
    wanted=$(effective_limit "$slice" "$property")
    if [[ -n $wanted && $(live_limit "$slice" "$property") != "$wanted" ]]; then
      omarchy-state set reboot-required
    fi
  done
fi

if systemctl is-active --quiet systemd-oomd.service; then
  sudo systemctl restart systemd-oomd.service || true
fi

# zram is sized by zram-generator at boot: ask for a reboot only if zram0 is off the curve.
total_kib=$(awk '$1 == "MemTotal:" { print $2; exit }' /proc/meminfo 2>/dev/null || true)
if [[ $total_kib =~ ^[0-9]+$ ]] && (( total_kib > 0 )) && [[ -r /sys/block/zram0/disksize ]]; then
  ram_mib=$(( total_kib / 1024 ))
  target_mib=$(( ram_mib * 2 ))
  (( target_mib > 8192 )) && target_mib=8192
  diff=$(( $(< /sys/block/zram0/disksize) - target_mib * 1048576 ))
  (( diff < 0 )) && diff=$(( -diff ))
  if (( diff > 67108864 )); then
    omarchy-state set reboot-required
  fi
fi
