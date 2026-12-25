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

current_version=""
[[ -f $FIREWALL_STAMP ]] && current_version=$(<"$FIREWALL_STAMP")

if [[ -z $current_version ]]; then
  # Allow nothing in, everything out.
  ufw default deny incoming
  ufw default allow outgoing

  # Allow ports for LocalSend.
  ufw allow 53317/udp
  ufw allow 53317/tcp

  # Allow Docker containers to use DNS on host, scoped to Docker bridge
  # interfaces so weak-host UDP/53 queries arriving on Wi-Fi/Ethernet cannot
  # reach systemd-resolved's 172.17.0.1 stub.
  ufw allow in on docker0 proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment 'allow-docker-dns'
  ufw allow in on br-+ proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment 'allow-docker-dns'
  ufw allow in on br-+ proto udp from 192.168.0.0/16 to 172.17.0.1 port 53 comment 'allow-docker-dns'

  install_ufw_docker_rules

  mkdir -p "$(dirname "$FIREWALL_STAMP")"
  printf '%s\n' "$FIREWALL_RULES_VERSION" >"$FIREWALL_STAMP"
elif [[ $current_version == "1" ]]; then
  # Upgrade v1 rules (e.g. pre-baked root images or reruns) without resetting
  # default policies or re-opening LocalSend (53317).
  ufw --force delete allow in proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 >/dev/null 2>&1 || true
  ufw --force delete allow in proto udp from 192.168.0.0/16 to 172.17.0.1 port 53 >/dev/null 2>&1 || true

  ufw allow in on docker0 proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment 'allow-docker-dns'
  ufw allow in on br-+ proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment 'allow-docker-dns'
  ufw allow in on br-+ proto udp from 192.168.0.0/16 to 172.17.0.1 port 53 comment 'allow-docker-dns'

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
