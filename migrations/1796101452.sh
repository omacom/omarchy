echo "Socket-activate Avahi so avahi-daemon starts on demand"

pending=/var/lib/omarchy/migrations/1796101452-avahi-socket

if ! systemctl is-enabled --quiet avahi-daemon.service 2>/dev/null && [[ ! -e $pending ]]; then
  exit 0
fi

# Record that the switch started before disabling avahi-daemon.service (whose
# Also= also disables avahi-daemon.socket), so an interrupted run finishes
# enabling the socket on retry while deliberately disabled installs stay untouched.
sudo install -d -m 0755 /var/lib/omarchy/migrations
sudo touch "$pending"
sudo systemctl disable avahi-daemon.service
sudo systemctl enable --now avahi-daemon.socket
sudo rm -f "$pending"
