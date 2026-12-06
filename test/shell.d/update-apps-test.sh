#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
mock_bin="$test_tmp/bin"
calls="$test_tmp/calls"
ready="$HOME/.local/state/omarchy/app-updates"
mkdir -p "$mock_bin" "$HOME"

# The root half is reached only through pkexec, so the stub stands in for all
# of it: it records the call and answers as the helper would.
export OMARCHY_UPDATE_APPS_ROOT="$test_tmp/root"
mkdir -p "$OMARCHY_UPDATE_APPS_ROOT/usr/bin" "$OMARCHY_UPDATE_APPS_ROOT/usr/share/polkit-1/actions"
cp "$ROOT/bin/omarchy-update-apps" "$OMARCHY_UPDATE_APPS_ROOT/usr/bin/"
cp "$ROOT/default/polkit/org.omarchy.update-apps.policy" "$OMARCHY_UPDATE_APPS_ROOT/usr/share/polkit-1/actions/"

export OMARCHY_TEST_CALLS=$calls
cat >"$mock_bin/pkexec" <<'SH'
#!/bin/bash
[[ $1 == "--disable-internal-agent" && $2 == "$OMARCHY_UPDATE_APPS_ROOT/usr/bin/omarchy-update-apps" ]] || exit 1
shift 2
echo "pkexec $*" >>"$OMARCHY_TEST_CALLS"
case $1 in
download) printf '%s\n' ${OMARCHY_TEST_PENDING:-} ;;
install) exit "${OMARCHY_TEST_INSTALL_STATUS:-0}" ;;
esac
SH
cat >"$mock_bin/omarchy-runs-browser" <<'SH'
#!/bin/bash
[[ -n ${OMARCHY_TEST_BROWSER_OPEN:-} ]]
SH
for command in systemctl omarchy-agent-account-dispatch; do
  printf '#!/bin/bash\necho "%s $*" >>"$OMARCHY_TEST_CALLS"\n' "$command" >"$mock_bin/$command"
