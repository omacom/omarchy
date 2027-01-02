echo "Prevent deep-sleep resets on the ASUS Zenbook A14 UX3407QA OLED"

done_marker=/var/lib/omarchy/migrations/1798015307-done

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree "asus,zenbook-a14-ux3407qa-oled"; then
  exit 0
fi

sudo omarchy-boot-cmdline set zenbook-a14-ux3407qa-cx qcom_aoss.prevent_cx_collapse=1

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
