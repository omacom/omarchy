#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Feed the real bar sampler guest ticks even on hosts without a running VM.
sed 's|/proc/stat|/dev/stdin|g' "$ROOT/bin/omarchy-system-stats" >"$test_tmp/stats"
out=$(bash "$test_tmp/stats" --bar-widget <<<"cpu 40 10 5 30 5 3 2 5 20 4")
[[ ${out%%$'\n'*} == $'cpu\t30\t100' ]] || fail "bar widget CPU counters: $out"
pass "bar widget counts guest and guest_nice time once"

proc_dir=$test_tmp/proc
mkdir -p "$proc_dir/100" "$proc_dir/101" "$proc_dir/102" "$proc_dir/103" "$proc_dir/104"
printf 'Name:\tclaude\nRssAnon:\t614400 kB\n' >"$proc_dir/100/status"
printf '0::/user.slice/user-1000.slice/user@1000.service/app.slice/app-graphical.slice/app-Hyprland-foot-1.scope\n' >"$proc_dir/100/cgroup"
printf 'Name:\tclaude\nRssAnon:\t409600 kB\n' >"$proc_dir/101/status"
printf '0::/user.slice/user-1000.slice/user@1000.service/app.slice/app-graphical.slice/app-Hyprland-foot-2.scope\n' >"$proc_dir/101/cgroup"
printf 'Name:\tHyprland\nRssAnon:\t204800 kB\n' >"$proc_dir/102/status"
printf '0::/user.slice/user-1000.slice/user@1000.service/session.slice/wayland-wm@hyprland.desktop.service\n' >"$proc_dir/102/cgroup"
printf 'Name:\txdg-desktop-por\nRssAnon:\t102400 kB\n' >"$proc_dir/103/status"
printf '0::/user.slice/user-1000.slice/user@1000.service/app.slice/xdg-desktop-portal-gtk.service\n' >"$proc_dir/103/cgroup"
printf 'Name:\ttailscaled\nRssAnon:\t51200 kB\n' >"$proc_dir/104/status"
printf '0::/system.slice/tailscaled.service\n' >"$proc_dir/104/cgroup"

meminfo=$test_tmp/meminfo
cat >"$meminfo" <<'EOF'
MemTotal:       33554432 kB
MemFree:        27262976 kB
MemAvailable:   28311552 kB
Active(file):          0 kB
Inactive(file):  2621440 kB
KReclaimable:          0 kB
AnonPages:       1382400 kB
SUnreclaim:       204800 kB
Shmem:            102400 kB
VmallocUsed:      102400 kB
GPUActive:        524288 kB
GPUReclaim:       524288 kB
SwapTotal:       8388608 kB
SwapFree:        8388608 kB
EOF

# 512 MiB of free per-CPU pagesets across two CPUs (moves out of Kernel -> Free & cache).
page_kib=$(( $(getconf PAGESIZE) / 1024 ))
pcp_half=$(( 256 * 1024 / page_kib ))
zoneinfo=$test_tmp/zoneinfo
cat >"$zoneinfo" <<EOF
Node 0, zone   Normal
  pagesets
    cpu: 0
              count:    $pcp_half
    cpu: 1
              count:    $pcp_half
  start_pfn:           1048576
EOF

mock_bin=$test_tmp/bin
mkdir -p "$mock_bin"
cat >"$mock_bin/omarchy-models" <<'EOF'
#!/bin/bash
if [[ $1 == "profile" ]]; then
  printf '%s\n' "${MOCK_PROFILE:-"{}"}"
elif [[ $1 == "memory" ]]; then
  printf '%s\n' "${MOCK_MODELS:-"{}"}"
