FIREWALL_RULES_VERSION="2"
FIREWALL_STAMP="${OMARCHY_FIREWALL_STAMP:-/var/lib/omarchy/firewall-rules-version}"

# Turn on Docker protections. ufw-docker refuses to install its after.rules
# block unless UFW is already active, but during ISO finalization the target
# chroot shares the live installer's kernel firewall. Keep the live firewall
# untouched: for this config-file-only install action, satisfy ufw-docker's
# status preflight without activating UFW.
install_ufw_docker_rules() {
  local shim_dir status ufw_docker_bin

  ufw_docker_bin=$(command -v ufw-docker)
  shim_dir=$(mktemp -d)
  cat >"$shim_dir/ufw" <<'EOF'
#!/bin/bash
if [[ ${1:-} == "status" ]]; then
  echo "Status: active"
  exit 0
fi

exec /usr/bin/ufw "$@"
EOF

  # The packaged ufw-docker pins PATH internally, so run a temporary copy whose
  # PATH can see the status shim above.
  sed "0,/^PATH=/s#^PATH=.*#PATH=\"$shim_dir:/bin:/usr/bin:/sbin:/usr/sbin:/snap/bin/\"#" \
    "$ufw_docker_bin" >"$shim_dir/ufw-docker"
  chmod 755 "$shim_dir/ufw" "$shim_dir/ufw-docker"

  if "$shim_dir/ufw-docker" install; then
    status=0
  else
    status=$?
  fi

  rm -rf "$shim_dir"
  return "$status"
}

if [[ ! -f $FIREWALL_STAMP || $(<"$FIREWALL_STAMP") != "$FIREWALL_RULES_VERSION" ]]; then
  # Allow nothing in, everything out.
  ufw default deny incoming
  ufw default allow outgoing

  # Allow ports for LocalSend.
  ufw allow 53317/udp
  ufw allow 53317/tcp

  # Allow Circle machines to sync ~/Circle over Tailscale and the local network.
  ufw allow in on tailscale0 to any port 22737 proto tcp comment 'omarchy-circle-sync'
  for network in 192.168.0.0/16 10.0.0.0/8 172.16.0.0/12; do
    ufw allow in proto tcp from "$network" to any port 22737 comment 'omarchy-circle-sync'
  done

  # Allow Docker containers to use DNS on host.
  ufw allow in proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment 'allow-docker-dns'
  ufw allow in proto udp from 192.168.0.0/16 to 172.17.0.1 port 53 comment 'allow-docker-dns'

  install_ufw_docker_rules

  mkdir -p "$(dirname "$FIREWALL_STAMP")"
  printf '%s\n' "$FIREWALL_RULES_VERSION" >"$FIREWALL_STAMP"
fi

# Image builds pre-bake the rules above with OMARCHY_FIREWALL_RULES_ONLY=1 while
# leaving ENABLED=no in ufw.conf, so any later chroot ufw call during install
# cannot reload the live ISO's kernel firewall.
if [[ ${OMARCHY_FIREWALL_RULES_ONLY:-0} != "1" ]]; then
  # Installs are followed by reboot, so configure UFW to start on the installed
  # system instead of mutating the live install session's firewall.
  sed -i 's/^ENABLED=.*/ENABLED=yes/' /etc/ufw/ufw.conf
  systemctl enable ufw
fi
