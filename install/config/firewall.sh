<<<<<<< HEAD
FIREWALL_RULES_VERSION="1"
FIREWALL_STAMP="${OMARCHY_FIREWALL_STAMP:-/var/lib/omarchy/firewall-rules-version}"
=======
# Allow nothing in, everything out.
ufw default deny incoming
ufw default allow outgoing

# Allow ports for LocalSend from local/private networks (RFC1918 and IPv6 ULA/link-local).
localsend_nets=(10.0.0.0/8 172.16.0.0/12 192.168.0.0/16)

# ufw refuses IPv6 rules when IPv6 is off in its config or the kernel, so ask it first.
if ufw --dry-run allow from fe80::/10 to any port 53317 >/dev/null 2>&1; then
  localsend_nets+=(fc00::/7 fe80::/10)
fi

for net in "${localsend_nets[@]}"; do
  ufw allow in proto udp from "$net" to any port 53317 comment 'localsend'
  ufw allow in proto tcp from "$net" to any port 53317 comment 'localsend'
done

# Allow Docker containers to use DNS on host.
ufw allow in proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment 'allow-docker-dns'
ufw allow in proto udp from 192.168.0.0/16 to 172.17.0.1 port 53 comment 'allow-docker-dns'
>>>>>>> 3e67263b8 (Leave out the IPv6 LocalSend rules when ufw has IPv6 turned off)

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

  # Allow ports for LocalSend from local/private networks (RFC1918 and IPv6 ULA/link-local).
  localsend_nets=(10.0.0.0/8 172.16.0.0/12 192.168.0.0/16)

  # ufw refuses any IPv6 rule when IPv6 is turned off in its config.
  if grep -Eqx 'IPV6="?yes"?' "${OMARCHY_UFW_DEFAULTS:-/etc/default/ufw}"; then
    localsend_nets+=(fc00::/7 fe80::/10)
  fi

  for net in "${localsend_nets[@]}"; do
    ufw allow in proto udp from "$net" to any port 53317 comment 'localsend'
    ufw allow in proto tcp from "$net" to any port 53317 comment 'localsend'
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
