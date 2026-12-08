# Make the TPM agent this computer's SSH agent, so the key omarchy security ssh
# key creates later works without a passphrase or a prompt. A computer without
# a TPM keeps whatever SSH setup its owner chooses.
if [[ -e /dev/tpmrm0 ]] && ! omarchy-security-ssh-agent --active; then
  omarchy-security-ssh-agent
fi
