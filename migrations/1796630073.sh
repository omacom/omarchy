echo "Install ssh-tpm-agent and make it the SSH agent on computers with a TPM"

tpm_rule=/etc/udev/rules.d/71-omarchy-tpm-uaccess.rules

if [[ ! -r $tpm_rule ]]; then
  echo "Waiting for omarchy-settings to ship $tpm_rule"
  exit 75
fi

omarchy-pkg-add ssh-tpm-agent

# The rule only tags the device on an event, which otherwise waits for the next boot.
if [[ -e /dev/tpmrm0 && -d /run/udev ]] && ! systemd-detect-virt --chroot -q 2>/dev/null; then
  sudo udevadm control --reload
  sudo udevadm trigger --action=change /dev/tpmrm0
fi

# Someone who set up gcr's agent keeps it, and can switch from the SSH menu.
if [[ -e /dev/tpmrm0 ]] && ! omarchy-security-ssh-agent --gcr && ! omarchy-security-ssh-agent --active; then
  omarchy-security-ssh-agent
fi
