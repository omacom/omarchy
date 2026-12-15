# The 2017 15-inch MacBook Pro (MacBookPro14,3) has an AMD Polaris dGPU that
# stays powered even when Intel drives the built-in panel, draining the
# battery. Apple's firmware GPU preference (gpu-power-prefs) decides which GPU
# the panel starts on, and omarchy-dgpu-off switches the AMD GPU off via
# vga_switcheroo before the display manager starts when Intel drives it.
# Only this model is verified.

if omarchy-hw-match "MacBookPro14,3"; then
  echo "Detected MacBookPro14,3; configuring the dGPU power-off fix"

  gpuprefs="${OMARCHY_EFIVARS:-/sys/firmware/efi/efivars}/gpu-power-prefs-fa4ce28d-b62f-4c99-9cc3-6815686e30f9"

  if [[ ! -f $gpuprefs ]]; then
    echo "MacBookPro14,3: no gpu-power-prefs EFI variable; leaving the firmware GPU preference alone"
  elif [[ $(od -An -tx1 -j4 -N1 "$gpuprefs" 2>/dev/null | tr -d ' \n') == "01" ]]; then
    echo "MacBookPro14,3: firmware GPU preference is already integrated"
  else
    # efivarfs holds the variable's 4 attribute bytes followed by its 4-byte
    # value; 0x07 is non-volatile + boot + runtime, 1 selects the integrated GPU.
    chattr -i "$gpuprefs" 2>/dev/null || true
    if printf '\x07\x00\x00\x00\x01\x00\x00\x00' | dd of="$gpuprefs" bs=8 count=1 status=none; then
      echo "MacBookPro14,3: firmware GPU preference set to integrated"
      echo "  Reboot for it to take effect. External monitors need the AMD GPU; set"
      echo "  'discrete' to get it back. If the screen stays black after boot, hold"
      echo "  Cmd+Option+P+R at power-on (NVRAM reset) to restore the stock setting."
    else
      echo "MacBookPro14,3: could not set the firmware GPU preference to integrated" >&2
    fi
    chattr +i "$gpuprefs" 2>/dev/null || true
  fi

  systemd_dir=${OMARCHY_MBP14_3_DGPU_SYSTEMD_DIR:-/etc/systemd/system}
  install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-dgpu-off.service" \
    "$systemd_dir/omarchy-dgpu-off.service"
  systemctl enable omarchy-dgpu-off.service
fi
