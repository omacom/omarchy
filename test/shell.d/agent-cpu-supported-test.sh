#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

penryn="$test_tmp/cpuinfo-penryn"
ivybridge="$test_tmp/cpuinfo-ivybridge"
haswell="$test_tmp/cpuinfo-haswell"

cat >"$penryn" <<'CPU'
processor	: 0
model name	: Intel(R) Core(TM)2 Duo CPU     L9400  @ 1.86GHz
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx lm constant_tsc arch_perfmon pebs bts rep_good nopl cpuid aperfmperf pni dtes64 monitor ds_cpl vmx smx est tm2 ssse3 cx16 xtpr pdcm sse4_1 xsave lahf_lm pti tpr_shadow vnmi flexpriority vpid dtherm ida
CPU

cat >"$ivybridge" <<'CPU'
processor	: 0
model name	: Intel(R) Core(TM) i5-3210M CPU @ 2.50GHz
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx rdtscp lm constant_tsc arch_perfmon pebs bts rep_good nopl xtopology nonstop_tsc cpuid pni pclmulqdq dtes64 monitor ds_cpl vmx est tm2 ssse3 cx16 xtpr pdcm pcid sse4_1 sse4_2 x2apic popcnt tsc_deadline_timer aes xsave avx f16c rdrand lahf_lm
CPU

cat >"$haswell" <<'CPU'
processor	: 0
model name	: Intel(R) Core(TM) i7-4770 CPU @ 3.40GHz
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx pdpe1gb rdtscp lm constant_tsc avx f16c rdrand sse4_1 sse4_2 popcnt avx2 bmi1 bmi2
CPU

bun_agents=(pi local claude opencode omp kilo freebuff amp ori)

