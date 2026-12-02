#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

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
echo "2048, 22528"
EOF
chmod +x "$mock_bin"/*

run_mem() {
  OMARCHY_MEMINFO=${MEMINFO:-$meminfo} \
  OMARCHY_PROC_ROOT=$proc_dir \
  MOCK_PROFILE=${MOCK_PROFILE:-} \
  MOCK_MODELS=${MOCK_MODELS:-} \
  PATH="$mock_bin:$ROOT/bin:/usr/bin:/bin" \
    "$ROOT/bin/omarchy-system-stats-memory" "$@"
}

# Unified Intel GPU: watermark reserve separated from used, Apps vs Shell split by cgroup, GPU cap bounds model headroom.
out=$(MOCK_PROFILE='{"gpus":[{"vendor":"intel","unified":true,"memory_gib":22.0,"sysfs":""}]}' run_mem)
[[ $out == *"Available for models   21.5 GiB   (GPU cap 22.0 GiB - 0.5 GiB active; 27.5 GiB RAM available)"* ]] || fail "headline: $out"
[[ $out == *"Used                    3.0 GiB   / 32.0 GiB"* ]] || fail "used: $out"
[[ $out == *"  Kernel                1.2 GiB   (other 810 MiB, slab 200 MiB, shmem 100 MiB)"$'\n'"  Apps                  1.0 GiB   (claude 1000 MiB)"$'\n'"  GPU active            0.5 GiB"$'\n'"  Shell                 0.3 GiB   (Hyprland 200 MiB, xdg-desktop-por 100 MiB)"$'\n'"  System                0.0 GiB   (tailscaled 50 MiB)"* ]] || fail "used order: $out"
[[ $out == *"  Kernel reserve        1.5 GiB"* ]] || fail "reserve: $out"
pass "unified GPU separates watermark reserve, sorts Used descending, and caps model headroom"

# Discrete NVIDIA GPU outranks integrated GPU; running models and active swap render.
meminfo_swap=$test_tmp/meminfo-swap
sed 's/SwapFree:.*/SwapFree:        6291456 kB/' "$meminfo" >"$meminfo_swap"
out=$(MEMINFO=$meminfo_swap \
  MOCK_PROFILE='{"gpus":[{"vendor":"intel","unified":true,"memory_gib":22.0,"sysfs":""},{"vendor":"nvidia","unified":false,"memory_gib":24.0,"nvidia_index":"0","sysfs":""}]}' \
  MOCK_MODELS='{"qwen3-32b":18.5}' run_mem)
[[ $out == *"Available for models   22.0 GiB   VRAM (24.0 GiB - 2.0 GiB used; 27.5 GiB RAM available)"* ]] || fail "vram: $out"
[[ $out == *"Running models       18.5 GiB   (qwen3-32b 18.5 GiB)"* ]] || fail "models: $out"
[[ $out == *"Swap used               2.0 GiB   / 8.0 GiB"* ]] || fail "swap: $out"
pass "discrete GPU, running models, and swap render accurately"

# CPU-only fallback and CLI routing.
out=$(OMARCHY_MEMINFO=$meminfo OMARCHY_PROC_ROOT=$proc_dir MOCK_PROFILE='{"gpus":[]}' \
  PATH="$mock_bin:$ROOT/bin:/usr/bin:/bin" "$ROOT/bin/omarchy" system stats memory)
[[ $out == *"Available for models   27.5 GiB   (27.0 GiB MemAvailable + 0.5 GiB GPU reclaimable)"* ]] || fail "cpu: $out"
pass "CPU-only fallback and omarchy system stats memory route work"
