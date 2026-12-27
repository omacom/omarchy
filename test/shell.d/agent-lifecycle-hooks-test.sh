#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work_dir=$(mktemp -d)
trap 'rm -rf "$work_dir"' EXIT

mock_bin="$work_dir/bin"
test_home="$work_dir/home"
hook_log="$work_dir/hooks.log"
mkdir -p "$mock_bin" "$test_home"

# --- shared stubs ------------------------------------------------------------

cat >"$mock_bin/omarchy-agent-cpu-supported" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-agent-account-dispatch" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-agent-integrate-herdr" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-agent-launcher" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-agent-instructions" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-pkg-add-curated" <<'SH'
#!/bin/bash
cat >"$OMARCHY_TEST_MOCK_BIN/codex" <<'BIN'
#!/bin/bash
exit 0
BIN
chmod +x "$OMARCHY_TEST_MOCK_BIN/codex"
SH

cat >"$mock_bin/omarchy-agent-usage-update" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-i18n" <<'SH'
#!/bin/bash
printf '%s\n' "$*"
SH

cat >"$mock_bin/omarchy-launch-browser" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-agent-account-state" <<'SH'
#!/bin/bash
case "$1" in
list)
  printf '[{"accounts":[{"home":"%s/.codex","signedIn":true}]}]\n' "$HOME"
  ;;
recover)
  printf '[]\n'
  ;;
begin)
  dir="$HOME/.local/state/omarchy/agents/codex/.pending/login-test"
  mkdir -p "$dir"
  printf '%s\n' "$dir"
  ;;
register)
  added="$HOME/.local/state/omarchy/agents/codex/work"
  mkdir -p "$added"
  printf '{"id":"work","label":"Work","email":"work@example.com","home":"%s"}\n' "$added"
  ;;
use)
  printf '{"seated":false}\n'
  ;;
*)
  exit 1
  ;;
esac
SH

chmod +x "$mock_bin"/*
ln -s "$(command -v jq)" "$mock_bin/jq"

# Install drop-in hooks that log arguments and exit non-zero to verify
# lifecycle hooks are non-fatal.
for event in agent-install agent-account-add default-agent-set; do
  mkdir -p "$test_home/.config/omarchy/hooks/$event.d"
  cat >"$test_home/.config/omarchy/hooks/$event.d/10-record" <<SH
#!/bin/bash
printf '%s:%s\n' "$event" "\$*" >>"$hook_log"
exit 1
SH
  chmod +x "$test_home/.config/omarchy/hooks/$event.d/10-record"
done

run_env=(
  env
  HOME="$test_home"
  OMARCHY_PATH="$ROOT"
  OMARCHY_TEST_MOCK_BIN="$mock_bin"
  PATH="$mock_bin:$ROOT/bin:/usr/bin:/bin"
)

# 1. agent-install
"${run_env[@]}" "$BASH" "$ROOT/bin/omarchy-install-ai-cli" codex >/dev/null
grep -qx 'agent-install:codex' "$hook_log" ||
  fail "omarchy-install-ai-cli emits agent-install hook with agent name" "$(cat "$hook_log" 2>/dev/null || true)"
pass "omarchy-install-ai-cli emits non-fatal agent-install hook"

# 2. agent-account-add
"${run_env[@]}" "$BASH" "$ROOT/bin/omarchy-agent-account-add" codex Work >/dev/null
expected_home="$test_home/.local/state/omarchy/agents/codex/work"
grep -qx "agent-account-add:codex $expected_home" "$hook_log" ||
  fail "omarchy-agent-account-add emits agent-account-add hook with provider and home" "$(cat "$hook_log" 2>/dev/null || true)"
pass "omarchy-agent-account-add emits non-fatal agent-account-add hook"

# 3. default-agent-set
"${run_env[@]}" "$BASH" "$ROOT/bin/omarchy-default-agent" --select codex >/dev/null
grep -qx 'default-agent-set:codex' "$hook_log" ||
  fail "omarchy-default-agent emits default-agent-set hook with agent name" "$(cat "$hook_log" 2>/dev/null || true)"
pass "omarchy-default-agent emits non-fatal default-agent-set hook"
