echo "Tune zram and reclaim for 12 and 16 GiB machines"

# 8 GiB machines got this profile in 1795788500; 17 GiB catches 16 GiB machines and leaves 32 GiB and up alone.
total_kib=$(awk '$1 == "MemTotal:" { print $2; exit }' /proc/meminfo)
(( total_kib > 9437184 && total_kib <= 17825792 )) || exit 0

# The profile takes effect at the next boot. Every account runs this, and one without sudo is not asked once it is written.
[[ -f /etc/systemd/zram-generator.conf.d/95-omarchy-low-memory.conf &&
  ! -e /etc/systemd/system/user.slice.d/zz-omarchy-low-memory.conf ]] ||
  sudo bash -e "$OMARCHY_PATH/install/hardware/low-memory.sh"
