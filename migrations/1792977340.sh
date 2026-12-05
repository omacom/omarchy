echo "Give the ASUS ProArt P16 (NVIDIA N1x) speakers ASUS's amplifier tuning"

# See install/hardware/asus/fix-asus-proart-p16-speakers.sh. The amplifiers load
# the new tuning at the next boot. A speaker tuning that waits for it, as the
# P14's does, can now be switched on.
if omarchy-hw-aarch64-n1x && omarchy-hw-match "H7607BA"; then
  if ! omarchy-pkg-present asus-proart-p16-audio; then
    if ! pacman -Si asus-proart-p16-audio >/dev/null 2>&1; then
      echo "Waiting for asus-proart-p16-audio to ship before enabling speaker tuning"
      exit 75
    fi
    omarchy-pkg-add asus-proart-p16-audio
    omarchy-state set reboot-required
  fi

  if omarchy-audio-tuning match >/dev/null 2>&1; then
    omarchy-pkg-add lsp-plugins-lv2
    # A tuning that cannot apply yet must not stop the remaining migrations.
    omarchy-audio-tuning on ||
      echo "Speaker tuning not applied yet. After rebooting, run: omarchy audio tuning on"
  fi
fi
