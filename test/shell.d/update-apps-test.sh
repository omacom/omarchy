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
download)
  printf '%s\n' ${OMARCHY_TEST_PENDING:-}
  exit "${OMARCHY_TEST_DOWNLOAD_STATUS:-0}"
  ;;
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
line() {
  grep -nx -- "$1" "$calls" | cut -d: -f1
}
grep -qx 'pkexec download agents browsers' "$calls" || fail "a run downloads both groups" "$(<"$calls")"
stopped=$(line 'systemctl --user stop omarchy-browser-prewarm.service')
installed=$(line 'pkexec install chromium')
started=$(line 'systemctl --user start omarchy-browser-prewarm.service')
[[ -n $stopped && -n $installed && -n $started ]] && (( stopped < installed && installed < started )) ||
  fail "the hidden browser steps aside for the install and comes back after it" "$(<"$calls")"
grep -q 'install claude-code' "$calls" && fail "an agent is not installed by the run itself" "$(<"$calls")"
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

touch "$ready/claude-code"
if OMARCHY_TEST_PENDING="" OMARCHY_TEST_DOWNLOAD_STATUS=1 run; then
  fail "a download that failed fails the run"
fi
[[ -e $ready/claude-code ]] || fail "a download that failed leaves what was ready alone"
if OMARCHY_TEST_PENDING="chromium" OMARCHY_TEST_DOWNLOAD_STATUS=1 run; then
  fail "a download that failed in part fails the run"
fi
grep -qx 'pkexec install chromium' "$calls" && [[ -e $ready/claude-code ]] || fail "what did download is installed, and nothing else is dropped" "$(<"$calls")"
for status in 75 127; do
  OMARCHY_TEST_PENDING="" OMARCHY_TEST_DOWNLOAD_STATUS=$status run || fail "a busy or refused download has nothing to report"
  [[ -e $ready/claude-code ]] || fail "a busy or refused download leaves what was ready alone"
done
OMARCHY_TEST_PENDING="chromium" OMARCHY_TEST_BROWSER_OPEN=1 run
[[ ! -e $ready/claude-code && -e $ready/chromium ]] || fail "what is no longer pending stops being ready" "$(ls "$ready")"
rm "$ready/chromium"
pass "a failed download fails the run and keeps what was ready"

omarchy-toggle auto-update-browsers-off
OMARCHY_TEST_PENDING="claude-code" run
grep -qx 'pkexec download agents' "$calls" || fail "Browser Updates off downloads agents only" "$(<"$calls")"
touch "$ready/chromium"
OMARCHY_TEST_PENDING="" OMARCHY_TEST_DOWNLOAD_STATUS=1 run || true
grep -q 'install chromium' "$calls" && fail "Browser Updates off installs no browser, even one left ready by a failed run" "$(<"$calls")"
rm "$ready/chromium"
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

# Every agent Install > AI > CLI offers installs its update as it starts, under
# the package that menu installs.
for agent in $(sed -n 's/^\([a-z-]*\)) package=.*/\1/p' "$ROOT/bin/omarchy-install-ai-cli"); do
  package=$(omarchy-install-ai-cli --package "$agent")
  touch "$ready/$package"
  run ready "$agent"
  [[ $(<"$calls") == "pkexec install $package" ]] || fail "$agent installs $package as it starts" "$(<"$calls")"
done
for agent in $(omarchy-update-apps agents); do
  [[ $agent == "pi" ]] || omarchy-install-ai-cli --package "$agent" >/dev/null || fail "$agent is kept current but Install > AI > CLI does not offer it"
done
pass "every agent Install > AI > CLI offers installs its update as it starts"

rm "$OMARCHY_UPDATE_APPS_ROOT/usr/share/polkit-1/actions/org.omarchy.update-apps.policy"
OMARCHY_TEST_PENDING="claude-code" run
[[ ! -s $calls ]] || fail "without the policy nothing runs, since pkexec would ask" "$(<"$calls")"
pass "without its polkit policy nothing runs"
