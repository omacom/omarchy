echo "Disable ARM64 SME on Apple Silicon Macs without non-streaming SVE"

# Apple M4 and M5 CPUs expose SME without non-streaming SVE, causing prebuilt
# Chromium/Electron/Widevine binaries built with Clang 21-23 to trap with SIGILL
# on cntd before smstart sm. Defer to omarchy-mac-boot's setup-boot leaf so
# /etc/default/grub and the active boot loader stay in sync.
done_marker=/var/lib/omarchy/migrations/1796621542-done
pending_marker=/var/lib/omarchy/migrations/1796621542-pending

[[ ! -e $done_marker ]] || exit 0
omarchy-hw-aarch64-apple || exit 0

if [[ ! -r /proc/cpuinfo ]] ||
  ! grep -Eq '^Features[[:space:]]*:.*\bsme\b' /proc/cpuinfo ||
  grep -Eq '^Features[[:space:]]*:.*\bsve\b' /proc/cpuinfo; then
  exit 0
fi

omarchy-pkg-present omarchy-mac-boot || exit 0
[[ $(omarchy-mac-kernel 2>/dev/null || true) == "linux-aurora" ]] || exit 0

grub_defaults=/etc/default/grub
[[ -r $grub_defaults ]] || exit 0

grub_leaf=/usr/lib/omarchy-mac/boot/setup/grub-console.sh
if [[ ! -r $grub_leaf ]] || ! grep -Fq 'arm64.nosme' "$grub_leaf"; then
  if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-0} == "1" ]]; then
    # The live upgrader requires an empty migration queue. Publish the boot
    # package first, since this skip marks the migration complete for the user.
    exit 0
  fi
  echo "Waiting for omarchy-mac-boot to ship arm64.nosme default support" >&2
  exit 75
fi

was_pending=0
[[ ! -e $pending_marker ]] || was_pending=1

before_hash=$(sha256sum "$grub_defaults")
sudo install -Dm644 /dev/null "$pending_marker"

if ! sudo omarchy-lifecycle-dispatch setup-boot; then
  echo "Boot configuration was not updated for arm64.nosme. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

after_hash=$(sha256sum "$grub_defaults")
if (( was_pending )) || [[ $before_hash != "$after_hash" ]]; then
  omarchy-state set reboot-required
fi

sudo install -Dm644 /dev/null "$done_marker"
sudo rm -f "$pending_marker"
