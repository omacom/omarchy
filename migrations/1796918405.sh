echo "Set bounded BlueZ pairing and discovery timeouts in /etc/bluetooth/main.conf"

conf=/etc/bluetooth/main.conf
[[ -f $conf && -r $conf ]] || exit 0

# Skip without sudo if both timeouts are already explicitly configured
# (including when another user on this machine already ran this migration).
has_timeouts=$(awk '
  /^[[:space:]]*\[/ { section = $0; gsub(/^[[:space:]]+|[[:space:]]+$/, "", section) }
  section == "[General]" && /^[[:space:]]*PairableTimeout[[:space:]]*=/ { p = 1 }
  section == "[General]" && /^[[:space:]]*DiscoverableTimeout[[:space:]]*=/ { d = 1 }
  END { print (p && d) + 0 }
' "$conf")
(( has_timeouts )) && exit 0

# Use --timeouts-only --no-restart so existing BLE pairings are never disrupted
# and active Bluetooth peripherals stay connected during omarchy update.
omarchy-apply-bluetooth-privacy --timeouts-only --no-restart
