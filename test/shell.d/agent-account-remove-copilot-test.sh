#!/bin/bash

set -euo pipefail

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"
copilot_log="$test_tmp/copilot.log"
shell_log="$test_tmp/shell.log"
stdout_log="$test_tmp/stdout.log"
stderr_log="$test_tmp/stderr.log"

cat >"$fake_bin/omarchy-default-agent" <<'EOF'
#!/bin/bash
echo "claude"
EOF

cat >"$fake_bin/copilot" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$COPILOT_LOG"
exit 0
EOF

cat >"$fake_bin/omarchy-shell" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$SHELL_LOG"
exit 0
EOF

cat >"$fake_bin/omarchy-agent-usage-update" <<'EOF'
#!/bin/bash
exit 0
EOF

chmod +x "$fake_bin"/*

fail() {
  echo "FAIL: $1" >&2
  exit 1
}

if PATH="$fake_bin:$PATH" \
  COPILOT_LOG="$copilot_log" \
  SHELL_LOG="$shell_log" \
  bash "$repo_root/bin/omarchy-agent-account-remove" --yes --agent copilot >"$stdout_log" 2>"$stderr_log"; then
  fail "expected omarchy-agent-account-remove --yes --agent copilot to exit non-zero"
fi

[[ ! -e $copilot_log ]] || fail "copilot CLI should not be invoked"
grep -q "open copilot and run /logout" "$stderr_log" || fail "missing manual sign-out guidance on stderr"
[[ ! -s $stdout_log ]] || fail "expected no stdout success message on Copilot removal"
[[ ! -e $shell_log ]] || fail "omarchy-shell should not hide Copilot when sign-out did not happen"

echo "PASS: agent-account-remove-copilot-test.sh"
