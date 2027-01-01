echo "Tune T2 Mac fan curve to stay quiet under bursty loads"

if ! omarchy-hw-pci 106b:1801 106b:1802; then
  exit 0
fi

fan_conf=/etc/t2fand.conf
[[ ! -L $fan_conf && -f $fan_conf && -r $fan_conf ]] || exit 0

# Only replace Omarchy's unmodified 55/75 linear default so custom curves and
# multi-fan configs such as Mac Pro stay untouched.
old_default=$(cat <<'EOF'
[Fan1]
low_temp=55
high_temp=75
speed_curve=linear
always_full_speed=false
[Fan2]
low_temp=55
high_temp=75
speed_curve=linear
always_full_speed=false
EOF
)

if [[ $(awk 'NF' "$fan_conf") != "$old_default" ]]; then
  exit 0
fi

sudo tee "$fan_conf" >/dev/null <<'EOF'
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
EOF

if systemctl is-active --quiet t2fanrd.service; then
  sudo systemctl restart t2fanrd.service
fi
