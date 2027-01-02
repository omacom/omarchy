echo "Make room for the hibernation image on low-memory machines"

grep -qs '^HOOKS+=(resume)$' /etc/mkinitcpio.conf.d/omarchy_resume.conf || exit 0
[[ -f /etc/systemd/system/omarchy-hibernate-swap.service ]] || exit 0
[[ ! -x /usr/lib/omarchy/hibernate-zram ]] || exit 0
(( $(awk '/^MemTotal:/ {print $2}' /proc/meminfo) <= 17825792 )) || exit 0

if [[ ! -f $OMARCHY_PATH/default/systemd/omarchy-hibernate-zram ]]; then
  echo "Waiting for the Omarchy package that ships the hibernation zram helper" >&2
  exit 75
fi

omarchy-hibernation-setup
