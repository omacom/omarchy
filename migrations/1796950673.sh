echo "Keep the ASUS Vivobook Pro 15 Q540VJ in low-power sleep with Intel VMD"

done_marker=/var/lib/omarchy/migrations/1796950673-done
if [[ -e $done_marker ]] || ! omarchy-hw-match "Q540VJ"; then
  exit 0
fi

# Only rebuild on machines with affected drives. Record success after the
# rebuild so another user does not repeat it and a failed build can retry.
sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/asus/fix-asus-vivobook-q540vj-sleep.sh"
  if [[ -n $q540vj_quirks ]]; then
    omarchy-boot-rebuild
    install -Dm644 /dev/null "$1"
  fi
' bash "$done_marker"

if [[ -e $done_marker ]]; then
  omarchy-state set reboot-required
fi
