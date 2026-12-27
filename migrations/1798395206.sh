echo "Switch NVMe APST latency tolerance to AC/battery mode"

nvme_rule=/etc/udev/rules.d/60-omarchy-nvme-tuning.rules
nvme_helper=/usr/bin/omarchy-disk-nvme-apst

if [[ ! -r $nvme_rule ]] || ! grep -qF "omarchy-disk-nvme-apst" "$nvme_rule"; then
  echo "Waiting for omarchy-settings to ship updated $nvme_rule"
  exit 75
fi

if [[ ! -x $nvme_helper ]]; then
  echo "Waiting for omarchy to ship $nvme_helper"
  exit 75
fi

sudo udevadm control --reload
sudo "$nvme_helper" auto