fi
EOF
cat >"$mock_bin/nvidia-smi" <<'EOF'
#!/bin/bash
echo "${MOCK_NV-2048, 22528}"
EOF
chmod +x "$mock_bin"/*

run_mem() {
  OMARCHY_MEMINFO=${MEMINFO:-$meminfo} \
  OMARCHY_ZONEINFO=${ZONEINFO:-$zoneinfo} \
  OMARCHY_PROC_ROOT=$proc_dir \
  MOCK_PROFILE=${MOCK_PROFILE:-} \
  MOCK_MODELS=${MOCK_MODELS:-} \
  PATH="$mock_bin:$ROOT/bin:/usr/bin:/bin" \
    "$ROOT/bin/omarchy-system-stats-memory" "$@"
}

# Unified Intel GPU: per-CPU pagesets count as Free & cache (not Kernel), Used sorts descending, GPU cap bounds headroom.
out=$(MOCK_PROFILE='{"gpus":[{"vendor":"intel","unified":true,"memory_gib":22.0,"sysfs":""}]}' run_mem)
[[ $out == *"Available for models   21.5 GiB   (GPU cap 22.0 GiB - 0.5 GiB active; 28.0 GiB RAM available)"* ]] || fail "headline: $out"
[[ $out == *"Used                    2.5 GiB   / 32.0 GiB"* ]] || fail "used: $out"
[[ $out == *"  Apps                  1.0 GiB   (claude 1000 MiB)"$'\n'"  Kernel                0.7 GiB   (other 298 MiB, slab 200 MiB, shmem 100 MiB)"$'\n'"  GPU active            0.5 GiB"$'\n'"  Shell                 0.3 GiB   (Hyprland 200 MiB, xdg-desktop-por 100 MiB)"$'\n'"  System                0.0 GiB   (tailscaled 50 MiB)"* ]] || fail "used order: $out"
[[ $out == *"  Free & cache         27.5 GiB"* ]] || fail "free & cache: $out"
[[ $out == *"  Kernel reserve        1.5 GiB"* ]] || fail "reserve: $out"
pass "unified GPU counts per-CPU pagesets as free, sorts Used descending, and caps model headroom"

# Discrete NVIDIA GPU outranks integrated GPU; running models and active swap render.
meminfo_swap=$test_tmp/meminfo-swap
sed 's/SwapFree:.*/SwapFree:        6291456 kB/' "$meminfo" >"$meminfo_swap"
out=$(MEMINFO=$meminfo_swap \
  MOCK_PROFILE='{"gpus":[{"vendor":"intel","unified":true,"memory_gib":22.0,"sysfs":""},{"vendor":"nvidia","unified":false,"memory_gib":24.0,"nvidia_index":"0","sysfs":""}]}' \
  MOCK_MODELS='{"qwen3-32b":18.5}' run_mem)
[[ $out == *"Available for models   22.0 GiB   VRAM (24.0 GiB - 2.0 GiB used; 28.0 GiB RAM available)"* ]] || fail "vram: $out"
[[ $out == *"Running models       18.5 GiB   (qwen3-32b 18.5 GiB)"* ]] || fail "models: $out"
[[ $out == *"Swap used               2.0 GiB   / 8.0 GiB"* ]] || fail "swap: $out"
pass "discrete GPU, running models, and swap render accurately"

# CPU-only fallback and CLI routing.
out=$(OMARCHY_MEMINFO=$meminfo OMARCHY_ZONEINFO=$zoneinfo OMARCHY_PROC_ROOT=$proc_dir MOCK_PROFILE='{"gpus":[]}' \
  PATH="$mock_bin:$ROOT/bin:/usr/bin:/bin" "$ROOT/bin/omarchy" system stats memory)
[[ $out == *"Available for models   28.0 GiB   (27.5 GiB free & cache + 0.5 GiB GPU reclaimable)"* ]] || fail "cpu: $out"
pass "CPU-only fallback and omarchy system stats memory route work"

# zram backing RAM surfaces under Kernel and Swap used, and app-graphical services bucket under Apps.
meminfo_zram=$test_tmp/meminfo-zram
sed -e 's/MemFree:.*/MemFree:        26546176 kB/' \
  -e 's/MemAvailable:.*/MemAvailable:   27594752 kB/' \
  -e 's/SwapFree:.*/SwapFree:        6291456 kB/' "$meminfo" >"$meminfo_zram"
zram_stat=$test_tmp/mm_stat
printf '2147483648 671088640 734003200 0 734003200 0 0 0 0\n' >"$zram_stat"
mkdir -p "$proc_dir/105"
printf 'Name:\tchrome\nRssAnon:\t102400 kB\n' >"$proc_dir/105/status"
printf '0::/user.slice/user-1000.slice/user@1000.service/app.slice/app-graphical.slice/omarchy-browser-prewarm.service\n' >"$proc_dir/105/cgroup"
out=$(MEMINFO=$meminfo_zram OMARCHY_ZRAM_MM_STAT=$zram_stat MOCK_PROFILE='{"gpus":[]}' run_mem)
[[ $out == *"  Apps                  1.1 GiB   (claude 1000 MiB, chrome 100 MiB)"* ]] || fail "prewarm app bucket: $out"
[[ $out == *"  Kernel                1.3 GiB   (zram 700 MiB, slab 200 MiB, other 198 MiB)"* ]] || fail "zram kernel breakdown: $out"
[[ $out == *"Swap used               2.0 GiB   / 8.0 GiB (zram 700 MiB in RAM, 2.9x)"* ]] || fail "zram swap note: $out"
pass "zram RAM footprint and app-graphical services are accounted cleanly"

