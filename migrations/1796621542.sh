echo "Disable ARM64 SME on Apple Silicon Macs without non-streaming SVE"

# Apple M4 and M5 CPUs expose SME without non-streaming SVE, causing prebuilt
# Chromium/Electron/Widevine binaries built with Clang 21-23 to trap with SIGILL
# on cntd before smstart sm. Use omarchy-mac-boot's kernel-cmdline mode so
# /etc/default/grub and the active boot loader stay in sync.
done_marker=/var/lib/omarchy/migrations/1796621542-done

[[ ! -e $done_marker ]] || exit 0
omarchy-hw-aarch64-apple || exit 0

if [[ ! -r /proc/cpuinfo ]] ||
  ! grep -Eq '^Features[[:space:]]*:.*\bsme\b' /proc/cpuinfo ||
  grep -Eq '^Features[[:space:]]*:.*\bsve\b' /proc/cpuinfo; then
  exit 0
fi

grub_defaults=/etc/default/grub
[[ -r $grub_defaults ]] || exit 0

# Match the boot package's single-kernel check without treating a failed query as a skip.
packages=$(pacman -Qq)
grep -Fxq omarchy-mac-boot <<<"$packages" || exit 0
[[ $(awk '/^linux-(asahi|aurora)$/' <<<"$packages") == "linux-aurora" ]] || exit 0

grub_leaf=/usr/lib/omarchy-mac/boot/setup/grub-console.sh
if ! grep -Fq 'arm64.nosme' "$grub_leaf" 2>/dev/null ||
  ! setup_boot=$(omarchy-lifecycle-dispatch --resolve setup-boot 2>/dev/null) ||
  ! grep -Fwq kernel-cmdline "$setup_boot" 2>/dev/null; then
  if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-0} == "1" ]]; then
    # The live upgrader requires an empty migration queue. Publish the boot
    # package first, since this skip marks the migration complete for the user.
    exit 0
  fi
  echo "Waiting for omarchy-mac-boot with arm64.nosme and setup-boot kernel-cmdline support" >&2
  exit 75
fi

if ! sudo omarchy-lifecycle-dispatch setup-boot kernel-cmdline; then
  echo "Boot configuration was not updated for arm64.nosme. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

for key in GRUB_CMDLINE_LINUX GRUB_CMDLINE_LINUX_DEFAULT; do
  cmdline=$(sed -n "s/^$key=//p" "$grub_defaults" | tail -n 1 | sed -E "s/^\"(.*)\"$/\1/; s/^'(.*)'$/\1/")
  if [[ $cmdline =~ (^|[[:blank:]])arm64\.nosme([=[:blank:]]|$) ]]; then
    omarchy-state set reboot-required
    break
  fi
done

sudo install -Dm644 /dev/null "$done_marker"
