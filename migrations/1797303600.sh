echo "Power off the MacBookPro14,3 AMD dGPU when Intel drives the panel"

# See install/hardware/apple/fix-mbp14-3-dgpu-power.sh.
if ! omarchy-hw-match "MacBookPro14,3"; then
  exit 0
fi

gpuprefs=${OMARCHY_EFIVARS:-/sys/firmware/efi/efivars}/gpu-power-prefs-fa4ce28d-b62f-4c99-9cc3-6815686e30f9
gpu_pref() {
  [[ -f $gpuprefs ]] || return 0
  od -An -tx1 -j4 -N1 "$gpuprefs" 2>/dev/null | tr -d ' \n' || true
}
pref_before=$(gpu_pref)

if [[ ! -f $gpuprefs || $pref_before == "01" ]] &&
  cmp -s "$OMARCHY_PATH/default/systemd/system/omarchy-dgpu-off.service" /etc/systemd/system/omarchy-dgpu-off.service &&
  [[ $(systemctl is-enabled omarchy-dgpu-off.service 2>/dev/null) == "enabled" ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/apple/fix-mbp14-3-dgpu-power.sh"
'

# The firmware reads gpu-power-prefs at boot, so only a changed preference owes
# a reboot; a second user on an already-fixed machine stays quiet.
if [[ $(gpu_pref) == "01" && $pref_before != "01" ]]; then
  omarchy-state set reboot-required
fi
