echo "Replace the GNOME SSH agent with Omarchy's OpenSSH agent"

omarchy-pkg-add omarchy-ssh-askpass

old_agent_enabled=0
if systemctl --user -q is-enabled gcr-ssh-agent.socket 2>/dev/null; then
  old_agent_enabled=1
fi

systemctl --user disable --now gcr-ssh-agent.socket 2>/dev/null || true
systemctl --user stop gcr-ssh-agent.service 2>/dev/null || true
rm -f "${XDG_CONFIG_HOME:-$HOME/.config}/environment.d/90-gcr-ssh-agent.conf"

if systemctl --user show-environment 2>/dev/null |
  grep -Fqx "SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/gcr/ssh"; then
  systemctl --user unset-environment SSH_AUTH_SOCK
fi

if (( old_agent_enabled )) && command -v omarchy-ssh-askpass >/dev/null 2>&1; then
  omarchy-setup-security-ssh-agent
fi
