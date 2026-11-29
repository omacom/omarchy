echo "Tune kernel VM, split-lock, THP, and network defaults for desktop responsiveness"

sysctl_dropin=/etc/sysctl.d/99-omarchy-desktop.conf
thp_dropin=/etc/tmpfiles.d/omarchy-thp.conf

# A dev checkout can run ahead of omarchy-settings: stay pending until both
# drop-ins land so the settings persist across reboots too.
if [[ ! -r $sysctl_dropin || ! -r $thp_dropin ]] ||
  ! grep -Fq 'w! /sys/kernel/mm/transparent_hugepage/khugepaged/defrag' "$thp_dropin"; then
  echo "Waiting for omarchy-settings to ship desktop sysctl and THP drop-ins"
  exit 75
fi

sysctl_needs_apply=0
for pair in \
  "/proc/sys/kernel/split_lock_mitigate=0" \
  "/proc/sys/vm/compaction_proactiveness=0" \
  "/proc/sys/vm/stat_interval=10" \
  "/proc/sys/net/ipv4/tcp_slow_start_after_idle=0" \
  "/proc/sys/net/ipv4/tcp_notsent_lowat=131072" \
  "/proc/sys/net/core/rmem_max=16777216" \
  "/proc/sys/net/core/wmem_max=16777216"; do
  path=${pair%%=*}
  expected=${pair#*=}
  if [[ -r $path && $(<"$path") != "$expected" ]]; then
    sysctl_needs_apply=1
    break
  fi
done

if (( sysctl_needs_apply == 0 )) && [[ -r /proc/sys/net/ipv4/tcp_wmem ]]; then
  read -r wmem_min wmem_def wmem_max </proc/sys/net/ipv4/tcp_wmem
  wmem="$wmem_min $wmem_def $wmem_max"
  if [[ $wmem != "4096 16384 16777216" ]]; then
    sysctl_needs_apply=1
  fi
fi

# Apply through the full sysctl.d precedence chain scoped to these keys so
# later administrator overrides (e.g. /etc/sysctl.d/zz-local.conf) still win
# and unrelated live settings remain untouched.
if (( sysctl_needs_apply == 1 )); then
  sudo /usr/lib/systemd/systemd-sysctl \
    --prefix=kernel.split_lock_mitigate \
    --prefix=vm.compaction_proactiveness \
    --prefix=vm.stat_interval \
    --prefix=net.ipv4.tcp_slow_start_after_idle \
    --prefix=net.ipv4.tcp_notsent_lowat \
    --prefix=net.core.rmem_max \
    --prefix=net.core.wmem_max \
    --prefix=net.ipv4.tcp_wmem
fi

thp_enabled=/sys/kernel/mm/transparent_hugepage/enabled
thp_defrag=/sys/kernel/mm/transparent_hugepage/khugepaged/defrag
if [[ -r $thp_enabled && $(<"$thp_enabled") != *"[madvise]"* ]] ||
  [[ -r $thp_defrag && $(<"$thp_defrag") != "0" ]]; then
  sudo /usr/bin/systemd-tmpfiles --create --boot "$thp_dropin"
fi
