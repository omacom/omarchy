echo "Disable Panel Self Refresh on the ASUS Zenbook A14 (UX3407NA)"

# See install/hardware/asus/fix-asus-zenbook-a14-ux3407na-boot.sh and
# omacom/omarchy#24693. Removes msm.psr_enabled=1 from the zenbook-a14-ux3407na
# boot drop-ins (both systemd-boot and Limine) via omarchy-boot-cmdline and
# rebuilds the boot image once per machine. Checks /proc/cmdline and the prior
# PSR migration marker as well as the drop-ins so a machine where
# omarchy-apply-hardware already removed the flag without rebuilding still
# rebuilds its UKI, and runs the helper under sudo so 0600 files cannot hide the
# flag or abort the migration.
done_marker=/var/lib/omarchy/migrations/1798320275-done
owed_marker=/var/lib/omarchy/migrations/1798320275-owed
prior_psr_marker=/var/lib/omarchy/migrations/1797807424

if [[ -e $done_marker ]] || ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  exit 0
fi

cmdline_has_psr=0
if grep -qE '(^|[[:space:]])msm\.psr_enabled=1([[:space:]]|$)' /proc/cmdline; then
  cmdline_has_psr=1
fi

prior_psr_applied=0
if [[ -e $prior_psr_marker ]]; then
  prior_psr_applied=1
fi

if [[ ! -e $owed_marker ]] && (( ! cmdline_has_psr && ! prior_psr_applied )) &&
  [[ ( ! -d /etc/cmdline.d || ( -x /etc/cmdline.d && ! -e /etc/cmdline.d/zenbook-a14-ux3407na.conf ) ) &&
     ( ! -d /etc/limine-entry-tool.d || ( -x /etc/limine-entry-tool.d && ! -e /etc/limine-entry-tool.d/zenbook-a14-ux3407na.conf ) ) ]]; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" \
  OWED_MARKER="$owed_marker" \
  CMDLINE_HAS_PSR="$cmdline_has_psr" \
  PRIOR_PSR_APPLIED="$prior_psr_applied" \
  bash -euo pipefail -c '
    rc=0
    omarchy-boot-cmdline has zenbook-a14-ux3407na msm.psr_enabled=1 || rc=$?
    if (( rc != 0 && rc != 1 )); then
      exit "$rc"
    fi
    if (( rc == 0 || CMDLINE_HAS_PSR || PRIOR_PSR_APPLIED )); then
      install -Dm644 /dev/null "$OWED_MARKER"
    fi
    source "$OMARCHY_PATH/install/hardware/asus/fix-asus-zenbook-a14-ux3407na-boot.sh"
  '

if [[ ! -e $owed_marker ]]; then
  sudo install -Dm644 /dev/null "$done_marker"
  exit 0
fi

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo install -Dm644 /dev/null "$done_marker"
sudo rm -f "$owed_marker"
