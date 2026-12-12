echo "Restore full-RAM zram on Apple Silicon"

omarchy-hw-aarch64-apple || exit 0

# The low-memory profile already uses full-RAM zram on hosts up to 9 GiB.
# Keep the 8 GiB zram cap on >=56 GiB hosts (64 GiB+ RAM) so
# omarchy-apply-high-memory's 11 GiB reserve outside app-graphical.slice holds.
low_memory_kib=9437184
high_memory_kib=58720256
total_kib=$(awk '$1 == "MemTotal:" { print $2; exit }' /proc/meminfo 2>/dev/null || true)
if [[ ! $total_kib =~ ^[0-9]+$ ]] || (( total_kib <= low_memory_kib || total_kib >= high_memory_kib )); then
  exit 0
fi

zram_conf=/etc/systemd/zram-generator.conf.d/94-omarchy-aarch64-apple.conf
if [[ -f $zram_conf ]] && grep -Fqx 'zram-size = ram' "$zram_conf"; then
  exit 0
fi

if ! sudo -n bash -e "$OMARCHY_PATH/install/hardware/aarch64-apple-zram.sh"; then
  echo "Could not restore Apple Silicon zram. Run omarchy update to retry with sudo authorization." >&2
  exit 1
fi

omarchy-state set reboot-required
