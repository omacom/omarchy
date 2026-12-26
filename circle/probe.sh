circle_config="$HOME/.config/omarchy/circle.json"
pubkey=""
if [ -r "$circle_config" ]; then
  pubkey=$(jq -r '.self.ssh_pubkey // ""' "$circle_config" 2>/dev/null)
fi
for key in "$HOME"/.ssh/id_tpm "$HOME"/.ssh/id_ed25519 "$HOME"/.ssh/id_*; do
  [ -z "$pubkey" ] || break
  key=${key%.pub}
  if [ -r "$key.pub" ]; then
    pubkey=$(head -n1 "$key.pub")
  elif [ -r "$key" ]; then
    pubkey=$(ssh-keygen -y -P "" -f "$key" 2>/dev/null </dev/null)
  fi
done
printf 'pubkey=%s\n' "$pubkey"
lan_name=""
if [ -S /run/avahi-daemon/socket ]; then
  lan_name=$(timeout 3 busctl --system --auto-start=no call org.freedesktop.Avahi / \
    org.freedesktop.Avahi.Server GetHostNameFqdn 2>/dev/null | sed -n 's/^s "\(.*\)"$/\1/p')
  [ -n "$lan_name" ] || lan_name="$(uname -n).local"
fi
printf 'hostname=%s\n' "$(uname -n)"
printf 'lan_host=%s\n' "$(printf '%s' "$lan_name" | tr '[:upper:]' '[:lower:]')"
for key in /etc/ssh/ssh_host_ed25519_key.pub /etc/ssh/ssh_host_ecdsa_key.pub /etc/ssh/ssh_host_rsa_key.pub; do
  if [ -r "$key" ]; then
    printf 'host_key=%s\n' "$(cut -d' ' -f1,2 "$key" | head -n1)"
    break
  fi
done
if [ -r "$circle_config" ]; then
  printf 'removed=%s\n' "$(jq -r --arg hk "${2:-}" '.removed[$hk] // empty' "$circle_config" 2>/dev/null)"
  printf 'circle=%s\n' "$(jq -c '{name: .self.name, named_at: .self.named_at, joined: ((.peers // {}) != {}), out: .removed[.self.host_key // ""]}' "$circle_config" 2>/dev/null)"
fi
! command -v omarchy-circle-refresh >/dev/null 2>&1 || echo refresh=1
ts_ip=""
if command -v tailscale >/dev/null 2>&1; then
  ts_ip=$(timeout 3 tailscale ip -4 2>/dev/null | head -n1 || true)
fi
printf 'ts_ip=%s\n' "$ts_ip"
# A router can forward a different port to the one sshd accepted here.
printf 'ssh_port=%s\n' "${SSH_CONNECTION##* }"
if [ -n "${1:-}" ]; then
  timeout 5 getent ahosts "$1" 2>/dev/null | awk '!seen[$1]++ { print "back_addr=" $1 }'
fi
