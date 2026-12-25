echo "Let Circle keep ~/Circle in sync between your machines"

if omarchy-pkg-missing syncthing; then
  omarchy-pkg-add syncthing
fi

if omarchy-cmd-present ufw; then
  sudo ufw allow in on tailscale0 to any port 22737 proto tcp comment 'omarchy-circle-sync' >/dev/null
  for network in 192.168.0.0/16 10.0.0.0/8 172.16.0.0/12; do
    sudo ufw allow in proto tcp from "$network" to any port 22737 comment 'omarchy-circle-sync' >/dev/null
  done
fi
