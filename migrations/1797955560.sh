echo "Hold CX at minimum operating level during sleep on the ASUS Vivobook 14 (X1407QA)"

# See install/hardware/asus/fix-asus-vivobook-14-x1407qa-boot.sh. The done marker
# goes down after the rebuild: a failed rebuild leaves this pending and the next
# run retries both. The marker is machine-wide, so a second user's run does
# nothing.
done_marker=/var/lib/omarchy/migrations/1797955560-done

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match "X1407QA"; then
  exit 0
fi

sudo omarchy-boot-cmdline set vivobook-14-x1407qa qcom_aoss.prevent_cx_collapse=1

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
