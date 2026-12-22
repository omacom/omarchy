#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Regression tests for shell-scoped QT_QUICK_BACKEND isolation in Util.qml
# while leaving direct omarchy-launch-app overrides untouched (#24117).

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stubs="$test_tmp/stubs"
mkdir -p "$stubs"
stub_login_shell "$stubs"

cat >"$stubs/systemctl" <<'STUB'
#!/bin/bash
if [[ $1 == "--user" && $2 == "show-environment" ]]; then
  printf '%s\n' "${TEST_SESSION_ENV:-}"
  exit 0
fi
exit 1
STUB
chmod +x "$stubs/systemctl"

# Helper: extract childEnvPrefix / childQtQuickBackendPreamble / execArgv from
# Util.qml and execute the resulting argv in a real subprocess with stubbed PATH.
run_util_exec() {
  local shell_qb="$1"
  local child_qb="$2"
  local session_env="$3"
  node - "$ROOT/shell/Commons/Util.qml" "$stubs" "$shell_qb" "$child_qb" "$session_env" <<'JS'
const fs = require("fs");
const { execFileSync } = require("child_process");

const [qmlPath, stubsDir, shellQb, childQb, sessionEnv] = process.argv.slice(2);
const src = fs.readFileSync(qmlPath, "utf8");

function extractFn(name) {
  const start = src.indexOf(`function ${name}(`);
  if (start === -1) throw new Error(`Missing ${name} in Util.qml`);
  let depth = 0, i = src.indexOf("{", start);
  for (; i < src.length; i++) {
    if (src[i] === "{") depth++;
    else if (src[i] === "}") {
      depth--;
      if (depth === 0) return src.slice(start, i + 1);
    }
  }
  throw new Error(`Unclosed ${name}`);
}

const fakeEnv = {};
if (shellQb !== "__UNSET__") fakeEnv.QT_QUICK_BACKEND = shellQb;
if (childQb !== "__UNSET__") fakeEnv.OMARCHY_CHILD_QT_QUICK_BACKEND = childQb;

let capturedArgv = null;
const Quickshell = {
  env: (k) => (Object.prototype.hasOwnProperty.call(fakeEnv, k) ? fakeEnv[k] : ""),
  execDetached: (argv) => { capturedArgv = argv; },
};

const fnSource = [
  extractFn("childEnvPrefix"),
  extractFn("childQtQuickBackendPreamble"),
  extractFn("execArgv"),
  "return { execArgv };"
].join("\n");

const util = new Function("Quickshell", fnSource)(Quickshell);
util.execArgv(["sh", "-c", 'printf "%s|%s" "${QT_QUICK_BACKEND-__UNSET__}" "${OMARCHY_CHILD_QT_QUICK_BACKEND-__UNSET__}"']);

const childEnv = {
  ...process.env,
  PATH: `${stubsDir}:${process.env.PATH}`,
  TEST_SESSION_ENV: sessionEnv,
};
if (shellQb !== "__UNSET__") childEnv.QT_QUICK_BACKEND = shellQb;
else delete childEnv.QT_QUICK_BACKEND;
if (childQb !== "__UNSET__") childEnv.OMARCHY_CHILD_QT_QUICK_BACKEND = childQb;
else delete childEnv.OMARCHY_CHILD_QT_QUICK_BACKEND;

const out = execFileSync(capturedArgv[0], capturedArgv.slice(1), { env: childEnv, encoding: "utf8" });
process.stdout.write(out);
JS
}

# 1. Shell-scoped QT_QUICK_BACKEND=software with no session entry -> unset in child
out=$(run_util_exec "software" "__UNSET__" "WAYLAND_DISPLAY=wayland-1")
[[ $out == "__UNSET__|__UNSET__" ]] ||
  fail "strips shell-scoped QT_QUICK_BACKEND when absent from user session" "$out"

# 2. Shell-scoped QT_QUICK_BACKEND=software with session QT_QUICK_BACKEND=rhi -> restores rhi
out=$(run_util_exec "software" "__UNSET__" $'WAYLAND_DISPLAY=wayland-1\nQT_QUICK_BACKEND=rhi')
[[ $out == "rhi|__UNSET__" ]] ||
  fail "restores exact session QT_QUICK_BACKEND (rhi) instead of leaking shell software value" "$out"

# 3. Session-wide QT_QUICK_BACKEND=software -> preserved
out=$(run_util_exec "software" "__UNSET__" $'WAYLAND_DISPLAY=wayland-1\nQT_QUICK_BACKEND=software')
[[ $out == "software|__UNSET__" ]] ||
  fail "preserves session-wide QT_QUICK_BACKEND=software" "$out"

# 4. Explicit OMARCHY_CHILD_QT_QUICK_BACKEND=rhi -> restored directly and helper var scrubbed
out=$(run_util_exec "software" "rhi" "WAYLAND_DISPLAY=wayland-1")
[[ $out == "rhi|__UNSET__" ]] ||
  fail "restores explicit OMARCHY_CHILD_QT_QUICK_BACKEND and scrubs helper var" "$out"

# 5. Direct omarchy-launch-app launch preserves explicit caller QT_QUICK_BACKEND=software
direct_log="$test_tmp/direct.env"
cat >"$stubs/systemd-run" <<'STUB'
#!/bin/bash
printf '%s' "${QT_QUICK_BACKEND-__UNSET__}" >"$DIRECT_LOG"
STUB
chmod +x "$stubs/systemd-run"

env PATH="$stubs:/usr/bin" XDG_CURRENT_DESKTOP=Hyprland DIRECT_LOG="$direct_log" \
  QT_QUICK_BACKEND=software "$ROOT/bin/omarchy-launch-app" -- /usr/bin/true
[[ $(cat "$direct_log") == "software" ]] ||
  fail "direct omarchy-launch-app preserves explicit caller QT_QUICK_BACKEND" "$(cat "$direct_log")"

pass "Util.qml isolates shell-scoped QT_QUICK_BACKEND and restores session values while leaving direct launches intact"
