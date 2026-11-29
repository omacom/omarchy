echo "Tune kernel VM, split-lock, THP, MGLRU, and network defaults for desktop responsiveness"

sysctl_dropin=/etc/sysctl.d/99-omarchy-desktop.conf
thp_dropin=/etc/tmpfiles.d/omarchy-thp.conf
mglru_dropin=/etc/tmpfiles.d/omarchy-mglru.conf

# A dev checkout can run ahead of omarchy-settings: stay pending until all
# drop-ins land so the settings persist across reboots too.
if [[ ! -r $sysctl_dropin || ! -r $thp_dropin || ! -r $mglru_dropin ]] ||
  ! grep -Fq 'w! /sys/kernel/mm/transparent_hugepage/khugepaged/defrag' "$thp_dropin"; then
  echo "Waiting for omarchy-settings to ship desktop sysctl, THP, and MGLRU drop-ins"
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

if (( sysctl_needs_apply == 1 )); then
  sudo /usr/lib/systemd/systemd-sysctl "$sysctl_dropin"
fi

tmpfiles_to_apply=()

thp_enabled=/sys/kernel/mm/transparent_hugepage/enabled
thp_defrag=/sys/kernel/mm/transparent_hugepage/khugepaged/defrag
if { [[ -r $thp_enabled && $(<"$thp_enabled") != *"[madvise]"* ]]; } ||
  { [[ -r $thp_defrag && $(<"$thp_defrag") != "0" ]]; }; then
  tmpfiles_to_apply+=("$thp_dropin")
fi

mglru_ttl=/sys/kernel/mm/lru_gen/min_ttl_ms
if [[ -r $mglru_ttl && $(<"$mglru_ttl") != "1000" ]]; then
  tmpfiles_to_apply+=("$mglru_dropin")
fi

if (( ${#tmpfiles_to_apply[@]} > 0 )); then
  sudo /usr/bin/systemd-tmpfiles --create --boot "${tmpfiles_to_apply[@]}"
fi
