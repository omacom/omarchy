# Size desktop memory floors, zram compression, swappiness, and kswapd
# watermarks proportionally to RAM.
#
# <=8 GiB (<=9 GiB MemTotal): scale session.slice's MemoryMin floors to 12.5%
# of RAM (matching 1G at 8 GiB) so they cannot shield all of RAM on 1-4 GiB
# hosts and trigger session OOM kills.
#
# <=16 GiB (<=17 GiB MemTotal): use zstd (~3:1 on desktop/browser pages) on
# full-RAM zram without a zram-resident-limit (hitting mem_limit returns
# -ENOMEM on an already-assigned zram slot), and raise vm.swappiness to 100 so
# cold app.slice pages compress into RAM-backed zram instead of evicting hot
# executable page cache to disk while session.slice stays pinned in RAM
# (MemorySwapMax=0).
#
# >16 GiB: keep half-RAM lzo-rle zram (capped at 16 GiB in 90-omarchy.conf) and
# vm.swappiness=60, and scale vm.watermark_scale_factor inversely with RAM so
# kswapd holds a steady ~200-400 MiB runway instead of reserving 1.6-3.2 GiB on
# 64-128 GiB hosts (including unified-memory boxes like GB10 and Strix Halo).
meminfo=${OMARCHY_MEMINFO:-/proc/meminfo}
sysctl_dir=${OMARCHY_SYSCTL_DIR:-/etc/sysctl.d}
systemd_dir=${OMARCHY_SYSTEMD_DIR:-/etc/systemd}
# 9 GiB catches 8 GiB machines (whose MemTotal reads ~7.3-7.9 GiB); 17, 34, and
# 68 GiB catch 16, 32, and 64 GiB machines with headroom for firmware rounding.
low_memory_kib=9437184
zram_profile_kib=17825792
watermark_mid_kib=35651584
watermark_high_kib=71303168

write_atomic() {
  local dest=$1 tmp
  tmp=$(mktemp "$(dirname "$dest")/.$(basename "$dest").XXXXXX") || return 1
  if cat >"$tmp" && chmod 0644 "$tmp" && mv -f "$tmp" "$dest"; then
    return 0
  fi
  rm -f "$tmp"
  return 1
}

total_kib=$(awk '$1 == "MemTotal:" { print $2; exit }' "$meminfo" 2>/dev/null)
if [[ ! $total_kib =~ ^[0-9]+$ ]] || (( total_kib == 0 )); then
  return 0 2>/dev/null || exit 0
fi

# An image's first swap starts before provisioning can write /etc.
if [[ ${1:-} == "--early-zram" ]]; then
  zram_dir=${OMARCHY_ZRAM_DIR:-/run/systemd/zram-generator.conf.d}
else
  zram_dir=${OMARCHY_ZRAM_DIR:-/etc/systemd/zram-generator.conf.d}
fi

if (( total_kib <= zram_profile_kib )); then
  mkdir -p "$zram_dir"
  write_atomic "$zram_dir/95-omarchy-low-memory.conf" <<'CONF'
# <=16 GiB machines: full-RAM zstd zram; see install/hardware/low-memory.sh.
[zram0]
zram-size = ram
compression-algorithm = zstd
CONF
fi

if [[ ${1:-} == "--early-zram" ]]; then
  return 0 2>/dev/null || exit 0
fi

if (( total_kib <= low_memory_kib )); then
  # The desktop's MemoryMin=1G floors are sized for 8 GiB. On less, 1G shields most
  # or all of RAM from reclaim and the kernel OOM-kills the session itself, so the
  # floors become an eighth of RAM, which is the same 1G at 8 GiB.
  for unit in user.slice user-.slice user@.service session.slice; do
    case $unit in
      session.slice) dir=$systemd_dir/user/$unit.d section=Slice ;;
      *.service) dir=$systemd_dir/system/$unit.d section=Service ;;
      *) dir=$systemd_dir/system/$unit.d section=Slice ;;
    esac
    mkdir -p "$dir"
    printf '# <=8 GiB machines: see install/hardware/low-memory.sh.\n[%s]\nMemoryMin=12.5%%\n' "$section" |
      write_atomic "$dir/zz-omarchy-low-memory.conf"
  done
else
  rm -f "$systemd_dir"/system/{user.slice,user-.slice,user@.service}.d/zz-omarchy-low-memory.conf \
    "$systemd_dir/user/session.slice.d/zz-omarchy-low-memory.conf"
fi

if (( total_kib <= zram_profile_kib )); then
  mkdir -p "$sysctl_dir"
  write_atomic "$sysctl_dir/zz-omarchy-low-memory.conf" <<'CONF'
# <=16 GiB machines: compress cold app.slice pages to RAM-backed zram instead of
# evicting executable page cache to disk (session.slice has MemorySwapMax=0);
# see install/hardware/low-memory.sh.
vm.swappiness=100
CONF

  rm -f "$sysctl_dir/99-omarchy-watermark.conf"

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    /usr/lib/systemd/systemd-sysctl --prefix=vm.swappiness || true
  fi
else
  mkdir -p "$sysctl_dir"
  rm -f "$zram_dir/95-omarchy-low-memory.conf" "$sysctl_dir/zz-omarchy-low-memory.conf"

  if (( total_kib <= watermark_mid_kib )); then
    watermark_scale=50
  elif (( total_kib <= watermark_high_kib )); then
    watermark_scale=25
  else
    watermark_scale=10
  fi

  # Named to sort after 99-omarchy-sysctl.conf ('w' > 's') and before admin
  # overrides like zz-local.conf ('9' < 'z').
  write_atomic "$sysctl_dir/99-omarchy-watermark.conf" <<CONF
# >16 GiB machines: scale kswapd free-memory watermark inversely with RAM
# (~200-400 MiB runway); see install/hardware/low-memory.sh.
vm.watermark_scale_factor=$watermark_scale
CONF

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    /usr/lib/systemd/systemd-sysctl --prefix=vm.watermark_scale_factor || true
  fi
fi
