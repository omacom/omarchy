echo "Enable the headphone jack on the ASUS Zenbook A14 (UX3407NA)"

# See install/hardware/asus/fix-asus-zenbook-a14-ux3407na-audio.sh. The sound
# card reads the package's topology at boot.
if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  exit 0
fi

if omarchy-pkg-missing asus-zenbook-a14-ux3407na-audio; then
  if ! pacman -Si asus-zenbook-a14-ux3407na-audio >/dev/null 2>&1; then
    echo "Waiting for asus-zenbook-a14-ux3407na-audio to land in the repository"
    exit 75
  fi

  omarchy-pkg-add asus-zenbook-a14-ux3407na-audio
  omarchy-state set reboot-required
fi