# Unified GPU whose rounded memory_gib lands just below MemTotal keeps RAM-only output with no false GPU cap note,
# and clamps inflated GPUReclaim to remaining physical RAM.
meminfo_unified=$test_tmp/meminfo-unified
sed 's/MemTotal:.*/MemTotal:       33558528 kB/' "$meminfo" >"$meminfo_unified"
out=$(MEMINFO=$meminfo_unified MOCK_PROFILE='{"gpus":[{"vendor":"nvidia","unified":true,"memory_gib":32.0,"sysfs":""}]}' run_mem)
[[ $out == *"Available for models   28.0 GiB   (27.5 GiB free & cache + 0.5 GiB GPU reclaimable)"* ]] || fail "unified rounded cap: $out"
meminfo_inflated=$test_tmp/meminfo-inflated
sed 's/GPUReclaim:.*/GPUReclaim:     12582912 kB/' "$meminfo_unified" >"$meminfo_inflated"
out=$(MEMINFO=$meminfo_inflated MOCK_PROFILE='{"gpus":[{"vendor":"nvidia","unified":true,"memory_gib":32.0,"sysfs":""}]}' run_mem)
[[ $out == *"Available for models   30.5 GiB   (27.5 GiB free & cache + 3.0 GiB GPU reclaimable)"* ]] || fail "unified inflated reclaim: $out"
pass "unified GPU ignores rounding drift when memory_gib equals MemTotal"

# Unified AMD APU with a small BIOS UMA carveout (4 GiB) counts free VRAM toward RAM-limited model headroom,
# and omits a "+ 0.0 GiB VRAM" note when free VRAM rounds to 0.0 GiB (20 MiB).
amd_small_sysfs=$test_tmp/amd-small
mkdir -p "$amd_small_sysfs"
printf '%d\n' $((4 * 1024 * 1024 * 1024)) >"$amd_small_sysfs/mem_info_vram_total"
printf '%d\n' $((1 * 1024 * 1024 * 1024)) >"$amd_small_sysfs/mem_info_vram_used"
printf '%d\n' 0 >"$amd_small_sysfs/mem_info_gtt_used"
out=$(MOCK_PROFILE="{\"gpus\":[{\"vendor\":\"amd\",\"unified\":true,\"memory_gib\":34.0,\"sysfs\":\"$amd_small_sysfs\"}]}" run_mem)
[[ $out == *"Available for models   31.0 GiB   (RAM limited; 28.0 GiB RAM + 3.0 GiB VRAM; GPU cap 34.0 GiB - 1.0 GiB active)"* ]] || fail "amd small uma: $out"
printf '%d\n' $((4 * 1024 * 1024 * 1024 - 20 * 1024 * 1024)) >"$amd_small_sysfs/mem_info_vram_used"
out=$(MOCK_PROFILE="{\"gpus\":[{\"vendor\":\"amd\",\"unified\":true,\"memory_gib\":34.0,\"sysfs\":\"$amd_small_sysfs\"}]}" run_mem)
[[ $out == *"Available for models   28.0 GiB   (RAM limited; GPU cap 34.0 GiB - 4.0 GiB active)"* ]] || fail "amd tiny free uma: $out"
pass "unified AMD APU includes free carved-out VRAM for small UMA carveouts"

# Unified AMD APU with a large BIOS UMA carveout (96 GiB, GPU cap > MemTotal) still counts free VRAM and caps headroom accurately.
amd_large_sysfs=$test_tmp/amd-large
mkdir -p "$amd_large_sysfs"
printf '%d\n' $((96 * 1024 * 1024 * 1024)) >"$amd_large_sysfs/mem_info_vram_total"
printf '%d\n' $((2 * 1024 * 1024 * 1024)) >"$amd_large_sysfs/mem_info_vram_used"
printf '%d\n' $((1 * 1024 * 1024 * 1024)) >"$amd_large_sysfs/mem_info_gtt_used"
meminfo_uma96=$test_tmp/meminfo-uma96
# 28.0039 GiB MemTotal + 96 GiB UMA rounds to 124.00 GiB in omarchy-models profile.
sed -e 's/MemTotal:.*/MemTotal:       29364224 kB/' \
  -e 's/MemFree:.*/MemFree:        24117248 kB/' \
  -e 's/MemAvailable:.*/MemAvailable:   24645632 kB/' "$meminfo" >"$meminfo_uma96"
