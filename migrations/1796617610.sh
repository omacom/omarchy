echo "Work around the 8W/10W balanced EC clamp on the Lenovo Yoga 9 2-in-1 14IPH11"

omarchy-hw-intel-ptl && omarchy-hw-match "83SE" || exit 0

service=omarchy-powerprofiles-yoga9.service
unit=/etc/systemd/system/$service
pending=/var/lib/omarchy/migrations/1796617610-yoga9-unit-pending

# Retry only a unit copied by an unfinished migration.
[[ ! -L $unit ]] || exit 0
[[ ! -e $unit ]] || cmp -s "$pending" "$unit" || exit 0

if [[ ! -x /usr/bin/omarchy-powerprofiles-yoga9 ]]; then
  echo "Waiting for omarchy package to install /usr/bin/omarchy-powerprofiles-yoga9"
  exit 75
fi

if [[ ! -e $unit ]]; then
  sudo install -Dm644 "$OMARCHY_PATH/default/systemd/system/$service" "$pending"
  sudo install -Dm644 "$pending" "$unit"
fi

sudo systemctl enable --now "$service"
sudo rm -f "$pending"
