echo "Enable Panel Self Refresh on the HP OmniBook Ultra 14 (X2 Elite)"

# Machine-wide markers so a second user does not re-prompt sudo or rebuild, and
# any failed omarchy-boot-rebuild (enable or rollback) stays retryable.
done_marker=/var/lib/omarchy/migrations/1798604600-done
pending_marker=/var/lib/omarchy/migrations/1798604600-pending
synced_marker=/var/lib/omarchy/hp-omnibook-ultra-14-psr-synced

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree hp,omnibook-ultra-kg0xxx; then
  exit 0
fi

action=$(sudo omarchy-hw-msm-psr-sync --pending-marker "$pending_marker" --synced-marker "$synced_marker" hp-omnibook-ultra-14-psr)

case $action in
unmanaged)
  exit 0
  ;;
unchanged)
  sudo install -Dm644 /dev/null "$done_marker"
  exit 0
  ;;
rebuild | rebuild-rollback)
  ;;
*)
  exit 1
  ;;
esac

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo rm -f "$pending_marker"
if [[ $action == "rebuild" ]]; then
  sudo install -Dm644 /dev/null "$synced_marker"
fi
sudo install -Dm644 /dev/null "$done_marker"
