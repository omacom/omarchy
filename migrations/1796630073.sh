echo "Install ssh-tpm-agent so omarchy security ssh key can bind this machine's SSH key to its TPM"

omarchy-pkg-add ssh-tpm-agent

# omarchy-settings ships the rule that lets the desktop user reach the TPM, but
# it only tags the device on an event, which otherwise waits for the next boot.
if [[ -e /dev/tpmrm0 ]]; then
  sudo udevadm trigger --action=change /dev/tpmrm0
fi
