echo "Enable eDP Panel Self Refresh (PSR2) on Samsung Galaxy Book4 Edge 14"

# Machine-wide marker so a second user does not re-prompt sudo or rebuild.
done_marker=/var/lib/omarchy/migrations/1798515280-done

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree samsung,galaxy-book4-edge-14; then
  exit 0
fi

current=" $(omarchy-boot-cmdline get samsung-galaxy-book4-edge-14) "
cmdline=" $(</proc/cmdline) "
if [[ $current == *" msm.psr_enabled=1 "* && $cmdline == *" msm.psr_enabled=1 "* ]]; then
  exit 0
fi

sudo omarchy-boot-cmdline set samsung-galaxy-book4-edge-14   qcom_aoss.prevent_aoss_sleep=1 usbcore.autosuspend=-1 msm.psr_enabled=1

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
