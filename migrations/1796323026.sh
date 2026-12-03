echo "Speed up hibernation by raising CPU performance and dropping clean caches"

# Installs default/systemd/system-sleep/omarchy-hibernate-fast on machines that
# already have hibernation configured, matching bin/omarchy-hibernation-setup.
hook_src="$OMARCHY_PATH/default/systemd/system-sleep/omarchy-hibernate-fast"
hook_dst=/usr/lib/systemd/system-sleep/omarchy-hibernate-fast

if [[ ! -f /etc/mkinitcpio.conf.d/omarchy_resume.conf && ! -f /swap/swapfile ]]; then
  exit 0
fi

[[ -f $hook_src ]] || exit 0

if [[ -f $hook_dst ]] && cmp -s "$hook_src" "$hook_dst"; then
  exit 0
fi

sudo install -Dm755 -o root -g root "$hook_src" "$hook_dst"
