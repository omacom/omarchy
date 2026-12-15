echo "Install Broadcom BCM4350 suspend hook on Intel Macs"

if omarchy-hw-aarch64-apple; then
  exit 0
fi

sys_vendor="$(cat /sys/class/dmi/id/sys_vendor 2>/dev/null || true)"
if [[ $sys_vendor != Apple* ]] || ! omarchy-hw-pci 14e4:43a3; then
  exit 0
fi

hook_src="$OMARCHY_PATH/default/systemd/system-sleep/brcmfmac-suspend"
hook_dst="/usr/lib/systemd/system-sleep/brcmfmac-suspend"

if [[ ! -f $hook_src ]]; then
  echo "Waiting for the omarchy-settings package that ships the Broadcom BCM4350 suspend hook" >&2
  exit 75
fi

if [[ -x $hook_dst ]] && cmp -s "$hook_src" "$hook_dst"; then
  exit 0
fi

sudo install -Dm755 "$hook_src" "$hook_dst"
