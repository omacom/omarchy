if omarchy-hw-aarch64-apple; then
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
