echo "Let VPN connections use their own DNS while a DNS provider is selected"

(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

# Older omarchy-dns pinned the provider with a NetworkManager [global-dns]
# drop-in, which overrides the DNS a VPN pushes. Retire it and install the
# dispatcher hook that pins the provider on new profiles instead.
#
# The hook and omarchy-dns --pin-connection come from the omarchy package. A dev
# checkout can run this first; linking a missing hook and removing the drop-in
# then would leave new networks on DHCP DNS, so stay pending until it lands.
if [[ ! -x /usr/bin/omarchy-dns-dispatch ]]; then
  echo "Waiting for the omarchy package that ships omarchy-dns-dispatch" >&2
  exit 75
fi

if (( EUID != 0 )) && ! sudo -n true 2>/dev/null; then
  echo "Waiting for sudo authorization to migrate DNS settings. Run omarchy update as a wheel user."
  exit 75
fi

conf=/etc/NetworkManager/conf.d/20-omarchy-dns.conf
hook=/etc/NetworkManager/dispatcher.d/90-omarchy-dns

if [[ -f $conf ]] || { [[ ! -L $hook ]] && [[ $(/usr/bin/omarchy-dns) != "DHCP" ]]; }; then
  sudo -n ln -sfn /usr/bin/omarchy-dns-dispatch "$hook"
fi

if [[ -f $conf ]]; then
  sudo -n /usr/bin/omarchy-dns --migrate-global-dns
fi

# Retry the live reload even if a previous attempt already repaired the files.
# A failed reload must leave this migration pending.
if systemctl is-active --quiet systemd-resolved.service; then
  sudo -n systemctl reload systemd-resolved.service
fi

if systemctl is-active --quiet NetworkManager.service; then
  sudo -n nmcli general reload conf

  # An earlier switch can update the saved profile without reapplying the live link.
  while IFS=: read -r uuid device; do
    [[ -n $uuid ]] || continue
    sudo -n /usr/bin/omarchy-dns --pin-connection "$uuid" "$device" --reapply
  done < <(nmcli -t -f UUID,DEVICE connection show --active)

  sudo -n nmcli general reload dns-full
fi