out=$(MEMINFO=$meminfo_uma96 MOCK_PROFILE="{\"gpus\":[{\"vendor\":\"amd\",\"unified\":true,\"memory_gib\":116.0,\"sysfs\":\"$amd_large_sysfs\"}]}" run_mem)
[[ $out == *"Available for models   113.0 GiB   (GPU cap 116.0 GiB - 3.0 GiB active; 24.5 GiB RAM + 94.0 GiB VRAM available)"* ]] || fail "amd large uma: $out"
pass "unified AMD APU counts free carved-out VRAM when UMA carveout makes GPU cap exceed MemTotal"

# Unified AMD APU with uncapped GTT (GPU cap == rounded MemTotal + UMA) still includes free VRAM without a false cap note.
printf '%d\n' $((3584 * 1024 * 1024)) >"$amd_large_sysfs/mem_info_gtt_used"
out=$(MEMINFO=$meminfo_uma96 MOCK_PROFILE="{\"gpus\":[{\"vendor\":\"amd\",\"unified\":true,\"memory_gib\":124.0,\"sysfs\":\"$amd_large_sysfs\"}]}" run_mem)
[[ $out == *"Available for models   118.5 GiB   (24.5 GiB RAM + 94.0 GiB VRAM available)"* ]] || fail "amd uncapped uma: $out"
pass "unified AMD APU with uncapped GTT still includes free carved-out VRAM"

# Non-numeric or empty sysfs counters are validated independently without losing valid GTT usage or crediting unknown VRAM.
printf 'unknown\n' >"$amd_large_sysfs/mem_info_gtt_used"
out=$(MEMINFO=$meminfo_uma96 MOCK_PROFILE="{\"gpus\":[{\"vendor\":\"amd\",\"unified\":true,\"memory_gib\":116.0,\"sysfs\":\"$amd_large_sysfs\"}]}" run_mem)
[[ $out == *"Available for models   114.0 GiB   (GPU cap 116.0 GiB - 2.0 GiB active; 24.5 GiB RAM + 94.0 GiB VRAM available)"* ]] || fail "amd malformed gtt: $out"
: >"$amd_small_sysfs/mem_info_vram_used"
printf '%d\n' $((8 * 1024 * 1024 * 1024)) >"$amd_small_sysfs/mem_info_gtt_used"
out=$(MOCK_PROFILE="{\"gpus\":[{\"vendor\":\"amd\",\"unified\":true,\"memory_gib\":34.0,\"sysfs\":\"$amd_small_sysfs\"}]}" run_mem)
[[ $out == *"Available for models   22.0 GiB   (GPU cap 34.0 GiB - 12.0 GiB active; 28.0 GiB RAM available)"* ]] || fail "amd empty vram used: $out"
pass "unified AMD APU validates VRAM and GTT sysfs counters independently"

# Linux task names can contain spaces, punctuation and literal backslashes.
printf 'Name:\tWeb Content\nRssAnon:\t614400 kB\n' >"$proc_dir/100/status"
printf 'Name:\tWeb Worker\nRssAnon:\t409600 kB\n' >"$proc_dir/101/status"
printf 'Name:\tbar|clock\nRssAnon:\t204800 kB\n' >"$proc_dir/102/status"
printf 'Name:\t bar|clock\nRssAnon:\t102400 kB\n' >"$proc_dir/103/status"
printf 'Name:\tC:\\\\tools\nRssAnon:\t51200 kB\n' >"$proc_dir/104/status"
out=$(run_mem)
[[ $out == *'Web Content 600 MiB, Web Worker 400 MiB'* && $out == *'bar|clock 200 MiB,  bar|clock 100 MiB'* && $out == *'C:\tools 50 MiB'* ]] || fail "process names keep their own memory and bucket" "$out"
pass "memory report preserves task names across all three buckets"

profile='{"gpus":[{"vendor":"nvidia","unified":false,"memory_gib":24}]}'
for sample in '2048, N/A' 'N/A, 22528'; do
  out=$(MOCK_PROFILE=$profile MOCK_NV="$sample" run_mem)
  [[ $out == *'Available for models   22.0 GiB'* ]] || fail "use the available NVIDIA reading for $sample" "$out"
done
for sample in "[N/A], [N/A]" ""; do
  out=$(MOCK_PROFILE=$profile MOCK_NV="$sample" run_mem)
  [[ $out == *'Available for models'*unknown* && $out == *'Used '* ]] || fail "unavailable NVIDIA readings keep the RAM report" "$out"
done
pass "memory report handles partial and unavailable NVIDIA readings"
