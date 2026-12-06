echo "Replace the GNOME SSH agent with Omarchy's OpenSSH agent"

omarchy-pkg-add omarchy-ssh-askpass

# Let the setup command retire the old agent only after its own socket check
# succeeds. Disabling GCR here first would leave an interrupted update with
# neither agent enabled, and the next run would skip the switch because GCR
# no longer looks enabled.
if systemctl --user -q is-enabled gcr-ssh-agent.socket 2>/dev/null &&
  command -v omarchy-ssh-askpass >/dev/null 2>&1; then
  omarchy-setup-security-ssh-agent
fi
