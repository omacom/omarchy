echo "Keep AOSS out of sleep instead of holding CX during sleep on the ASUS Zenbook 14 (UX3480QA)"

# See install/hardware/asus/fix-asus-zenbook-14-ux3480qa-boot.sh. Stage only
# the kernel command line drop-in and rebuild the boot image without rewriting
# /etc/systemd/sleep.conf.d/zenbook-14-ux3480qa.conf, so any owner who switched
# to s2idle keeps their setting untouched. The done marker goes down after the
# rebuild: a failed rebuild leaves this pending and the next run retries both.
# The marker is machine-wide, so a second user's run does nothing.
done_marker=/var/lib/omarchy/migrations/1797664347-done

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match "UX3480QA"; then
  exit 0
fi

cmdline=" $(</proc/cmdline) "
if [[ $(omarchy-boot-cmdline get zenbook-14-ux3480qa) == "qcom_aoss.prevent_aoss_sleep=1" &&
  $cmdline == *" qcom_aoss.prevent_aoss_sleep=1 "* &&
  $cmdline != *" qcom_aoss.prevent_cx_collapse=1 "* ]]; then
  sudo install -Dm644 /dev/null "$done_marker"
  exit 0
fi

sudo omarchy-boot-cmdline set zenbook-14-ux3480qa qcom_aoss.prevent_aoss_sleep=1

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
