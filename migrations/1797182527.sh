echo "Put ~/.local/bin ahead of system binaries for SSH commands, as in a shell"

# What a user installed for themselves in ~/.local/bin lost to a copy in
# /usr/local/bin or /usr/bin: the PAM PATH listed it last. Only the exact line
# Omarchy wrote is changed.
pam_env=/etc/security/pam_env.conf
old_path='PATH DEFAULT=@{HOME}/.local/state/omarchy/agent-accounts/bin:@{HOME}/.local/share/mise/shims:/usr/local/sbin:/usr/local/bin:/usr/bin:@{HOME}/.local/bin'
new_path='PATH DEFAULT=@{HOME}/.local/state/omarchy/agent-accounts/bin:@{HOME}/.local/share/mise/shims:@{HOME}/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/bin'
if grep -qxF "$old_path" "$pam_env"; then
  sudo sed -i "s|^${old_path//./\\.}\$|${new_path}|" "$pam_env"
fi
