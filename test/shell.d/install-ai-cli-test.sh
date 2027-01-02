#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# The CPU gate reads the host CPU unless given a fixture. Pin one with SSE4.2
# and POPCNT but no AVX2, so these cases hold on any architecture.
cpuinfo="$test_tmp/cpuinfo"
printf 'flags\t\t: sse sse2 sse3 ssse3 sse4_1 sse4_2 cx16 popcnt lahf_lm pni avx f16c bmi1 abm xsave\n' >"$cpuinfo"
export OMARCHY_CPUINFO_PATH="$cpuinfo"

mock_bin="$test_tmp/bin"
fake_bin="$test_tmp/fake"
mkdir -p "$mock_bin" "$fake_bin" "$test_tmp/home"

# A real curated-add would touch the package manager. It is where an install
# ends, so logging its call proves what the gate let through; exit 1 stops the
# real installer there, which is all the gate cases need.
cat >"$mock_bin/omarchy-pkg-add-curated" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$CURATED_LOG"
exit 1
SH

# The package being present is the real installer's installed branch's check;
# answer "missing" so the branch is deterministic. The dispatcher is what that
# branch runs next; a no-op keeps the installed case hermetic.
cat >"$mock_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$mock_bin/omarchy-agent-account-dispatch" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$NOTIFY_LOG"
SH
chmod +x "$mock_bin"/*

# installed() pipes type -P through grep, which the hermetic PATH below omits;
# provide grep so the --check silence assertion holds. After the chmod above,
# so the glob does not try to chmod the real /usr/bin/grep it points at.
ln -s "$(command -v grep)" "$mock_bin/grep"
# omarchy-agent-cpu-supported asks omarchy-hw-x86 (uname) and reads the CPU
# flags with awk; the hermetic PATH omits them too. uname answers x86_64 so the
# test does not depend on the machine running it.
printf '#!/bin/bash\necho x86_64\n' >"$mock_bin/uname"
chmod +x "$mock_bin/uname"
ln -s "$(command -v awk)" "$mock_bin/awk"

export HOME="$test_tmp/home"
# installed() runs type -P, and a claude/codex on this machine would take the
# already-installed branch before the gate ever runs. The hermetic PATH goes
# only on the installer calls below, so the test's own commands keep the host
# PATH.
restricted_path="$mock_bin:$fake_bin:$ROOT/bin"
export CURATED_LOG="$test_tmp/curated"
export NOTIFY_LOG="$test_tmp/notify"

cli="$ROOT/bin/omarchy-install-ai-cli"
pre_sse42="sse sse2 sse3 sse4_1 ssse3 cx16 lahf_lm pni avx f16c bmi1 abm xsave"
printf 'flags\t\t: %s\n' "$pre_sse42" >"$test_tmp/cpuinfo-pre-sse42"

: >"$CURATED_LOG"
PATH="$restricted_path" "$cli" claude >"$test_tmp/out" 2>"$test_tmp/err" || true
grep -qx "claude-code" "$CURATED_LOG" ||
  fail "claude installs on an Ivy Bridge CPU without AVX2"
[[ ! -s $test_tmp/err ]] || fail "an allowed install says nothing" "$(<"$test_tmp/err")"
pass "claude installs on an Ivy Bridge CPU without AVX2"

: >"$CURATED_LOG"
PATH="$restricted_path" "$cli" codex >/dev/null 2>&1 || true
grep -qx "openai-codex" "$CURATED_LOG" ||
  fail "the gate does not block other agents"
pass "the gate does not block other agents"

: >"$CURATED_LOG"
: >"$NOTIFY_LOG"
if PATH="$restricted_path" OMARCHY_CPUINFO_PATH="$test_tmp/cpuinfo-pre-sse42" "$cli" claude >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a CPU without SSE4.2/POPCNT rejects claude"
fi
grep -F "SSE4.2 and POPCNT" "$test_tmp/err" >/dev/null ||
  fail "the SSE4.2 rejection names the reason"
grep -F "Cannot run claude on this CPU" "$NOTIFY_LOG" >/dev/null ||
  fail "a hidden install refusal sends a notification"
[[ ! -s $CURATED_LOG ]] || fail "a rejected install never reaches the package manager"
pass "a CPU without SSE4.2/POPCNT rejects claude and notifies when stderr is hidden"

# --check and --package only answer, with no gate warning even on a CPU the
# install gate would refuse.
if PATH="$restricted_path" "$cli" --check claude >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "--check exits 1 for a missing agent"
fi
[[ ! -s $test_tmp/out && ! -s $test_tmp/err ]] || fail "--check stays silent"
out=$(PATH="$restricted_path" "$cli" --package claude)
[[ $out == "claude-code" ]] || fail "--package names the package"
pass "--check and --package stay side-effect free"

# An existing CLI, for example a baseline build the user placed themselves,
# takes the installed branch before the gate and keeps working.
printf '#!/bin/bash\nexit 0\n' >"$fake_bin/claude"
chmod +x "$fake_bin/claude"
if ! PATH="$fake_bin:$mock_bin:$ROOT/bin" "$cli" claude >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "an installed agent is not blocked by the gate"
fi
[[ ! -s $test_tmp/err ]] || fail "an installed agent reinstall says nothing"
pass "an installed agent is not blocked by the gate"
