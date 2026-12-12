echo "Reach a 24 GiB virtual-memory floor on fast SSDs and use zswap instead of zram beside disk swap"

command -v omarchy-setup-disk-swap >/dev/null 2>&1 || exit 75
command -v omarchy-apply-memory-profile >/dev/null 2>&1 || exit 75

# omarchy-memory-profile.service now owns zswap/enabled; remove the old
# static tmpfiles rule so systemd-tmpfiles-setup cannot overwrite zswap=Y back to N.
sudo rm -f /etc/tmpfiles.d/omarchy-zswap.conf

# Fail-closed: only a <24 GiB encrypted NVMe/SATA machine with room and no swap gets a swapfile.
sudo omarchy-setup-disk-swap

# An existing hibernation swapfile on fast storage also gets zswap in place of zram,
# only when it is active now and enabled for boot in /etc/fstab (not commented/noauto).
zswap_conf=/etc/systemd/zram-generator.conf.d/95-omarchy-zswap.conf
if [[ -f /swap/swapfile && ! -e $zswap_conf ]] &&
  awk '!/^[[:space:]]*#/ && $1 == "/swap/swapfile" && $3 == "swap" && $4 !~ /(^|,)noauto(,|$)/ { found = 1 } END { exit !found }' /etc/fstab 2>/dev/null &&
  swapon --show=NAME --noheadings | grep -Fxq /swap/swapfile; then
  src=$(findmnt -no SOURCE -T /swap/swapfile 2>/dev/null | sed 's/\[.*//')
  if [[ -n $src ]] && lsblk -srno TYPE,ROTA,RM,TRAN,NAME "$src" 2>/dev/null |
    awk '$1 == "disk" { n++; if (!($2 == 0 && $3 == 0 && $5 !~ /^mmcblk/ && ($4 == "nvme" || $4 == "sata"))) bad = 1 } END { exit !(n > 0 && !bad) }'; then
    sudo mkdir -p "$(dirname "$zswap_conf")"
    printf '[zram0]\nhost-memory-limit = 0\n' | sudo tee "$zswap_conf" >/dev/null
  fi
fi

# zram0 stays active until reboot, so zswap and the oomd limit take over on the next boot.
if [[ -e $zswap_conf ]] && swapon --show=NAME --noheadings | grep -q zram; then
  omarchy-state set reboot-required
fi

sudo omarchy-apply-memory-profile
if systemctl is-active --quiet systemd-oomd.service; then
  sudo systemctl restart systemd-oomd.service || true
fi
