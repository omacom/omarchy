# Make the TPM agent this computer's SSH agent, so the key omarchy security ssh
# key creates later works without a passphrase or a prompt. A computer without
# a TPM keeps whatever SSH setup its owner chooses, and so does one where gcr's
# agent is set up or an SSH agent unit is masked.
omarchy-security-ssh-agent --auto
