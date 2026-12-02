echo "Let VPN connections use their own DNS while a DNS provider is selected"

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

conf=/etc/NetworkManager/conf.d/20-omarchy-dns.conf
hook=/etc/NetworkManager/dispatcher.d/90-omarchy-dns

if [[ -f $conf ]] || { [[ ! -L $hook ]] && [[ $(/usr/bin/omarchy-dns) != "DHCP" ]]; }; then
  sudo ln -sfn /usr/bin/omarchy-dns-dispatch "$hook"
  sudo rm -f "$conf"
fi

# Retry the live reload even if a previous attempt already repaired the files.
# A failed reload must leave this migration pending until both reloads succeed.
if systemctl is-active --quiet NetworkManager.service; then
  sudo nmcli general reload conf

  # Pin profiles that relied on the drop-in before their next up event.
  # Use the packaged command even when sudo prefers a dev-linked checkout.
  while IFS=: read -r uuid device; do
    [[ -n $uuid ]] || continue
    sudo /usr/bin/omarchy-dns --pin-connection "$uuid" "$device"
  done < <(nmcli -t -f UUID,DEVICE connection show --active)

  sudo nmcli general reload dns-full
fi
