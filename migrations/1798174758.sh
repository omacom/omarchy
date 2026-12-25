echo "Let Circle keep ~/Circle in sync between your machines"

if [[ ! -x /usr/bin/syncthing ]]; then
  omarchy-pkg-add syncthing
fi

stamp=/var/lib/omarchy/firewall-rules-version
version=0
[[ ! -r $stamp ]] || version=$(<"$stamp")
if omarchy-cmd-present ufw && (( version < 2 )); then
  sudo ufw allow in on tailscale0 to any port 22737 proto tcp comment 'omarchy-circle-sync' >/dev/null
  for network in 192.168.0.0/16 10.0.0.0/8 172.16.0.0/12; do
    sudo ufw allow in proto tcp from "$network" to any port 22737 comment 'omarchy-circle-sync' >/dev/null
  done
  if (( version == 1 )); then
    printf '2\n' | sudo tee "$stamp" >/dev/null
  fi
fi

# A Circle whose roster stays the same won't run the new plugin's change hook.
if [[ -s ${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/circle.json ]]; then
  omarchy-circle-sync reconcile || echo "Circle Sync couldn't start. Run 'omarchy circle sync reconcile' to retry." >&2
fi
