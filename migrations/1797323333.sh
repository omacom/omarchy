echo "Scale zram, swappiness, and kswapd watermarks proportionally to RAM"

# Wait until omarchy-settings and omarchy deliver the updated vendor zram
# drop-in and high-memory helper. Do not gate on 99-omarchy-sysctl.conf because
# pacman tracks it in backup=().
zram_dropin=/usr/lib/systemd/zram-generator.conf.d/90-omarchy.conf
if [[ ! -f $zram_dropin ]] || ! grep -Fqx 'zram-size = min(ram / 2, 16384)' "$zram_dropin"; then
  echo "Waiting for the omarchy-settings package that ships the proportional zram and reclaim tuning" >&2
  exit 75
fi

effective_sysctl() {
  local key=$1
  /usr/lib/systemd/systemd-sysctl --cat-config --no-pager 2>/dev/null |
    awk -v key="$key" '
      /^[[:space:]]*(#|;|$)/ { next }
      {
        pos = index($0, "=")
        if (pos == 0) next
        k = substr($0, 1, pos - 1)
        v = substr($0, pos + 1)
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", k)
        gsub(/^[[:space:]]+|[[:space:]]+$/, "", v)
        sub(/^-/, "", k)
        gsub(/\//, ".", k)
        if (k == key) val = v
      }
      END { print val }
    '
}

# Carry forward the 1795509904.sh vfs_cache_pressure reset across all RAM sizes
# when that migration exited early because the new zram drop-in was installed.
cur_vfs_pressure=$(sysctl -n vm.vfs_cache_pressure 2>/dev/null || true)
eff_vfs_pressure=$(effective_sysctl vm.vfs_cache_pressure)
if [[ $cur_vfs_pressure == "50" && ( -z $eff_vfs_pressure || $eff_vfs_pressure == "100" ) ]]; then
  sudo sysctl -q -w vm.vfs_cache_pressure=100
fi

# <=16 GiB machines already carry full-RAM zstd zram, swappiness=100, and
# watermark_scale_factor=125.
total_kib=$(awk '$1 == "MemTotal:" { print $2; exit }' /proc/meminfo 2>/dev/null)
[[ $total_kib =~ ^[0-9]+$ ]] && (( total_kib > 17825792 )) || exit 0

if (( total_kib >= 58720256 )) &&
  ! grep -Fq 'MemorySwapMax=' /usr/bin/omarchy-apply-high-memory 2>/dev/null; then
  echo "Waiting for the omarchy package that ships the app-graphical.slice swap cap" >&2
  exit 75
fi

if (( total_kib <= 35651584 )); then
  watermark_scale=50
elif (( total_kib <= 71303168 )); then
  watermark_scale=25
else
  watermark_scale=10
fi

watermark_conf=/etc/sysctl.d/99-omarchy-watermark.conf
if ! grep -Fqx "vm.watermark_scale_factor=$watermark_scale" "$watermark_conf" 2>/dev/null ||
  [[ -e /etc/systemd/zram-generator.conf.d/95-omarchy-low-memory.conf ||
    -e /etc/sysctl.d/zz-omarchy-low-memory.conf ||
    -e /etc/systemd/system/user.slice.d/zz-omarchy-low-memory.conf ]]; then
  sudo bash -e "$OMARCHY_PATH/install/hardware/low-memory.sh"
fi

# Compare live values against the effective sysctl.d precedence chain so admin
# overrides in zz-local.conf win and a second user without sudo skips sudo once
# the effective values are already live. Defer raising swappiness live when a
# non-zram swap device (such as a pre-4.6.1 hibernation swapfile) is still on.
disk_swap_active=0
if awk 'NR > 1 && $1 !~ /^\/dev\/zram/ { found = 1; exit } END { exit !found }' /proc/swaps 2>/dev/null; then
  disk_swap_active=1
fi

sysctl_prefixes=()
for key in vm.swappiness vm.watermark_scale_factor; do
  [[ $key == "vm.swappiness" ]] && (( disk_swap_active == 1 )) && continue
  eff_val=$(effective_sysctl "$key")
  cur_val=$(sysctl -n "$key" 2>/dev/null || true)
  if [[ -n $eff_val && $cur_val != "$eff_val" ]]; then
    sysctl_prefixes+=("--prefix=$key")
  fi
done

if (( ${#sysctl_prefixes[@]} > 0 )); then
  sudo /usr/lib/systemd/systemd-sysctl "${sysctl_prefixes[@]}"
fi

if [[ -f /etc/sysctl.d/99-omarchy-sysctl.conf.pacnew ]] &&
  grep -Fqx 'vm.swappiness=1' /etc/sysctl.d/99-omarchy-sysctl.conf 2>/dev/null; then
  echo "Note: /etc/sysctl.d/99-omarchy-sysctl.conf.pacnew raises vm.swappiness to 60; merge it if you did not intentionally pin vm.swappiness=1."
fi

# Refresh the >=56 GiB app-graphical.slice cap to include MemorySwapMax=8192M
# ahead of the next boot's 16 GiB zram resize.
if (( total_kib >= 58720256 )); then
  high_mem_dropin=/run/systemd/user/app-graphical.slice.d/10-omarchy-high-memory.conf
  if ! grep -Fqx 'MemorySwapMax=8192M' "$high_mem_dropin" 2>/dev/null; then
    sudo /usr/bin/omarchy-apply-high-memory
  fi
  if systemctl --user show-environment >/dev/null 2>&1; then
    systemctl --user daemon-reload
  fi
fi

# Resizing or reconfiguring zram on a running machine restarts dev-zram0.swap,
# which can race with udev and leave no swap until reboot; request a reboot
# whenever no drop-in sorting at or after 90-omarchy.conf overrides [zram0]'s
# size, algorithm, or role and the live device differs from min(ram/2, 16 GiB)
# lzo-rle. (A legacy /etc/systemd/zram-generator.conf has lower precedence than
# drop-ins in conf.d/ and cannot override 90-omarchy.conf.)
overrides_vendor_zram() {
  local LC_ALL=C base=$1
  [[ ! $base < "90-omarchy.conf" ]]
}

local_zram_override=0
override_dropins=()
shopt -s nullglob
for dropin in /etc/systemd/zram-generator.conf.d/*.conf; do
  if overrides_vendor_zram "${dropin##*/}"; then
    override_dropins+=("$dropin")
  fi
done
shopt -u nullglob
if (( ${#override_dropins[@]} > 0 )) &&
  awk '
    /^[[:space:]]*\[/ { in_zram0 = ($0 ~ /^[[:space:]]*\[zram0\][[:space:]]*$/) }
    in_zram0 && /^[[:space:]]*(zram-size|compression-algorithm|host-memory-limit|mount-point)[[:space:]]*=/ { found = 1; exit }
    END { exit !found }
  ' "${override_dropins[@]}" 2>/dev/null; then
  local_zram_override=1
fi

if (( local_zram_override == 0 )) && [[ -r /sys/block/zram0/disksize ]]; then
  zram_size=$(< /sys/block/zram0/disksize)
  zram_algo=$(cat /sys/block/zram0/comp_algorithm 2>/dev/null || true)
  half_ram_bytes=$(( total_kib * 512 ))
  target_zram_bytes=$(( half_ram_bytes < 17179869184 ? half_ram_bytes : 17179869184 ))
  if { [[ $zram_size =~ ^[0-9]+$ ]] && (( zram_size + 16777216 < target_zram_bytes || zram_size > target_zram_bytes + 16777216 )); } ||
    [[ -n $zram_algo && $zram_algo != *"[lzo-rle]"* ]]; then
    omarchy-state set reboot-required
  fi
fi
