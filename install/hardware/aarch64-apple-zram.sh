if omarchy-hw-aarch64-apple; then
  # The low-memory profile already uses full-RAM zram on hosts up to 9 GiB.
  # Keep the 8 GiB zram cap on >=56 GiB hosts (64 GiB+ RAM) so
  # omarchy-apply-high-memory's 11 GiB reserve outside app-graphical.slice holds.
  meminfo=${OMARCHY_MEMINFO:-/proc/meminfo}
  low_memory_kib=9437184
  high_memory_kib=58720256
  total_kib=$(awk '$1 == "MemTotal:" { print $2; exit }' "$meminfo" 2>/dev/null || true)
  if [[ ! $total_kib =~ ^[0-9]+$ ]] || (( total_kib <= low_memory_kib || total_kib >= high_memory_kib )); then
    return 0 2>/dev/null || exit 0
  fi

  zram_dir=${OMARCHY_ZRAM_DIR:-/etc/systemd/zram-generator.conf.d}
  mkdir -p "$zram_dir"
  zram_tmp=$(mktemp "$zram_dir/.omarchy-aarch64-apple.XXXXXX")
  if ! printf '%s\n' '# Apple Silicon does not get a hibernation swapfile.' '[zram0]' 'zram-size = ram' >"$zram_tmp" ||
    ! chmod 0644 "$zram_tmp" ||
    ! mv -fT "$zram_tmp" "$zram_dir/94-omarchy-aarch64-apple.conf"; then
    rm -f "$zram_tmp"
    return 1 2>/dev/null || exit 1
  fi

  if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
    zram_used=$(awk '$1 == "/dev/zram0" { print $4; exit }' /proc/swaps)
    if [[ ${zram_used:-0} != "0" ]] || ! systemctl daemon-reload ||
      ! systemctl restart systemd-zram-setup@zram0.service dev-zram0.swap; then
      echo "Warning: full-RAM zram sizing will apply on next boot" >&2
    fi
  fi
fi
