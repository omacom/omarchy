echo "Use a linear 55-80 °C T2 Mac fan curve to prevent thermal throttling"

if ! omarchy-hw-pci 106b:1801 106b:1802; then
  exit 0
fi

fan_conf=/etc/t2fand.conf
[[ ! -L $fan_conf && -f $fan_conf && -r $fan_conf ]] || exit 0

# Only replace Omarchy's unmodified 60/85 exponential default so custom curves
# and multi-fan configs such as Mac Pro stay untouched.
old_default=$(cat <<'CONF'
[Fan1]
low_temp=60
high_temp=85
speed_curve=exponential
always_full_speed=false
[Fan2]
low_temp=60
high_temp=85
speed_curve=exponential
always_full_speed=false
CONF
)

current=$(awk 'NF' "$fan_conf")
if [[ $current != "$old_default" ]]; then
  exit 0
fi

sudo tee "$fan_conf" >/dev/null <<'CONF'
[Fan1]
low_temp=55
high_temp=80
speed_curve=linear
always_full_speed=false

[Fan2]
low_temp=55
high_temp=80
speed_curve=linear
always_full_speed=false
CONF

if systemctl is-active --quiet t2fanrd.service; then
  sudo systemctl restart t2fanrd.service
fi
