echo "Work around the 8W/10W balanced EC clamp on the Lenovo Yoga 9 2-in-1 14IPH11"

omarchy-hw-intel-ptl && omarchy-hw-match "83SE" || exit 0

unit=/etc/systemd/system/omarchy-powerprofiles-yoga9.service
[[ ! -e $unit ]] || exit 0

if [[ ! -x /usr/bin/omarchy-powerprofiles-yoga9 ]]; then
  echo "Waiting for omarchy package to install /usr/bin/omarchy-powerprofiles-yoga9"
  exit 75
fi

sudo install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-powerprofiles-yoga9.service" "$unit"
sudo systemctl enable --now omarchy-powerprofiles-yoga9.service
