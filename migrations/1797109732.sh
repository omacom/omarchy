echo "Keep the hibernation swapfile for hibernating only"

# Only machines with hibernation set up, and not already fully converted.
[[ -f /etc/mkinitcpio.conf.d/omarchy_resume.conf ]] &&
  grep -q '^HOOKS+=(resume)$' /etc/mkinitcpio.conf.d/omarchy_resume.conf || exit 0
awk '$1 == "/swap/swapfile" && $3 == "swap" { found = 1 } END { exit !found }' /etc/fstab 2>/dev/null || exit 0
if awk '$1 == "/swap/swapfile" && $3 == "swap" && $4 ~ /(^|,)noauto(,|$)/ { found = 1 } END { exit !found }' /etc/fstab &&
  [[ -f /etc/systemd/system/omarchy-hibernate-swap.service &&
    -f /etc/systemd/system/systemd-logind.service.d/10-omarchy-hibernate-swap.conf ]]; then
  exit 0
fi

if [[ ! -f $OMARCHY_PATH/default/systemd/system/omarchy-hibernate-swap.service ]]; then
  echo "Waiting for the Omarchy package that ships omarchy-hibernate-swap.service" >&2
  exit 75
fi

# Setup sees hibernation configured and only sets the swapfile aside. An active
# swapfile stays on until the next boot, when logind has read that it may
# hibernate without it.
omarchy-hibernation-setup
