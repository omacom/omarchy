echo "Let a hybrid laptop's NVIDIA GPU power down when it is idle"

# See install/hardware/nvidia/hybrid-power.sh. The kernel parameters reach the
# next boot only through a rebuilt boot image, so this owes a rebuild. The
# marker records the debt before the files are written, so a run cut short
# retries instead of being recorded as successful with an old boot image.
if ! omarchy-hw-hybrid-gpu || ! omarchy-hw-nvidia; then
  exit 0
fi

drop_in=/etc/limine-entry-tool.d/nvidia-hybrid-power.conf
cmdline=/etc/cmdline.d/nvidia-hybrid-power.conf
rules=/etc/udev/rules.d/71-omarchy-nvidia-hybrid-runtime-pm.rules
rebuild_pending=/var/lib/omarchy/migrations/1795906542-rebuild-pending

# A second user on the machine finds the repair done and owes no second rebuild,
# so the files are checked rather than only this user's marker.
applied() {
  local file

  [[ -f $rules ]] || return 1

  for file in "$drop_in" "$cmdline"; do
    if [[ -f $file ]] && grep -q 'NVreg_DynamicPowerManagement' "$file"; then
      return 0
    fi
  done

  return 1
}

if [[ -e $rebuild_pending ]] || ! applied; then
  sudo install -Dm644 /dev/null "$rebuild_pending" || exit 1
  sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
    source "$OMARCHY_PATH/install/hardware/nvidia/hybrid-power.sh"
  '
fi

if [[ -e $rebuild_pending ]]; then
  sudo omarchy-boot-rebuild

  # Ask for the reboot before clearing the marker, so a run cut short in
  # between still asks on the next one.
  omarchy-state set reboot-required
  sudo rm -f "$rebuild_pending"
fi
