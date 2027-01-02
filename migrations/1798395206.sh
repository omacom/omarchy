echo "Switch NVMe APST latency tolerance to AC/battery mode"

nvme_rule=/etc/udev/rules.d/60-omarchy-nvme-tuning.rules
nvme_helper=/usr/bin/omarchy-disk-nvme-apst

if [[ ! -x $nvme_helper ]]; then
  echo "Waiting for omarchy to ship $nvme_helper"
  exit 75
fi

# Respect users who opted out of 60-omarchy-nvme-tuning.rules via pacman
# NoExtract, removal, a /dev/null mask, NoUpgrade, or a custom edit.
if [[ ! -f $nvme_rule || -L $nvme_rule || ! -r $nvme_rule ]]; then
  exit 0
fi

if ! grep -qF "omarchy-disk-nvme-apst" "$nvme_rule"; then
  if grep -qF 'ATTR{power/pm_qos_latency_tolerance_us}=="100000", ATTR{power/pm_qos_latency_tolerance_us}="15000"' "$nvme_rule" &&
    ! grep -qF "omarchy-disk-nvme-apst" "$nvme_rule.pacnew" 2>/dev/null; then
    owner=$(pacman -Qoq -- "$nvme_rule" 2>/dev/null || true)
    if [[ -n $owner ]]; then
      qkk_out=$(LC_ALL=C pacman -Qkk "$owner" 2>&1 || true)
      if ! grep -Eq "(^|[[:space:]])${nvme_rule//./\\.}[[:space:]].*(SHA256|Size|MD5|Missing)" <<<"$qkk_out"; then
        echo "Waiting for omarchy-settings to ship updated $nvme_rule"
        exit 75
      fi
    fi
  fi
  exit 0
fi

if [[ -d /run/udev ]] && ! systemd-detect-virt --chroot -q 2>/dev/null; then
  sudo udevadm control --reload
fi

sudo "$nvme_helper" auto
