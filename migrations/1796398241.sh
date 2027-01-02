echo "Replace the GNOME SSH agent with Omarchy's OpenSSH agent"

omarchy-pkg-add omarchy-ssh-askpass

# Let the setup command retire the old agent only after its own socket check
# succeeds. Disabling GCR here first would leave an interrupted update with
# neither agent enabled, and the next run would skip the switch because GCR
# no longer looks enabled.
#
# Setup declining (TPM already configured, socket check failed, read-only
# ssh_config) is a valid end state the user can resolve manually. A non-zero
# exit would keep this migration pending and hold back every later one, so
# the switch is best-effort.
if systemctl --user -q is-enabled gcr-ssh-agent.socket 2>/dev/null &&
  command -v omarchy-ssh-askpass >/dev/null 2>&1; then
  ssh_config="$HOME/.ssh/config"
  if [[ -f $ssh_config && ! -w $ssh_config ]] &&
    grep -Eiq '^[[:space:]]*IdentityAgent([[:space:]]*=[[:space:]]*|[[:space:]]+)"?[^"[:space:]]*/gcr/ssh"?([[:space:]]|#|$)' "$ssh_config"; then
    echo "Preserving the GNOME SSH agent because $ssh_config is read-only."
  else
    omarchy-setup-security-ssh-agent ||
      echo "SSH agent switch deferred; run omarchy-setup-security-ssh-agent to retry." >&2
  fi
fi