# 1. Pre-SSE4.2 x86_64 (Core 2 Duo Penryn) rejects all Bun-packaged agents but allows non-Bun agents.
for agent in "${bun_agents[@]}"; do
  err=$(OMARCHY_CPU_ARCH=x86_64 OMARCHY_CPUINFO_PATH="$penryn" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" 2>&1) &&
    fail "Penryn must reject $agent"
  [[ $err == *"SSE4.2 and POPCNT"* ]] || fail "Penryn error for $agent should mention SSE4.2 and POPCNT" "$err"
done
for agent in codex copilot openclaw; do
  OMARCHY_CPU_ARCH=x86_64 OMARCHY_CPUINFO_PATH="$penryn" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" ||
    fail "Penryn must allow non-Bun agent $agent"
done
pass "Penryn (SSE4.1 only) rejects all Bun agents and allows non-Bun agents"

# 2. Nehalem-Ivy Bridge (SSE4.2 + POPCNT, no AVX2) allows all Bun baseline agents.
for agent in "${bun_agents[@]}"; do
  OMARCHY_CPU_ARCH=x86_64 OMARCHY_CPUINFO_PATH="$ivybridge" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" ||
    fail "Ivy Bridge (SSE4.2 + POPCNT) must allow $agent"
done
pass "Ivy Bridge (SSE4.2 + POPCNT, no AVX2) allows all Bun agents"

# 3. Haswell+ (AVX2 + SSE4.2 + POPCNT) allows all agents.
for agent in "${bun_agents[@]}" codex copilot; do
  OMARCHY_CPU_ARCH=x86_64 OMARCHY_CPUINFO_PATH="$haswell" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" ||
    fail "Haswell+ must allow $agent"
done
pass "Haswell+ allows all agents"

# 4. Non-x86_64 (aarch64) is never gated by x86 CPU flags.
for agent in "${bun_agents[@]}"; do
  OMARCHY_CPU_ARCH=aarch64 OMARCHY_CPUINFO_PATH="$penryn" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" ||
    fail "aarch64 must allow $agent"
done
pass "aarch64 skips x86 flag checks"

# 5. End-to-end: omarchy-install-ai-cli, omarchy-default-agent, and omarchy-agent fail cleanly
#    on Penryn before invoking pacman or spawning a floating terminal.
mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
mkdir -p "$mock_bin" "$test_home"
pkg_log="$test_tmp/pkg.log"
term_log="$test_tmp/term.log"
cat >"$mock_bin/omarchy-pkg-add-curated" <<'SH'
#!/bin/bash
echo "$@" >>"$OMARCHY_TEST_PKG_LOG"
SH
cat >"$mock_bin/omarchy-launch-floating-terminal-with-presentation" <<'SH'
#!/bin/bash
echo "$@" >>"$OMARCHY_TEST_TERM_LOG"
SH
cat >"$mock_bin/omarchy-agent-launcher" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/omarchy-agent-account-dispatch" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/omarchy-agent-instructions" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$mock_bin"/*

run_penryn() {
  HOME="$test_home" OMARCHY_PATH="$ROOT" \
    OMARCHY_CPU_ARCH=x86_64 OMARCHY_CPUINFO_PATH="$penryn" \
    OMARCHY_TEST_PKG_LOG="$pkg_log" OMARCHY_TEST_TERM_LOG="$term_log" \
    PATH="$mock_bin:$ROOT/bin:/usr/bin:/bin" "$@"
}

err=$(run_penryn "$ROOT/bin/omarchy-install-ai-cli" claude 2>&1) &&
  fail "omarchy-install-ai-cli claude must fail on Penryn"
[[ $err == *"SSE4.2 and POPCNT"* ]] || fail "omarchy-install-ai-cli claude error mismatch" "$err"
[[ ! -s $pkg_log ]] || fail "omarchy-install-ai-cli must not call omarchy-pkg-add-curated on unsupported CPU"

err=$(run_penryn "$ROOT/bin/omarchy-default-agent" --select claude 2>&1) &&
  fail "omarchy-default-agent --select claude must fail on Penryn"
[[ $err == *"SSE4.2 and POPCNT"* ]] || fail "omarchy-default-agent --select claude error mismatch" "$err"
[[ ! -s $term_log ]] || fail "omarchy-default-agent must not open floating terminal on unsupported CPU"

err=$(run_penryn "$ROOT/bin/omarchy-agent" --agent opencode 2>&1) &&
  fail "omarchy-agent --agent opencode must fail on Penryn"
[[ $err == *"SSE4.2 and POPCNT"* ]] || fail "omarchy-agent --agent opencode error mismatch" "$err"
[[ ! -s $term_log ]] || fail "omarchy-agent must not open floating terminal on unsupported CPU"
pass "install-ai-cli, default-agent, and agent fail cleanly on Penryn without installing"

# 6. User-installed binaries outside /usr/bin (e.g. Node-based claude or pi in ~/.local/bin)
#    continue to work on pre-SSE4.2 CPUs.
user_bin="$test_home/.local/bin"
mkdir -p "$user_bin"
printf '#!/bin/bash\nexit 0\n' >"$user_bin/claude"
printf '#!/bin/bash\nexit 0\n' >"$user_bin/pi"
chmod +x "$user_bin/claude" "$user_bin/pi"

run_penryn_user() {
  HOME="$test_home" OMARCHY_PATH="$ROOT" \
    OMARCHY_CPU_ARCH=x86_64 OMARCHY_CPUINFO_PATH="$penryn" \
    OMARCHY_TEST_PKG_LOG="$pkg_log" OMARCHY_TEST_TERM_LOG="$term_log" \
    PATH="$user_bin:$mock_bin:$ROOT/bin:/usr/bin:/bin" "$@"
}

run_penryn_user "$ROOT/bin/omarchy-install-ai-cli" --check claude ||
  fail "user-installed claude in ~/.local/bin must pass --check on Penryn"
run_penryn_user "$ROOT/bin/omarchy-default-agent" --installed pi ||
  fail "user-installed pi in ~/.local/bin must pass --installed on Penryn"
run_penryn_user "$ROOT/bin/omarchy-default-agent" --select claude ||
  fail "user-installed claude in ~/.local/bin must pass --select on Penryn"
run_penryn_user "$ROOT/bin/omarchy-default-agent" --select pi ||
  fail "user-installed pi in ~/.local/bin must pass --select on Penryn"
run_penryn_user "$ROOT/bin/omarchy-agent" --check --agent claude ||
  fail "user-installed claude in ~/.local/bin must pass omarchy-agent --check on Penryn"
pass "user-installed binaries outside /usr/bin are allowed on pre-SSE4.2 CPUs"
