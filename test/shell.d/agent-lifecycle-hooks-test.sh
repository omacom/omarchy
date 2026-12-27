#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work_dir=$(mktemp -d)
trap 'rm -rf "$work_dir"' EXIT

mock_bin="$work_dir/bin"
sys_bin="$work_dir/sysbin"
test_home="$work_dir/home"
hook_log="$work_dir/hooks.log"
mkdir -p "$mock_bin" "$sys_bin" "$test_home"

# Isolate PATH from /usr/bin and /bin so an already-installed system codex or
# agy binary never bypasses the fresh-install path.
for cmd in awk basename bash cat chmod cut dirname env find grep head jq ln mkdir mktemp mv pkill realpath rm sed sort tr; do
  if cmd_path=$(command -v "$cmd" 2>/dev/null); then
    ln -s "$cmd_path" "$sys_bin/$cmd"
  fi
done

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
case "$1" in
openai-codex) bin_name=codex ;;
antigravity-cli) bin_name=agy ;;
*) bin_name="$1" ;;
esac
cat >"$OMARCHY_TEST_MOCK_BIN/$bin_name" <<'BIN'
#!/bin/bash
[[ -n ${OMARCHY_TEST_PRIMARY_STATE_FILE:-} ]] && : >"$OMARCHY_TEST_PRIMARY_STATE_FILE"
exit 0
BIN
chmod +x "$OMARCHY_TEST_MOCK_BIN/$bin_name"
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
  if [[ -n ${OMARCHY_TEST_PRIMARY_STATE_FILE:-} ]]; then
    if [[ -f $OMARCHY_TEST_PRIMARY_STATE_FILE ]]; then
      printf '[{"accounts":[{"home":"%s/.codex","signedIn":true}]}]\n' "$HOME"
    else
      printf '[{"accounts":[{"home":"%s/.codex","signedIn":false}]}]\n' "$HOME"
    fi
  else
    printf '[{"accounts":[{"home":"%s/.codex","signedIn":true}]}]\n' "$HOME"
  fi
  ;;
recover)
  if [[ -n ${OMARCHY_TEST_RECOVER_JSON:-} ]]; then
    printf '%s\n' "$OMARCHY_TEST_RECOVER_JSON"
  else
    printf '[]\n'
  fi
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

# Install drop-in hooks that log arguments and exit non-zero to verify
# lifecycle hooks are non-fatal.
for event in agent-install agent-account-add default-agent-set; do
  mkdir -p "$test_home/.config/omarchy/hooks/$event.d"
  cat >"$test_home/.config/omarchy/hooks/$event.d/10-record" <<SH
#!/bin/bash
if [[ "$event" == "agent-install" && "\$1" == "agy" && -f "\$HOME/.gemini/antigravity-cli/settings.json" ]]; then
  printf 'agent-install:agy:settings-ready\n' >>"$hook_log"
fi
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
  PATH="$mock_bin:$ROOT/bin:$sys_bin"
)

# 1. agent-install (codex)
"${run_env[@]}" "$BASH" "$ROOT/bin/omarchy-install-ai-cli" codex >/dev/null
grep -qx 'agent-install:codex' "$hook_log" ||
  fail "omarchy-install-ai-cli emits agent-install hook with agent name" "$(cat "$hook_log" 2>/dev/null || true)"
pass "omarchy-install-ai-cli emits non-fatal agent-install hook"

# 1b. agent-install (agy wrapper fires after settings.json is written)
"${run_env[@]}" "$BASH" "$ROOT/bin/omarchy-install-ai-cli" agy >/dev/null
grep -qx 'agent-install:agy:settings-ready' "$hook_log" ||
  fail "omarchy-install-ai-cli-agy emits agent-install hook after settings.json exists" "$(cat "$hook_log" 2>/dev/null || true)"
pass "omarchy-install-ai-cli-agy emits agent-install hook after settings.json is written"

# 2. agent-account-add (single register)
"${run_env[@]}" "$BASH" "$ROOT/bin/omarchy-agent-account-add" codex Work >/dev/null
expected_home="$test_home/.local/state/omarchy/agents/codex/work"
grep -qx "agent-account-add:codex $expected_home" "$hook_log" ||
  fail "omarchy-agent-account-add emits agent-account-add hook with provider and home" "$(cat "$hook_log" 2>/dev/null || true)"
pass "omarchy-agent-account-add emits non-fatal agent-account-add hook"

# 2b. agent-account-add (recover emits hook for every committed account)
rec1="$test_home/.local/state/omarchy/agents/codex/rec1"
rec2="$test_home/.local/state/omarchy/agents/codex/rec2"
recover_json=$(printf '[{"id":"rec1","label":"Rec1","email":"r1@example.com","home":"%s"},{"id":"rec2","label":"Rec2","email":"r2@example.com","home":"%s"}]' "$rec1" "$rec2")
"${run_env[@]}" OMARCHY_TEST_RECOVER_JSON="$recover_json" "$BASH" "$ROOT/bin/omarchy-agent-account-add" codex >/dev/null
grep -qx "agent-account-add:codex $rec1" "$hook_log" && grep -qx "agent-account-add:codex $rec2" "$hook_log" ||
  fail "omarchy-agent-account-add recover emits agent-account-add hook for every committed account" "$(cat "$hook_log" 2>/dev/null || true)"
pass "omarchy-agent-account-add recover emits agent-account-add hook for all accounts"

# 2c. agent-account-add (first sign-in sets default and emits default-agent-set)
: >"$hook_log"
"${run_env[@]}" OMARCHY_TEST_PRIMARY_STATE_FILE="$work_dir/primary-signed-in" "$BASH" "$ROOT/bin/omarchy-agent-account-add" codex >/dev/null
grep -qx 'default-agent-set:codex' "$hook_log" ||
  fail "omarchy-agent-account-add first sign-in emits default-agent-set hook" "$(cat "$hook_log" 2>/dev/null || true)"
pass "omarchy-agent-account-add first sign-in emits default-agent-set hook"

# 3. default-agent-set
: >"$hook_log"
"${run_env[@]}" "$BASH" "$ROOT/bin/omarchy-default-agent" --select codex >/dev/null
grep -qx 'default-agent-set:codex' "$hook_log" ||
  fail "omarchy-default-agent emits default-agent-set hook with agent name" "$(cat "$hook_log" 2>/dev/null || true)"
pass "omarchy-default-agent emits non-fatal default-agent-set hook"
