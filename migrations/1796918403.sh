echo "Scope UFW Docker DNS rules to Docker bridge interfaces"

omarchy-cmd-present ufw || exit 0

stamp=/var/lib/omarchy/firewall-rules-version
[[ -r $stamp && $(<"$stamp") == "2" ]] && exit 0

rules=/etc/ufw/user.rules
legacy_pattern='^-A ufw-user-input -p udp -d 172\.17\.0\.1 --dport 53 -s (172\.16\.0\.0/12|192\.168\.0\.0/16) -j ACCEPT$'

# Only rewrite when the legacy unscoped Docker DNS rules are actually present;
# leave administrator-customized or already-scoped firewalls untouched.
if [[ -r $rules ]]; then
  grep -Eq "$legacy_pattern" "$rules" || exit 0
elif [[ -e $rules ]]; then
  sudo grep -Eq "$legacy_pattern" "$rules" || exit 0
else
  exit 0
fi

# Add the scoped rules first (idempotent) before deleting the legacy unscoped
# rules so an interrupted run still matches legacy_pattern on retry and never
# leaves container DNS without allow rules.
sudo ufw allow in on docker0 proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment 'allow-docker-dns' >/dev/null
sudo ufw allow in on br-+ proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment 'allow-docker-dns' >/dev/null
sudo ufw allow in on br-+ proto udp from 192.168.0.0/16 to 172.17.0.1 port 53 comment 'allow-docker-dns' >/dev/null

sudo ufw --force delete allow in proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 >/dev/null || true
sudo ufw --force delete allow in proto udp from 192.168.0.0/16 to 172.17.0.1 port 53 >/dev/null || true

ufw_status=$(sudo ufw status 2>/dev/null || true)
if grep -qx 'Status: active' <<<"$ufw_status"; then
  sudo ufw reload >/dev/null
fi

sudo mkdir -p /var/lib/omarchy
printf '2\n' | sudo tee "$stamp" >/dev/null