done
chmod +x "$mock_bin"/*
export PATH="$mock_bin:$ROOT/bin:$PATH"

run() {
  : >"$calls"
  omarchy-update-apps "$@"
}

OMARCHY_TEST_PENDING="claude-code chromium" run
[[ $(<"$calls") == "omarchy-agent-account-dispatch 
pkexec download agents browsers
systemctl --user stop omarchy-browser-prewarm.service
pkexec install chromium
systemctl --user start omarchy-browser-prewarm.service" ]] || fail "a run downloads both groups and installs a browser with no window open" "$(<"$calls")"
[[ -e $ready/claude-code && ! -e $ready/chromium ]] || fail "an agent waits for its next start and an installed browser is settled" "$(ls "$ready")"
pass "a run downloads both groups and installs a browser with no window open"

OMARCHY_TEST_PENDING="chromium" OMARCHY_TEST_BROWSER_OPEN=1 run
grep -q 'install\|prewarm' "$calls" && fail "a browser with windows open is left alone" "$(<"$calls")"
[[ -e $ready/chromium && ! -e $ready/claude-code ]] || fail "each run starts from what is pending now" "$(ls "$ready")"
pass "a browser with windows open waits, and the hidden one keeps running"

OMARCHY_TEST_PENDING="chromium" OMARCHY_TEST_INSTALL_STATUS=75 run
[[ -e $ready/chromium ]] || fail "a browser still running from its package stays ready"
grep -q 'start omarchy-browser-prewarm' "$calls" || fail "the hidden browser comes back even when the install waited" "$(<"$calls")"
pass "a browser another process still runs from stays ready"

omarchy-toggle auto-update-browsers-off
OMARCHY_TEST_PENDING="claude-code" run
grep -qx 'pkexec download agents' "$calls" || fail "Browser Updates off downloads agents only" "$(<"$calls")"
omarchy-toggle auto-update-agents-off
OMARCHY_TEST_PENDING="claude-code" run
grep -q pkexec "$calls" && fail "both off reaches for nothing" "$(<"$calls")"
[[ ! -e $ready ]] || fail "both off leaves nothing ready"
omarchy-toggle auto-update-browsers-off
OMARCHY_TEST_PENDING="chromium" run
grep -qx 'pkexec download browsers' "$calls" || fail "Agent Updates off downloads browsers only" "$(<"$calls")"
omarchy-toggle auto-update-agents-off
pass "Update > Automatically turns each group off"

mkdir -p "$ready"
touch "$ready/claude-code"
run ready codex
[[ ! -s $calls ]] || fail "an agent with nothing downloaded starts untouched" "$(<"$calls")"
run ready claude
[[ $(<"$calls") == "pkexec install claude-code" && ! -e $ready/claude-code ]] || fail "a starting agent installs its downloaded update" "$(<"$calls")"
touch "$ready/pi-coding-agent"
OMARCHY_TEST_INSTALL_STATUS=75 run ready pi
[[ -e $ready/pi-coding-agent ]] || fail "an agent still running elsewhere stays ready for its next start"
omarchy-toggle auto-update-agents-off
run ready pi
[[ ! -s $calls ]] || fail "Agent Updates off installs nothing at start" "$(<"$calls")"
omarchy-toggle auto-update-agents-off
touch "$ready/claude-code"
OMARCHY_TEST_INSTALL_STATUS=127 run ready claude
[[ -e $ready/claude-code ]] || fail "a start polkit refuses, as over SSH, leaves the update for a local one"
rm "$ready/claude-code"
pass "an agent installs its downloaded update as it starts"

# Started through its dispatcher, an agent asks for its update first, and
# neither the question nor its answer reaches the agent's own output.
printf '#!/bin/bash\necho "pi $*"\n' >"$mock_bin/pi"
chmod +x "$mock_bin/pi"
: >"$calls"
[[ $(omarchy-agent-account-exec pi --version) == "pi --version" ]] || fail "an agent without accounts starts through the dispatcher"
[[ $(<"$calls") == "pkexec install pi-coding-agent" ]] || fail "the dispatcher installs a downloaded update before the agent starts" "$(<"$calls")"
pass "the dispatcher installs a downloaded update before the agent starts"

rm "$OMARCHY_UPDATE_APPS_ROOT/usr/share/polkit-1/actions/org.omarchy.update-apps.policy"
OMARCHY_TEST_PENDING="claude-code" run
[[ ! -s $calls ]] || fail "without the policy nothing runs, since pkexec would ask" "$(<"$calls")"
pass "without its polkit policy nothing runs"

# Every agent Install > AI > CLI offers is kept current, under the same package.
while read -r agent; do
  [[ $agent == "pi" ]] && continue
  grep -q "\[$agent\]=$(omarchy-install-ai-cli --package "$agent")[ )]*" "$ROOT/bin/omarchy-update-apps" || fail "$agent is kept current under its package"
done < <(omarchy-update-apps agents)
for agent in $(sed -n 's/^\([a-z-]*\)) package=.*/\1/p' "$ROOT/bin/omarchy-install-ai-cli"); do
  omarchy-update-apps agents | grep -qx "$agent" || fail "$agent from Install > AI > CLI is kept current"
done
pass "every agent Install > AI > CLI offers is kept current"

# pkexec picks an action by the helper's path and its first argument.
policy="$ROOT/default/polkit/org.omarchy.update-apps.policy"
for verb in download install; do
  grep -q "<annotate key=\"org.freedesktop.policykit.exec.argv1\">$verb</annotate>" "$policy" || fail "the policy has an action for $verb"
done
[[ $(grep -c '<allow_active>yes</allow_active>' "$policy") == 2 && $(grep -c '>no</allow_' "$policy") == 4 ]] || fail "only the active session is allowed, and nobody is asked"
pass "the policy allows the active session and asks nobody else"
