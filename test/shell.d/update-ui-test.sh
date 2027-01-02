#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command tmux
require_command script
require_command gum
require_command jq

session="$ROOT/bin/omarchy-update-session"
test_tmp=$(mktemp -d)

# Update sessions detach from their caller, so find what is left of them by the
# scratch directory in their environment. KILL also ends a stopped tmux server.
cleanup() {
  local environ pids
  for _ in {1..20}; do
    pids=()
    while IFS= read -r environ; do
      environ=${environ#/proc/}
      pids+=("${environ%/environ}")
    done < <(grep -lsF "$test_tmp" /proc/[0-9]*/environ)
    ((${#pids[@]})) || break
    kill -KILL "${pids[@]}" 2>/dev/null || true
    sleep 0.05
  done
  rm -rf "$test_tmp"
}
trap cleanup EXIT

# Nothing here may reach the real system: no user units, no root, no reboot.
export OMARCHY_UPDATE_NO_SYSTEMD=1
export OMARCHY_SYSTEM_STATE_DIR="$test_tmp/system"
export OMARCHY_HOOK_BIN_DIR="$ROOT/bin"
export XDG_RUNTIME_DIR="$test_tmp/run" XDG_CACHE_HOME="$test_tmp/cache" XDG_STATE_HOME="$test_tmp/state"
export STUB_LOG="$test_tmp/stub-calls"
mkdir -m 700 "$XDG_RUNTIME_DIR" "$XDG_CACHE_HOME" "$XDG_STATE_HOME"
stub_bin="$test_tmp/bin"
mkdir "$stub_bin"

# Writes an executable from stdin.
stub() {
  { printf '#!/bin/bash\n'; cat; } >"$1"
  chmod +x "$1"
}

for name in sudo systemd-run systemctl pacman checkupdates omarchy-system omarchy-shell \
  omarchy-launch-app omarchy-launch-floating-terminal-with-presentation \
  omarchy-notification-send omarchy-notification-dismiss omarchy-restart-shell; do
  stub "$stub_bin/$name" <<'STUB'
printf '%s %s\n' "${0##*/}" "$*" >>"$STUB_LOG"
if [[ ${0##*/} == omarchy-system && $1 == reboot ]]; then
  flock -n "$XDG_RUNTIME_DIR/omarchy-update.lock" true
  echo "reboot lock status $?" >>"$STUB_LOG"
fi
exit 1
STUB
done
export PATH="$stub_bin:$ROOT/bin:$PATH"

# 1. The panel's pure logic (UpdateModel.js)
run_node_test <<'JS'
const Model = requireFromRoot('shell/plugins/services/system-update/UpdateModel.js')

assertEqual(Model.STAGES.length, 5, 'five human-readable update stages')
assertEqual(Model.stripAnsi('\x1b[32m==> Update\x1b[0m\x1b]0;title\x07'), '==> Update', 'stripAnsi removes CSI and OSC sequences')

const parsed = Model.parseTranscriptLines(
  '\x1b[32m==> Update system packages\x1b[0m\n' +
  'downloading 10%\rdownloading 50%\r(12/18) upgrading linux\n' +
  'warning: something minor\n' +
  'error: failed to commit transaction\n',
  100
)
assertEqual(parsed.length, 4, 'parseTranscriptLines preserves logical lines and collapses CR')
assertEqual(parsed[0].text, '==> Update system packages', 'heading text cleaned')
assertEqual(parsed[0].kind, 'heading', 'heading classified')
assertEqual(parsed[1].text, '(12/18) upgrading linux', 'carriage return progress collapsed to final segment')
assertEqual(parsed[1].kind, 'step', 'pacman step classified')
assertEqual(parsed[2].kind, 'warning', 'warning classified')
assertEqual(parsed[3].kind, 'error', 'error classified')
assertDeepEqual(
  Model.parseTranscriptLines('core 10%\rcore 100%\r\nerror: no space left\r\n', 100).map(line => line.text),
  ['core 100%', 'error: no space left'],
  'the console shows a progress bar and the error after it as two lines'
)

const now = 1000
const full = { fast: false, packageCount: 0, packages: [], diskOk: true }
const pending = { ...full, packageCount: 2, packages: [{ name: 'linux' }, { name: 'mesa' }] }
const complete = { status: 'complete', warnings: [], rebootReasons: [] }
const screens = [
  ['checking', { runState: null, inspect: null, inspecting: true }, 'while the first check runs'],
  ['checking', { runState: null, inspect: { ...full, fast: true }, inspecting: true }, 'while the package check runs behind the fast one'],
  ['check_error', { runState: null, inspect: { ...full, checkError: true }, inspecting: false }, 'when the check failed'],
  ['check_error', { runState: null, inspect: { ...full, fast: true }, inspecting: false }, 'when only the fast check came back'],
  ['check_error', { runState: null, inspect: null, inspecting: false }, 'when no check came back'],
  ['uptodate', { runState: null, inspect: { ...full, aurInstalled: 4 }, inspecting: false }, 'with AUR packages merely installed'],
  ['ready', { runState: null, inspect: pending, inspecting: false }, 'with packages pending'],
  ['ready', { runState: null, inspect: { ...pending, checkError: true }, inspecting: true }, 'with known updates, whatever else the check does'],
  ['blocked', { runState: null, inspect: { ...pending, diskOk: false }, inspecting: false }, 'without the disk space'],
  ['running', { runState: { status: 'running' }, inspect: { ...pending, diskOk: false }, inspecting: true }, 'during a run, ahead of any check'],
  ['running', { runState: { status: 'running', initramfsWarning: true } }, 'during a run that has already warned'],
  ['attention', { runState: { status: 'needs_input', attention: 'conflict' } }, 'while a question waits'],
  ['external', { runState: { status: 'running', externalCli: true } }, 'for an update in a terminal'],
  ['failed', { runState: { status: 'failed' } }, 'after a failed run'],
  ['unsafe', { runState: { status: 'failed', bootUnverified: true } }, 'when the boot files were not verified'],
  ['unsafe', { runState: { ...complete, initramfsWarning: true, rebootReasons: ['kernel'] } }, 'on an initramfs warning, ahead of a reboot'],
  ['reboot', { runState: { ...complete, rebootReasons: ['kernel'], warnings: ['aur'] } }, 'when a reboot is due, ahead of warnings'],
  ['warnings', { runState: { ...complete, warnings: ['migrations'] } }, 'after a run with warnings'],
  ['done', { runState: complete }, 'after a clean run']
]
for (const [mode, inputs, when] of screens) {
  assertEqual(Model.deriveScreenMode(inputs), mode, `the panel shows "${mode}" ${when}`)
}
assertDeepEqual(
  [...new Set(screens.map(screen => screen[0]))].filter(Model.shouldAcknowledgeOnClose),
  ['done'],
  'closing the panel dismisses only a clean finish'
)

const active = { status: 'running', updatedAt: now }
assertEqual(Model.isRunStale(active, now + 20), false, 'a run is not stale within 20s of its last heartbeat')
assertEqual(Model.isRunStale(active, now + 21), true, 'a run that stopped publishing goes stale')
assertEqual(Model.isRunStale({ ...active, status: 'needs_input' }, now + 21), true, 'a run waiting on an answer can go stale too')
assertEqual(Model.isRunStale({ ...active, externalCli: true }, now + 999), false, 'a terminal update has no heartbeat to go stale')
assertEqual(Model.isRunStale({ ...active, status: 'complete' }, now + 999), false, 'a finished run is never stale')
assertEqual(Model.isRunStale(null, now), false, 'no run is never stale')

const fast = { fast: true, packageCount: 0, packages: [], diskOk: false, diskFreeBytes: 5 }
const merged = Model.mergeFastInspect({ ...pending, diskFreeBytes: 99 }, fast)
assertEqual(merged.packageCount, 2, 'a fast check keeps the package list of a full one')
assertEqual(merged.fast, false, 'a full check stays full after a fast one')
assertEqual(merged.diskOk === false && merged.diskFreeBytes === 5, true, 'a fast check brings the newer disk reading')
assertEqual(pending.diskOk, true, 'merging leaves the earlier check alone')
assertEqual(Model.mergeFastInspect(null, fast), fast, 'a fast check stands in until a full one is back')
assertEqual(Model.mergeFastInspect({ ...fast, diskOk: true }, fast), fast, 'a newer fast check replaces an older one')

const bar = (run, available = false) => Model.deriveBarStatus(available, run)
assertEqual(bar(null), 'none', 'bar hidden when idle and no updates')
assertEqual(bar(null, true), 'available', 'bar shows available when updates exist')
assertEqual(bar({ status: 'running' }), 'running', 'bar stays visible while running even after clear()')
assertEqual(bar({ status: 'running', externalCli: true }), 'running', 'bar shows an update running in a terminal')
assertEqual(bar({ status: 'needs_input', attention: 'conflict' }), 'attention', 'bar shows attention on conflict')
assertEqual(bar({ ...complete, rebootReasons: ['kernel'] }), 'reboot', 'bar shows reboot when safe and reboot needed')
assertEqual(bar({ ...complete, rebootReasons: ['kernel'], initramfsWarning: true }), 'failed', 'initramfs warning overrides reboot state')
assertEqual(bar({ status: 'failed', bootUnverified: true }), 'failed', 'bar shows unverified boot files as a failure')
assertEqual(bar({ ...complete, warnings: ['aur'] }), 'warnings', 'bar shows warnings for non-fatal issues')
assertEqual(bar({ ...complete, warnings: ['migrations'] }), 'warnings', 'bar shows migrations left pending')
assertEqual(bar({ status: 'failed' }), 'failed', 'bar shows failed on failure')
assertEqual(bar(complete), 'none', 'bar hidden after a clean run')
assertEqual(bar(complete, true), 'available', 'bar shows updates found since a clean run')

const key = name => name
assertDeepEqual(Model.warningMeta('migrations', key), { label: 'update.warnMigrations', cmd: '' }, 'pending migrations have their own warning')
assertDeepEqual(Model.warningMeta('mise', key), { label: 'update.warnMise', cmd: 'omarchy update mise' }, 'a failed tool update offers its retry')
assertDeepEqual(Model.warningMeta('brand-new', key), { label: 'update.barWarnings', cmd: '' }, 'an unknown warning still has a label')

assertEqual(Model.stageGlyph('running', 3, true), '\u25cf', 'reduceMotion uses static glyph')
assert(Model.stageGlyph('running', 0, false) !== Model.stageGlyph('running', 1, false), 'animated spinner advances frames')
assertEqual(Model.formatDuration(45), '45s', 'seconds formatting')
assertEqual(Model.formatDuration(84), '1m 24s', 'minute+second formatting')
assertEqual(
  Model.formatDuration(84, (k, f) => k === 'update.durationMinutesSeconds' ? '%1分 %2秒' : f, n => `[${n}]`),
  '[1]分 [24]秒',
  'duration formatting uses i18n catalog and formatNumber'
)
assertEqual(Model.formatGiB(10 * 1024 * 1024 * 1024), '10.0', 'GiB formatting')
assertEqual(Model.formatGiB(10 * 1024 * 1024 * 1024, (v, d) => v.toFixed(d).replace('.', ',')), '10,0', 'GiB formatting uses locale formatter when provided')

const widths = Model.computePackageColumnWidths([
  { name: 'linux', old: '6.17.1', new: '6.17.2' },
  { name: 'quickshell-git', old: '0.2.0-4', new: '0.2.1-1' }
])
const row = Model.formatPackageRow({ name: 'linux', old: '6.17.1', new: '6.17.2' }, widths.name, widths.old)
assert(row.includes('linux') && row.includes('6.17.1') && row.includes('6.17.2'), 'package row formats aligned columns')

const conflictDemo = Model.buildDemoScenario('conflict', now)
assertEqual(conflictDemo.runState.prompt.kind, 'confirm', 'conflict demo exposes structured confirm prompt')
const afterReply = Model.applyDemoPromptReply(conflictDemo.runState, conflictDemo.transcriptLines, 'y')
assertEqual(afterReply.runState.status, 'running', 'demo reply resumes running status')
assertEqual(afterReply.runState.prompt, null, 'demo reply clears active prompt')
assertEqual(Model.buildDemoScenario('provider', now).runState.prompt.options.length, 3, 'provider demo includes 3 provider choices')
assertEqual(Model.buildDemoScenario('migration-prompt', now).runState.prompt.kind, 'gum_confirm', 'migration-prompt demo exposes gum_confirm prompt')
JS

# 2. Session state outside a run
"$session" ui-state shown console paused
ui_json=$(<"$XDG_RUNTIME_DIR/omarchy-update/ui-state.json")
[[ $(jq -c '[.shown, .view, .followTail]' <<<"$ui_json") == '[true,"console",false]' ]] ||
  fail "ui-state keeps what the panel had open" "$ui_json"
[[ $(stat -c %a "$XDG_RUNTIME_DIR/omarchy-update" "$XDG_RUNTIME_DIR/omarchy-update/ui-state.json" | xargs) == "700 600" ]] ||
  fail "session state is private to the user"
"$session" clear
[[ ! -e $XDG_RUNTIME_DIR/omarchy-update/ui-state.json ]] || fail "clear forgets the panel's saved view"
pass "omarchy-update-session keeps the panel's view privately until it is cleared"

mkdir -m 700 "$test_tmp/link" "$test_tmp/elsewhere"
ln -s "$test_tmp/elsewhere" "$test_tmp/link/omarchy-update"
if XDG_RUNTIME_DIR="$test_tmp/link" "$session" status >/dev/null 2>&1; then
  fail "a symlinked session directory is refused"
fi
[[ -z $(ls -A "$test_tmp/elsewhere") ]] || fail "nothing is written through a symlinked session directory"
pass "omarchy-update-session refuses a symlinked session directory"

# An update in a terminal holds the lock and nothing else.
exec 9>"$XDG_RUNTIME_DIR/omarchy-update.lock"
flock -n 9
printf '%s\n' "$$" >&9
for _ in 1 2; do
  status_json=$("$session" status 9>&-)
done
[[ $(jq -c '[.status, .externalCli, .attached, .canAttach, .attention, .phase, .transcriptPath, .transcriptTailPath]' <<<"$status_json") == '["running",true,true,false,"none","","/tmp/omarchy-update.log",""]' ]] ||
  fail "a terminal update is published read-only and watches /tmp/omarchy-update.log live" "$status_json"
[[ $(jq -c '[.stages[].status] | unique' <<<"$status_json") == '["pending"]' ]] ||
  fail "a terminal update claims no progress it cannot see" "$status_json"
[[ $(jq -r .runId "$XDG_RUNTIME_DIR/omarchy-update/current.json") == "cli-$$" ]] || fail "a terminal update is published for the shell"
[[ $("$session" start 9>&- | jq -r .status) == "external_running" ]] || fail "start leaves a terminal update alone"
if unshare -Urpf --mount-proc true 2>/dev/null; then
  nested=$(unshare -Urpf --mount-proc "$session" status 9>&-)
  [[ $(jq -r .externalCli <<<"$nested") == "true" ]] || fail "a nested procfs hid the terminal update" "$nested"
  pass "a terminal update stays visible inside a PID namespace"
else
  skip "PID namespaces unavailable"
fi
exec 9>&-
[[ $("$session" status | jq -r .status) == "idle" && ! -e $XDG_RUNTIME_DIR/omarchy-update/current.json ]] ||
  fail "a finished terminal update is cleared"
pass "omarchy-update-session publishes a terminal update while it holds the lock, and clears it after"

# omarchy-update-available uses checkupdates' default database, often at once.
inspect_bin="$test_tmp/inspect-bin"
mkdir -p "$inspect_bin" "$test_tmp/no-checkout"
stub "$inspect_bin/checkupdates" <<'STUB'
printf '%s\n' "${CHECKUPDATES_DB:-unset}" >"$CHECKUP_LOG"
[[ -d $CHECKUPDATES_DB ]] || exit 1
printf 'linux 6.17.1-1 -> 6.17.2-1\nomarchy 4.6.1-1 -> 4.6.2-1\n'
STUB
for name in omarchy-channel-current omarchy-version omarchy-done; do
  stub "$inspect_bin/$name" <<<'echo stable'
done
stub "$inspect_bin/omarchy-update-aur-pkgs" <<<'echo some-aur-package'
inspect_json=$(OMARCHY_PATH="$test_tmp/no-checkout" CHECKUP_LOG="$test_tmp/checkup-db" \
  PATH="$inspect_bin:$PATH" "$session" inspect)
checkup_db=$(<"$test_tmp/checkup-db")
[[ $checkup_db == "$XDG_CACHE_HOME"/* && $checkup_db != "${TMPDIR:-/tmp}/checkup-db-$UID" ]] ||
  fail "inspect runs checkupdates on a database of its own" "$checkup_db"
[[ $(jq -c '[.packageCount, .omarchyAvailable, .targetVersion, .aurInstalled, .checkError]' <<<"$inspect_json") == '[2,true,"4.6.2-1",1,false]' ]] ||
  fail "inspect reports every pending package and Omarchy's own" "$inspect_json"
pass "inspect lists pending packages from a checkupdates database of its own"

# Linked Git worktrees (.git is a file) detect upstream dev commits, and fetch errors set checkError.
wt_root="$test_tmp/worktree-test"
mkdir -p "$wt_root"
git init -q --bare "$wt_root/upstream.git"
git clone -q "$wt_root/upstream.git" "$wt_root/main"
git -C "$wt_root/main" config user.email test@example.com
git -C "$wt_root/main" config user.name Test
printf 'v1\n' >"$wt_root/main/version"
git -C "$wt_root/main" add version
git -C "$wt_root/main" commit -q -m init
git -C "$wt_root/main" push -q -u origin HEAD
git -C "$wt_root/main" worktree add -q -b dev "$wt_root/wt"
git -C "$wt_root/wt" branch --set-upstream-to="origin/$(git -C "$wt_root/main" rev-parse --abbrev-ref HEAD)" >/dev/null
printf 'v2\n' >"$wt_root/main/version"
git -C "$wt_root/main" commit -q -am update
git -C "$wt_root/main" push -q
[[ -f $wt_root/wt/.git ]] || fail "expected linked worktree .git to be a regular file"
stub "$inspect_bin/checkupdates" <<<'exit 2'
wt_json=$(OMARCHY_PATH="$wt_root/wt" PATH="$inspect_bin:$PATH" "$session" inspect)
[[ $(jq -c '[.devCommits, .omarchyAvailable, .checkError]' <<<"$wt_json") == '[1,true,false]' ]] ||
  fail "inspect missed dev commits in a linked git worktree" "$wt_json"
git -C "$wt_root/wt" remote set-url origin "$wt_root/missing-remote.git"
git -C "$wt_root/wt" reset -q --hard "@{upstream}"
wt_err_json=$(OMARCHY_PATH="$wt_root/wt" PATH="$inspect_bin:$PATH" "$session" inspect)
[[ $(jq -c '[.devCommits, .omarchyAvailable, .checkError]' <<<"$wt_err_json") == '[0,false,true]' ]] ||
  fail "failed git fetch in inspect did not set checkError" "$wt_err_json"
pass "inspect detects dev updates in linked worktrees and flags failed git fetches"

# omarchy-update-ui
stub "$stub_bin/omarchy-shell" <<'STUB'
[[ -z ${SHELL_ANSWER:-} ]] || echo "$SHELL_ANSWER"
[[ -n ${SHELL_ANSWER:-} ]]
STUB
stub "$stub_bin/omarchy-launch-floating-terminal-with-presentation" <<<'printf "fallback:%s\n" "$*"'
for answer in "" unknown; do
  [[ $(SHELL_ANSWER="$answer" omarchy-update-ui) == "fallback:omarchy-update" ]] ||
    fail "omarchy-update-ui opens the terminal when the shell answers '$answer'"
done
[[ -z $(SHELL_ANSWER=ok omarchy-update-ui) ]] || fail "omarchy-update-ui opens the terminal over the panel"
pass "omarchy-update-ui falls back to the floating terminal only when the shell did not open the panel"

mkdir -m 700 "$test_tmp/controller"
stub "$test_tmp/controller/systemd-run" <<'STUB'
printf '%s\n' "$@" >"$STUB_LOG"
STUB
XDG_RUNTIME_DIR="$test_tmp/controller" PATH="$test_tmp/controller:$PATH" \
  OMARCHY_UPDATE_NO_SYSTEMD=0 https_proxy=http://proxy.invalid LC_TIME=C "$session" start >/dev/null
for key in XDG_STATE_HOME https_proxy LC_TIME; do
  grep -qx -- "--setenv=$key" "$STUB_LOG" || fail "the controller does not inherit $key by name"
done
pass "the controller inherits the session's state path, proxy and locale without putting values in argv"

# 3. Event reducer and prompt parser
python3 -B - "$session" "$test_tmp" <<'PY'
import importlib.machinery
import importlib.util
from pathlib import Path
import sys

loader = importlib.machinery.SourceFileLoader("update_session", sys.argv[1])
mod = importlib.util.module_from_spec(importlib.util.spec_from_loader("update_session", loader))
loader.exec_module(mod)

run_dir = Path(sys.argv[2]) / "unit-run"
run_dir.mkdir(mode=0o700)
events = run_dir / "events.log"
transcript = run_dir / "transcript.log"


def check(description, ok, detail=""):
    if not ok:
        print(detail, f"not ok - {description}", sep="\n", file=sys.stderr)
        sys.exit(1)
    print(f"ok - {description}")


def reduce(*lines):
    state = mod.make_initial_state("unit-run", run_dir)
    events.write_text("".join(f"{line}\n" for line in lines))
    mod.apply_events_to_state(state, events, 0)
    return state


state = reduce(
    "stage=prepare", "warn=snapshot", "attention=auth", "attention=auth_ok", "stage=packages",
    "attention=conflict", "attention=clear", "stage=migrate", "stage=apps", "warn=aur",
    "stage=verify", "reboot=kernel", "reboot=hyprland", "done",
)
stages = {name: stage["status"] for name, stage in state["stages"].items()}
check(
    "events end each stage, and mark the one that warned",
    stages == {"prepare": "done", "packages": "done", "migrate": "done", "apps": "warning", "verify": "done"},
    stages,
)
check(
    "events collect warnings and reboot reasons",
    state["warnings"] == ["snapshot", "aur"] and state["rebootReasons"] == ["kernel", "hyprland"],
    state,
)
mod.finalize_state(state, 0)
check("a run that exits 0 is complete", state["status"] == "complete", state)

for ending, expected in [("done", 0), ("", 1), ("fail=verify", 1)]:
    state = reduce("stage=verify", "reboot=kernel", ending)
    check(f"a lost pane respects the final event {ending!r}",
          mod.finish_run(run_dir.parent, run_dir, state, None) == expected, state)

state = reduce("stage=migrate", "warn=migrations", "stage=apps")
check("the migrate stage ends as a warning when migrations stay pending", state["stages"]["migrate"]["status"] == "warning", state)

state = reduce("stage=packages", "attention=conflict")
check("a conflict event alone asks nothing of the person", (state["status"], state["attention"]) == ("running", "none"), state)

state = reduce("stage=verify", "reboot=kernel", "fail=boot")
mod.finalize_state(state, 0)
check("unverified boot files fail the run whatever its exit code", state["status"] == "failed" and state["bootUnverified"], state)

state = mod.make_initial_state("unit-run", run_dir)
events.write_text("stage=packages\nwarn=a")
offset = mod.apply_events_to_state(state, events, 0)
with events.open("a") as fh:
    fh.write("ur\n")
mod.apply_events_to_state(state, events, offset)
check("an event still being written is read once it is whole", state["warnings"] == ["aur"], state)

transcript.write_text("\x1b[32m:: Processing package changes...\x1b[0m\nprogress 10%\r(12/18) upgrading linux\n")
state["phase"] = "packages"
mod.update_transcript_fields(state, transcript)
check(
    "the transcript gives the package counter and the ticker",
    state["counter"] == {"current": 12, "total": 18, "action": "upgrading", "pkg": "linux"}
    and state["ticker"] == "(12/18) upgrading linux",
    state,
)

transcript.write_bytes(b"core 10%\rcore 55%\rcore 100%\r\nerror: no space left\r\r\n")
mod.update_transcript_fields(state, transcript)
check(
    "a carriage-return progress bar and the error after it are two lines",
    state["tailLines"] == ["core 100%", "error: no space left"],
    state["tailLines"],
)


def parse(*lines, hint="none"):
    return mod.parse_pane_prompt(list(lines), attention_hint=hint, run_id="r1", seq=1)


conflict = parse(
    "looking for conflicting packages...",
    ":: hyprutils-git and hyprutils are in conflict. Remove hyprutils? [y/N]",
    hint="conflict",
)
check(
    "a package conflict is a confirm that defaults to no and warns of the removal",
    conflict and (conflict["kind"], conflict["source"], conflict["defaultValue"]) == ("confirm", "conflict", "n")
    and [(o["value"], o["isDefault"], o["destructive"]) for o in conflict["options"]] == [("y", False, True), ("n", True, False)],
    conflict,
)
replace = parse(":: Replace foo with extra/bar? [Y/n]")
check("a replacement is a confirm that defaults to yes", replace and replace["defaultValue"] == "y" and replace["source"] == "pacman", replace)
libsecret = parse(":: libsecret-git and libsecret are in conflict. Remove libsecret? [y/N]")
check("a package named after a secret is still asked about inline", libsecret and libsecret["source"] == "conflict", libsecret)

provider = parse(
    ":: There are 3 providers available for jack:",
    ":: Repository extra",
    "   1) jack2  2) pipewire-jack  3) jack2-dbus",
    "Enter a number (default=1):",
)
check(
    "a provider choice lists its numbered options",
    provider and provider["kind"] == "choice"
    and [(o["value"], o["label"], o["isDefault"]) for o in provider["options"]]
    == [("1", "jack2", True), ("2", "pipewire-jack", False), ("3", "jack2-dbus", False)],
    provider,
)
long_list = (
    [":: There are 20 providers available for widget:", ":: Repository core"]
    + [f"   {n}) pkg-{n}" for n in range(1, 11)]
    + [":: Repository extra"]
    + [f"   {n}) pkg-{n}" for n in range(11, 21)]
    + ["Enter a number (default=1):"]
)
long_choice = parse(*long_list)
check(
    "a long provider list keeps every option and its repository",
    long_choice and len(long_choice["options"]) == 20
    and (long_choice["options"][0]["repo"], long_choice["options"][19]["repo"]) == ("core", "extra"),
    long_choice,
)

buttons = ("", "Yes   No", "", "←/→ toggle • enter submit • y Yes • n No")
gum = parse("Running migration (1786643346)", "Close the browser windows, then continue", *buttons)
check(
    "a migration's heading is context for its question, not the question",
    gum and gum["kind"] == "gum_confirm"
    and gum["question"] == "Close the browser windows, then continue"
    and gum["context"] == ["Running migration (1786643346)"],
    gum,
)
polkit = parse("Updating the polkit password rules", "Restart the session now?", *buttons)
check("a gum confirm is still offered under a line about polkit", polkit and polkit["question"] == "Restart the session now?", polkit)

gum_raw_no = [
    " \x1b[1m\x1b[34mApply change?",
    "\x1b[0m \x1b[40m   \x1b[37mYes\x1b[39m   \x1b[49m  \x1b[44m   \x1b[30mNo\x1b[39m   ",
    "\x1b[38;5;241m←→ toggle • enter submit • y Yes • n No",
]
gum_no = mod.parse_pane_prompt([mod.strip_ansi(x) for x in gum_raw_no], run_id="r1", seq=1, raw_lines=gum_raw_no)
check(
    "gum confirm --default=false marks No as default from ANSI styling",
    gum_no and gum_no["defaultValue"] == "n" and gum_no["options"][1]["isDefault"] and not gum_no["options"][0]["isDefault"],
    gum_no,
)
gum_raw_yes = [
    " \x1b[1m\x1b[34mApply change?",
    "\x1b[0m \x1b[44m   \x1b[30mYes\x1b[39m   \x1b[49m  \x1b[40m   \x1b[37mNo\x1b[39m   ",
    "\x1b[38;5;241m←→ toggle • enter submit • y Yes • n No",
]
gum_yes = mod.parse_pane_prompt([mod.strip_ansi(x) for x in gum_raw_yes], run_id="r1", seq=1, raw_lines=gum_raw_yes)
check(
    "gum confirm --default=true marks Yes as default from ANSI styling",
    gum_yes and gum_yes["defaultValue"] == "y" and gum_yes["options"][0]["isDefault"] and not gum_yes["options"][1]["isDefault"],
    gum_yes,
)

custom_buttons = "\x1b[0m \x1b[44m   \x1b[37mYes\x1b[39m   \x1b[49m  \x1b[40m   \x1b[30mNo\x1b[39m"
check("custom gum backgrounds cannot reverse the default", mod.detect_gum_confirm_default(custom_buttons) == "", custom_buttons)

for description, prompt, hint in (
    ("sudo's prompt", ["[sudo] password for omarchy:"], "none"),
    ("sudo's prompt in another language", ["[sudo] Mot de passe de omarchy :"], "none"),
    ("sudo-rs's prompt", ["[sudo: authenticate] Password:"], "none"),
    ("any question during authorization", ["Proceed? [y/N]"], "auth"),
    ("a passphrase", ["Enter passphrase for key:"], "none"),
    ("a password during a conflict", ["Password:"], "conflict"),
    ("a password asked for as a question", ["Enter password?"], "none"),
    ("a fingerprint", ["Place your finger on the fingerprint reader"], "none"),
    ("a gum password input", ["Enter password", "••••••••", "enter submit"], "none"),
    ("a gum confirm of a secret", ["Enter PIN:", *buttons], "none"),
    ("gum's footer without its buttons", ["Pick a browser", "> chromium", "enter submit"], "none"),
    ("a group selection", [":: There are 2 members in group base-devel:", "   1) autoconf  2) automake", "Enter a selection (default=all):"], "none"),
    ("a provider list cut short", [":: There are 20 providers available for widget:", "   5) pkg-5  6) pkg-6", "Enter a number (default=1):"], "none"),
    ("an error ending in a colon", ["error: mirror timed out:"], "none"),
    ("a question without its answers", ["Did you mean foo?"], "none"),
):
    check(f"never offered inline: {description}", parse(*prompt, hint=hint) is None, prompt)

jack = [":: There are 2 providers available for jack:", "   1) jack2  2) pipewire-jack"]
first, second = parse(*jack, "Enter a number (default=1):"), parse(*jack, "Enter a number (default=2):")
check("a prompt that differs only in its default is another prompt", first and second and first["sig"] != second["sig"])
PY

# 4b. Native OS password popup askpass bridge (omarchy-update-askpass)
python3 - "$ROOT/bin/omarchy-update-askpass" "$test_tmp" <<'PY'
import fcntl
import json
import os
import stat
import subprocess
import sys
import time
from pathlib import Path

askpass = sys.argv[1]
tmp = Path(sys.argv[2]) / "askpass-test"
rt = tmp / "run"
run_dir = rt / "omarchy-update" / "run-ap1"
fake_omarchy = tmp / "omarchy"
proc_root = tmp / "proc"
(fake_omarchy / "bin").mkdir(parents=True)
run_dir.mkdir(parents=True, mode=0o700)
proc_root.mkdir(parents=True)
os.chmod(rt, 0o700)
os.chmod(rt / "omarchy-update", 0o700)
os.chmod(run_dir, 0o700)
os.symlink(askpass, fake_omarchy / "bin" / "omarchy-update-askpass")

ipc_log = tmp / "ipc.log"
shell_stub = fake_omarchy / "bin" / "omarchy-shell"
shell_stub.write_text(
    "#!/bin/bash\n"
    f"printf '%s\\n' \"$*\" >> {str(ipc_log)!r}\n"
    "echo ok\n",
    encoding="utf-8",
)
shell_stub.chmod(0o755)

# Publish active managed run state and hold controller.lock.
updater_pid = 42420
(rt / "omarchy-update" / "current.json").write_text(
    json.dumps({"runId": "run-ap1", "status": "running", "externalCli": False, "updaterPid": updater_pid}),
    encoding="utf-8",
)
ctrl_fd = os.open(run_dir / "controller.lock", os.O_RDWR | os.O_CREAT, 0o600)
fcntl.flock(ctrl_fd, fcntl.LOCK_EX | fcntl.LOCK_NB)

uid = os.getuid()
def fake_proc(pid, ppid, comm, ruid, euid, argv):
    pdir = proc_root / str(pid)
    pdir.mkdir(parents=True, exist_ok=True)
    (pdir / "comm").write_text(f"{comm}\n", encoding="utf-8")
    (pdir / "stat").write_text(f"{pid} ({comm}) S {ppid} 0 0\n", encoding="utf-8")
    (pdir / "status").write_text(f"Name:\t{comm}\nUid:\t{ruid}\t{euid}\t{euid}\t{euid}\n", encoding="utf-8")
    (pdir / "cmdline").write_bytes(b"\0".join(a.encode() for a in argv) + b"\0")

fake_proc(updater_pid, 1, "omarchy-update", uid, uid, ["bash", "omarchy-update", "-y"])
sudo_pid = 42421
fake_proc(sudo_pid, updater_pid, "sudo", uid, 0, ["sudo", "-A", "true"])

env = os.environ.copy()
env["XDG_RUNTIME_DIR"] = str(rt)
env["OMARCHY_PATH"] = str(fake_omarchy)
env["OMARCHY_PROC_ROOT"] = str(proc_root)
env["OMARCHY_UPDATE_RUN_ID"] = "run-ap1"
env["OMARCHY_UPDATE_ASKPASS_DIR"] = str(run_dir)

# Attempt 1: verify + deliver secret via stdin -> private socket -> stdout
p1 = subprocess.Popen([askpass, "[sudo] password for omarchy: "], env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
fake_proc(p1.pid, sudo_pid, "omarchy-update-", uid, uid, ["/usr/bin/python3", askpass])
req1 = ""
for _ in range(40):
    if ipc_log.exists():
        lines = ipc_log.read_text(encoding="utf-8").splitlines()
        if lines:
            parts = lines[0].split()
            assert parts[:3] == ["omarchy.polkit", "askpass", "run-ap1"]
            assert parts[4] == "0", f"first attempt should have retry=0, got {parts}"
            req1 = parts[3]
            break
    time.sleep(0.05)
assert req1, "askpass did not invoke omarchy.polkit askpass"
sock1 = run_dir / f"askpass-{req1}.sock"
assert (os.lstat(sock1).st_mode & 0o777) == 0o600, "askpass socket must be 0600"

v1 = subprocess.run([askpass, "--verify", "run-ap1", req1], env=env, capture_output=True)
assert v1.returncode == 0, f"verify failed for valid sudo peer: {v1.stderr}"

# Spoofed peer (non-root parent) must be rejected by both --verify and --deliver.
fake_proc(sudo_pid, updater_pid, "bash", uid, uid, ["bash", "-c", "evil"])
v_bad = subprocess.run([askpass, "--verify", "run-ap1", req1], env=env, capture_output=True)
assert v_bad.returncode != 0, "verify accepted non-sudo peer"
d_bad = subprocess.run([askpass, "--deliver", "run-ap1", req1], env=env, input="stolen\n", text=True, capture_output=True)
assert d_bad.returncode != 0, "deliver sent secret to non-sudo peer"

# Missing/zero updaterPid must fail closed on --verify even with a valid sudo parent.
(rt / "omarchy-update" / "current.json").write_text(
    json.dumps({"runId": "run-ap1", "status": "running", "externalCli": False, "updaterPid": 0}),
    encoding="utf-8",
)
v_zero = subprocess.run([askpass, "--verify", "run-ap1", req1], env=env, capture_output=True)
assert v_zero.returncode != 0, "verify accepted updaterPid=0"
(rt / "omarchy-update" / "current.json").write_text(
    json.dumps({"runId": "run-ap1", "status": "running", "externalCli": False, "updaterPid": updater_pid}),
    encoding="utf-8",
)

# Restore valid sudo peer and deliver secret cleanly.
fake_proc(sudo_pid, updater_pid, "sudo", uid, 0, ["sudo", "-A", "true"])
d1 = subprocess.run([askpass, "--deliver", "run-ap1", req1], env=env, input="s3cr3t-pass\n", text=True, capture_output=True)
assert d1.returncode == 0, f"deliver failed: {d1.stderr}"
out1, _ = p1.communicate(timeout=5)
assert p1.returncode == 0 and out1 == "s3cr3t-pass\n", f"unexpected askpass output: {p1.returncode} {out1!r}"
assert (run_dir / "askpass-result").read_text(encoding="utf-8").strip() == "delivered"

# Attempt 2: retry=1 and cancel exits non-zero cleanly and records cancelled
before_p2 = len(ipc_log.read_text(encoding="utf-8").splitlines())
p2 = subprocess.Popen([askpass, "[sudo] password for omarchy: "], env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
fake_proc(p2.pid, sudo_pid, "omarchy-update-", uid, uid, ["/usr/bin/python3", askpass])
req2 = ""
for _ in range(40):
    lines = ipc_log.read_text(encoding="utf-8").splitlines()
    if len(lines) > before_p2:
        parts = lines[-1].split()
        assert parts[4] == "1", f"second attempt should have retry=1, got {parts}"
        req2 = parts[3]
        break
    time.sleep(0.05)
assert req2, "second askpass call did not log"
c2 = subprocess.run([askpass, "--cancel", "run-ap1", req2], env=env, capture_output=True)
assert c2.returncode == 0
out2, _ = p2.communicate(timeout=5)
assert p2.returncode != 0 and out2 == "", f"cancelled askpass must exit non-zero with empty stdout: {p2.returncode} {out2!r}"
assert (run_dir / "askpass-result").read_text(encoding="utf-8").strip() == "cancelled"

# Non-password prompts (FIDO2 PIN, OTP, recovery code, passphrase) fall back to terminal without calling polkit.
before_calls = len(ipc_log.read_text(encoding="utf-8").splitlines())
for non_pw in ("Enter PIN for security key: ", "Recovery code: ", "Enter passphrase: ", "Verification code: "):
    p_non = subprocess.run([askpass, non_pw], env=env, capture_output=True, text=True)
    assert p_non.returncode != 0, f"non-password prompt must not open password dialog: {non_pw}"
    assert len(ipc_log.read_text(encoding="utf-8").splitlines()) == before_calls, f"non-password prompt called polkit: {non_pw}"
    assert (run_dir / "askpass-result").read_text(encoding="utf-8").strip() == "fallback_terminal"

# Standard sudo prompt for a username containing challenge words (e.g. pin) still uses the popup.
p_pin_user = subprocess.Popen([askpass, "[sudo] password for pin: "], env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
fake_proc(p_pin_user.pid, sudo_pid, "omarchy-update-", uid, uid, ["/usr/bin/python3", askpass])
req_pin = ""
for _ in range(40):
    lines = ipc_log.read_text(encoding="utf-8").splitlines()
    if len(lines) > before_calls:
        req_pin = lines[-1].split()[3]
        break
    time.sleep(0.05)
assert req_pin, "sudo prompt for user 'pin' did not invoke polkit askpass"
assert subprocess.run([askpass, "--cancel", "run-ap1", req_pin], env=env, capture_output=True).returncode == 0
p_pin_user.communicate(timeout=5)

# Shell restart while password card is open re-sends the same req_id once the shell returns.
restart_count = tmp / "restart-count"
restart_count.write_text("0\n", encoding="utf-8")
shell_stub.write_text(
    "#!/bin/bash\n"
    f"printf '%s\\n' \"$*\" >> {str(ipc_log)!r}\n"
    f"n=$(<{str(restart_count)!r})\n"
    "n=$((n + 1))\n"
    f"printf '%d\\n' \"$n\" > {str(restart_count)!r}\n"
    "if (( n == 1 || n >= 4 )); then\n"
    "  echo ok\n"
    "  exit 0\n"
    "fi\n"
    "exit 1\n",
    encoding="utf-8",
)
shell_stub.chmod(0o755)
fast_env = dict(env, OMARCHY_UPDATE_ASKPASS_RECHECK_MS="50")
before_restart = len(ipc_log.read_text(encoding="utf-8").splitlines())
p_restart = subprocess.Popen([askpass, "[sudo] password for omarchy: "], env=fast_env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
fake_proc(p_restart.pid, sudo_pid, "omarchy-update-", uid, uid, ["/usr/bin/python3", askpass])
req_restart = ""
for _ in range(60):
    lines = ipc_log.read_text(encoding="utf-8").splitlines()[before_restart:]
    if len(lines) >= 4:
        reqs = {ln.split()[3] for ln in lines}
        assert len(reqs) == 1, f"restart rechecks changed req_id: {lines}"
        req_restart = lines[0].split()[3]
        break
    time.sleep(0.02)
assert req_restart, "askpass did not re-send request across temporary shell restart"
assert subprocess.run([askpass, "--deliver", "run-ap1", req_restart], env=fast_env, input="after-restart\n", text=True, capture_output=True).returncode == 0
out_restart, _ = p_restart.communicate(timeout=5)
assert p_restart.returncode == 0 and out_restart == "after-restart\n", (p_restart.returncode, out_restart)

# Permanently dead shell falls back to terminal auth instead of hanging 180s.
dead_count = tmp / "dead-count"
dead_count.write_text("0\n", encoding="utf-8")
shell_stub.write_text(
    "#!/bin/bash\n"
    f"n=$(<{str(dead_count)!r})\n"
    "n=$((n + 1))\n"
    f"printf '%d\\n' \"$n\" > {str(dead_count)!r}\n"
    "if (( n == 1 )); then\n"
    "  echo ok\n"
    "  exit 0\n"
    "fi\n"
    "exit 1\n",
    encoding="utf-8",
)
shell_stub.chmod(0o755)
p_dead = subprocess.run([askpass, "[sudo] password for omarchy: "], env=fast_env, capture_output=True, text=True, timeout=5)
assert p_dead.returncode == 2, f"dead shell did not fall back to terminal: {p_dead.returncode}"
assert (run_dir / "askpass-result").read_text(encoding="utf-8").strip() == "fallback_terminal"

# Invalid tokens must fail closed
bad = subprocess.run([askpass, "--deliver", "../escape", "req"], env=env, input="x\n", text=True, capture_output=True)
assert bad.returncode != 0
os.close(ctrl_fd)
PY
pass "omarchy-update-askpass verifies sudo peer via SO_PEERCRED, rejects PIN prompts, tracks retry, and cancels cleanly"

# 4. The events the update's own scripts emit
events="$test_tmp/events"

# The whole of omarchy-update, with every command it runs replaced.
auth_dir="$test_tmp/auth"
mkdir -p "$auth_dir/bin"
for name in $(grep -oE 'omarchy-[a-z0-9-]+' "$ROOT/bin/omarchy-update" | sort -u); do
  stub "$auth_dir/bin/$name" <<<'exit 0'
done
stub "$auth_dir/bin/systemctl" <<<'[[ $1 != "is-active" ]]'
stub "$auth_dir/bin/sudo" <<'STUB'
if [[ $1 == "-n" ]]; then
  [[ -e $SUDO_GRANTED ]]
else
  [[ $SUDO_ANSWER == "right" ]] && : >"$SUDO_GRANTED"
fi
STUB
authorize() {
  : >"$events"
  env OMARCHY_PATH="$auth_dir" PATH="$auth_dir/bin:$PATH" OMARCHY_UPDATE_LOGGED=1 \
    OMARCHY_UPDATE_LOG_PATH="$auth_dir/log" OMARCHY_UPDATE_EVENTS_FILE="$events" \
    SUDO_GRANTED="$auth_dir/granted" SUDO_ANSWER="$1" \
    "$ROOT/bin/omarchy-update" -y >"$auth_dir/out" 2>&1
}
if authorize wrong; then
  fail "an update without authorization stops"
fi
[[ $(paste -sd' ' "$events") == "stage=prepare attention=auth attention=clear fail=prepare" ]] ||
  fail "a refused password takes back the request for one" "$(cat "$events" "$auth_dir/out")"
pass "a refused password ends the request for one, without claiming it was given"
authorize right || fail "an authorized update completes" "$(cat "$events" "$auth_dir/out")"
[[ $(paste -sd' ' "$events") == "stage=prepare attention=auth attention=auth_ok stage=packages stage=migrate stage=apps stage=verify done" ]] ||
  fail "an update reports its authorization and every stage" "$(cat "$events" "$auth_dir/out")"
pass "an update reports its authorization and every stage in order"

# GUI askpass cancellation vs blocked failure at top-level omarchy-update.
stub "$auth_dir/bin/fake-askpass" <<<'exit 1'
stub "$auth_dir/bin/sudo" <<'STUB'
if [[ $1 == "-n" ]]; then
  exit 1
fi
printf '%s\n' "$FAKE_ASKPASS_RESULT" >"$OMARCHY_UPDATE_ASKPASS_DIR/askpass-result"
exit 1
STUB
stub "$auth_dir/bin/omarchy-i18n" <<<'printf "i18n:%s\n" "$1"'
# Pin the password path even on hosts configured for a fingerprint or security key.
sed 's|/etc/pam.d/sudo|/dev/null|' "$ROOT/bin/omarchy-update" >"$auth_dir/update"
cp "$ROOT/bin/omarchy-update-keyring-wkd-sync" "$auth_dir/"
gui_auth_case() {
  : >"$events"
  rm -rf "$auth_dir/askpass"
  mkdir -p "$auth_dir/askpass"
  env OMARCHY_PATH="$auth_dir" PATH="$auth_dir/bin:$PATH" OMARCHY_UPDATE_LOGGED=1 \
    OMARCHY_UPDATE_GUI=1 SUDO_ASKPASS="$auth_dir/bin/fake-askpass" \
    OMARCHY_UPDATE_ASKPASS_DIR="$auth_dir/askpass" OMARCHY_UPDATE_RUN_ID="run-auth" \
    OMARCHY_UPDATE_LOG_PATH="$auth_dir/log" OMARCHY_UPDATE_EVENTS_FILE="$events" \
    FAKE_ASKPASS_RESULT="$1" \
    bash "$auth_dir/update" -y >"$auth_dir/out" 2>&1
}
if gui_auth_case cancelled; then
  fail "a cancelled GUI askpass stops the update"
fi
[[ $(paste -sd' ' "$events") == "stage=prepare attention=clear cancelled" ]] ||
  fail "pressing Esc on GUI askpass emits cancelled without fail=prepare" "$(cat "$events" "$auth_dir/out")"
if gui_auth_case blocked; then
  fail "a blocked GUI askpass stops the update"
fi
[[ $(paste -sd' ' "$events") == "stage=prepare attention=clear fail=prepare" ]] ||
  fail "a blocked GUI askpass fails prepare instead of silently cancelling" "$(cat "$events" "$auth_dir/out")"
grep -qF "i18n:update.authBlocked" "$auth_dir/out" ||
  fail "a blocked GUI askpass prints localized update.authBlocked" "$(cat "$auth_dir/out")"
pass "GUI askpass distinguishes user cancellation from blocked/timeout failures with localized output"

# The session recognises pacman's questions by their English text.
pkgs_dir="$test_tmp/pkgs"
mkdir -p "$pkgs_dir/bin"
stub "$pkgs_dir/bin/sudo" <<<'exec "$@"'
stub "$pkgs_dir/bin/systemd-run" <<'STUB'
while [[ $1 == -* ]]; do shift; done
exec "$@"
STUB
stub "$pkgs_dir/bin/pacman-conf" <<<'exit 1'
stub "$pkgs_dir/bin/pacman" <<'STUB'
[[ $1 != "-Q" ]] || exit 1
if [[ " $* " == *" --noconfirm "* ]]; then
  echo "error: unresolvable package conflicts detected" >&2
  exit 1
fi
printf 'pacman LC_ALL=%s\n' "${LC_ALL:-}" >>"$OMARCHY_UPDATE_EVENTS_FILE"
STUB
resolve_conflict() {
  : >"$events"
  env -u OMARCHY_UPDATE_GUI -u OMARCHY_UPDATE_UNATTENDED -u LC_ALL "$@" \
    OMARCHY_PATH="$pkgs_dir" PATH="$pkgs_dir/bin:$PATH" OMARCHY_UPDATE_EVENTS_FILE="$events" \
    script -qec "bash '$ROOT/bin/omarchy-update-system-pkgs'" /dev/null >"$pkgs_dir/out" 2>&1 ||
    fail "a conflict is put to the person updating" "$(cat "$pkgs_dir/out")"
}
for gui in 1 0; do
  for user_locale in C.UTF-8 ""; do
    if (( gui )); then
      expected=C
    else
      expected=$user_locale
    fi
    resolve_conflict OMARCHY_UPDATE_GUI=$gui LC_ALL="$user_locale"
    [[ $(paste -sd' ' "$events") == "attention=conflict pacman LC_ALL=$expected attention=clear" ]] ||
      fail "pacman's questions are in the wrong locale with GUI=$gui LC_ALL='$user_locale'" "$(cat "$events")"
  done
done
pass "pacman asks in English for the panel, and in the user's own locale in a terminal"

# omarchy-migrate, against a pacman lock and migrations of our own.
migrate_dir="$test_tmp/migrate"
mkdir -p "$migrate_dir/bin" "$migrate_dir/migrations"
sed "s#/var/lib/pacman/db\.lck#$migrate_dir/db.lck#" "$ROOT/bin/omarchy-migrate" >"$migrate_dir/bin/omarchy-migrate"
grep -qF "$migrate_dir/db.lck" "$migrate_dir/bin/omarchy-migrate" || fail "the migration runner under test waits on the test's pacman lock"
ln -s /usr/bin/true "$migrate_dir/bin/sleep"
echo 'true' >"$migrate_dir/migrations/100.sh"
echo 'exit 75' >"$migrate_dir/migrations/200.sh"
migrate() {
  rm -rf "$migrate_dir/state"
  : >"$events"
  env -u OMARCHY_UPDATE_LOGGED -u OMARCHY_UPDATE_EVENTS_FILE "$@" \
    OMARCHY_PATH="$migrate_dir" OMARCHY_MIGRATION_STATE="$migrate_dir/state" HOME="$migrate_dir" \
    PATH="$migrate_dir/bin:$PATH" \
    bash "$migrate_dir/bin/omarchy-migrate" >"$migrate_dir/out" 2>&1 ||
    fail "a deferred migration lets the update go on" "$(cat "$migrate_dir/out")"
}
migrate OMARCHY_UPDATE_EVENTS_FILE="$events"
[[ $(<"$events") == "warn=migrations" && -e $migrate_dir/state/100.sh && ! -e $migrate_dir/state/200.sh ]] ||
  fail "a migration that defers itself is reported" "$(cat "$events" "$migrate_dir/out")"
migrate
[[ ! -s $events ]] || fail "omarchy-migrate reports events nobody asked for" "$(cat "$events")"
: >"$migrate_dir/db.lck"
migrate OMARCHY_UPDATE_EVENTS_FILE="$events"
[[ $(<"$events") == "warn=migrations" && ! -e $migrate_dir/state/100.sh ]] ||
  fail "migrations held back by a running pacman are reported" "$(cat "$events" "$migrate_dir/out")"
rm "$migrate_dir/db.lck"
echo 'true' >"$migrate_dir/migrations/200.sh"
migrate OMARCHY_UPDATE_EVENTS_FILE="$events"
[[ ! -s $events ]] || fail "migrations that all ran are reported as pending" "$(cat "$events")"
pass "omarchy-migrate reports migrations left pending, and only to an update that listens"

custom_log="$test_tmp/custom-update.log"
marker="$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
user_marker="$XDG_STATE_HOME/omarchy/initramfs-warning"
boot_mods="$test_tmp/boot-modules"
mkdir -p "$boot_mods/6.17.2-arch1-1" "$boot_mods/6.12.10-lts"
printf 'linux\n' >"$boot_mods/6.17.2-arch1-1/pkgbase"
printf 'linux-lts\n' >"$boot_mods/6.12.10-lts/pkgbase"
export OMARCHY_BOOT_MODULES="$boot_mods"
: >"$events"
rm -f "$marker" "$user_marker"
printf 'Updating linux initcpios...\nERROR: mkinitcpio failed\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" OMARCHY_UPDATE_EVENTS_FILE="$events" omarchy-update-analyze-logs 0 >/dev/null
[[ $(<"$events") == "warn=initramfs" && -e $marker ]] || fail "analyze-logs reports a failed initramfs build and persists marker" "$(cat "$events")"

# One successful preset must not hide a second failed preset or clear the marker.
: >"$events"
printf 'Updating linux initcpios...\n==> Building image from preset: /etc/mkinitcpio.d/linux.preset: default\n==> Initcpio image generation successful\n==> Building image from preset: /etc/mkinitcpio.d/linux-lts.preset: default\n==> ERROR: module missing\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" OMARCHY_UPDATE_EVENTS_FILE="$events" omarchy-update-analyze-logs 0 >/dev/null
[[ $(<"$events") == "warn=initramfs" && -e $marker ]] || fail "a successful preset must not hide a failed second preset" "$(cat "$events")"

# Two successful presets clear the persistent marker.
: >"$events"
printf 'Updating linux initcpios...\n==> Building image from preset: /etc/mkinitcpio.d/linux.preset: default\n==> Starting build: 6.17.2-arch1-1\n==> Initcpio image generation successful\n==> Building image from preset: /etc/mkinitcpio.d/linux-lts.preset: default\n==> Initcpio image generation successful\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" OMARCHY_UPDATE_EVENTS_FILE="$events" omarchy-update-analyze-logs 0 >/dev/null
[[ ! -s $events && ! -e $marker ]] || fail "all presets succeeding clears the initramfs marker" "$(cat "$events")"

printf 'Updating linux initcpios...\n==> Starting build: 6.17.2-arch1-1\nERROR: mkinitcpio failed for kernel 6.17.2-arch1-1, skipping.\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" omarchy-update-analyze-logs 0 >/dev/null
[[ $(<"$marker") == linux ]] || fail "Limine did not record the failed kernel by package name"
printf 'Updating linux initcpios...\n==> Starting build: 6.17.2-arch1-1\n==> Initcpio image generation successful\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" omarchy-update-analyze-logs 0 >/dev/null
[[ ! -e $marker ]] || fail "a successful retry left the Limine warning behind"

# Systemd-boot's Updating Omarchy boot images... hook catches mkinitcpio and sync failures.
: >"$events"
printf '( 4/12) Updating Omarchy boot images...\n==> Starting build: '\''6.17.2-arch1-1'\''\n==> ERROR: module missing\nmkinitcpio failed for kernel linux (6.17.2-arch1-1)\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" OMARCHY_UPDATE_EVENTS_FILE="$events" omarchy-update-analyze-logs 0 >/dev/null
[[ $(<"$events") == "warn=initramfs" && -e $marker ]] || fail "systemd-boot boot-image failure records initramfs marker" "$(cat "$events")"

# An unrelated kernel rebuilding cleanly must NOT clear an earlier failed kernel.
: >"$events"
printf '( 4/12) Updating Omarchy boot images...\n==> Starting build: '\''6.12.10-lts'\''\n==> Image generation successful\nOmarchy boot images updated.\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" OMARCHY_UPDATE_EVENTS_FILE="$events" omarchy-update-analyze-logs 0 >/dev/null
[[ ! -s $events && -e $marker ]] || fail "unrelated linux-lts rebuild must not clear earlier linux boot warning" "$(cat "$marker" 2>/dev/null || true)"

# Rebuilding the failed kernel cleanly clears the marker, and padded ( 5/12) closes the hook
# so a later unrelated hook error does not cause a false positive.
: >"$events"
printf '( 4/12) Updating Omarchy boot images...\n==> Starting build: '\''6.17.2-arch1-1'\''\n==> Image generation successful\nOmarchy boot images updated.\n( 5/12) Running unrelated hook...\n==> ERROR: unrelated hook failure\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" OMARCHY_UPDATE_EVENTS_FILE="$events" omarchy-update-analyze-logs 0 >/dev/null
[[ ! -s $events && ! -e $marker ]] || fail "rebuilding linux cleanly clears marker and ignores later padded-counter hook errors" "$(cat "$events" "$marker" 2>/dev/null || true)"

# A post-build sync failure inside Updating Omarchy boot images... still records a warning.
: >"$events"
printf '( 4/12) Updating Omarchy boot images...\n==> Starting build: '\''6.17.2-arch1-1'\''\n==> Image generation successful\nerror: command failed to execute correctly\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" OMARCHY_UPDATE_EVENTS_FILE="$events" omarchy-update-analyze-logs 0 >/dev/null
[[ $(<"$events") == "warn=initramfs" && -e $marker ]] || fail "omarchy-boot-sync publish failure inside hook records initramfs marker" "$(cat "$events")"
: >"$events"
printf '( 4/12) Updating Omarchy boot images...\n==> Starting build: 6.12.10-lts\n==> Image generation successful\nOmarchy boot images updated.\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" OMARCHY_UPDATE_EVENTS_FILE="$events" omarchy-update-analyze-logs 0 >/dev/null
[[ ! -s $events && -e $marker ]] || fail "a partial rebuild cleared a failed boot sync"
printf 'removed-kernel\n' >"$marker"
mv "$boot_mods/6.17.2-arch1-1" "$test_tmp/removed"
OMARCHY_UPDATE_LOG_PATH="$custom_log" OMARCHY_UPDATE_EVENTS_FILE="$events" omarchy-update-analyze-logs 0 >/dev/null
[[ ! -s $events && ! -e $marker ]] || fail "a removed kernel still blocks reboot after rebuilding every installed kernel"
mv "$test_tmp/removed" "$boot_mods/6.17.2-arch1-1"
mkdir "$test_tmp/owners"
stub "$test_tmp/owners/pacman" <<'STUB'
[[ $3 == */6.12.10-lts/modules.builtin ]]
STUB
touch "$boot_mods"/{6.17.2-arch1-1,6.12.10-lts}/modules.builtin
printf '*\n' >"$marker"
PATH="$test_tmp/owners:$PATH" OMARCHY_UPDATE_LOG_PATH="$custom_log" omarchy-update-analyze-logs 0 >/dev/null
[[ ! -e $marker ]] || fail "a retained unowned module tree blocked reboot"

printf 'Checking Omarchy initramfs inputs...\nOmarchy initramfs inputs unchanged.\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" omarchy-update-analyze-logs 0 >/dev/null
[[ ! -e $marker ]] || fail "unchanged inputs raised a warning"
printf 'Checking Omarchy initramfs inputs...\nOmarchy initramfs inputs changed; rebuilding boot images...\n==> ERROR: failed\n' >"$custom_log"
OMARCHY_UPDATE_LOG_PATH="$custom_log" omarchy-update-analyze-logs 0 >/dev/null
[[ -e $marker ]] || fail "an initcpio input rebuild failure left reboot available"
rm -f "$marker" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
pass "omarchy-update-analyze-logs tracks every preset and persists initramfs warnings across logouts"

restart_bin="$test_tmp/restart-bin"
mkdir "$restart_bin"
for name in gum pacman pgrep; do
  stub "$restart_bin/$name" <<<'echo "${0##*/}" >>"$STUB_LOG"; exit 1'
done
: >"$events"
: >"$STUB_LOG"
PATH="$restart_bin:$PATH" OMARCHY_KERNEL_MODULES_PATH="$test_tmp/no-mods" HOME="$test_tmp" \
  OMARCHY_UPDATE_GUI=1 OMARCHY_UPDATE_EVENTS_FILE="$events" \
  omarchy-update-restart --reboot-only >/dev/null
[[ $(<"$events") == "reboot=kernel" ]] || fail "omarchy-update-restart reports the reboot a new kernel needs" "$(cat "$events")"
if grep -qE '^(gum|omarchy-system)' "$STUB_LOG"; then
  fail "omarchy-update-restart asks or reboots by itself under the panel" "$(cat "$STUB_LOG")"
fi
pass "omarchy-update-restart reports a due reboot to the panel instead of asking"

# 5. Whole runs: the real session and tmux around a scripted updater. They wait
# on real timers, so they all run at once, each in a runtime directory of its own.
live="$test_tmp/live.py"
cat >"$live" <<'PY'
import fcntl
import json
import os
import shutil
import signal
import stat
import subprocess
import sys
import time
from pathlib import Path

ROOT = os.environ["ROOT"]
SESSION = f"{ROOT}/bin/omarchy-update-session"
QUIET = ("running", "none")
# Prepended to every updater. hold waits for the test to let it go on.
UPDATER = """#!/bin/bash
event() { printf '%s\\n' "$1" >>"$OMARCHY_UPDATE_EVENTS_FILE"; }
hold() { while [[ ! -e $SCENARIO/$1 ]]; do sleep 0.05; done; }
"""


class Live:
    def __init__(self, updater):
        self.dir = Path(sys.argv[2])
        self.root = self.dir / "run/omarchy-update"
        self.updater = self.dir / "omarchy/bin/omarchy-update"
        self.updater.parent.mkdir(parents=True)
        (self.dir / "run").mkdir(mode=0o700)
        (self.dir / "proc").mkdir()
        self.env = {
            **os.environ,
            "SCENARIO": str(self.dir),
            "STUB_LOG": str(self.dir / "stub-calls"),
            "XDG_RUNTIME_DIR": str(self.dir / "run"),
            "XDG_STATE_HOME": str(self.dir / "state"),
            "OMARCHY_PATH": str(self.dir / "omarchy"),
            "OMARCHY_HOOK_BIN_DIR": f"{ROOT}/bin",
            "OMARCHY_PACMAN_DB_LOCK": str(self.dir / "pacman-db.lck"),
            "OMARCHY_PROC_ROOT": str(self.dir / "proc"),
            "OMARCHY_PEOPLE_FILE": str(self.dir / "people"),
        }
        self.start(updater)

    def run(self, *cmd):
        return subprocess.run(cmd, env=self.env, capture_output=True, text=True, timeout=30)

    def session(self, *args):
        return self.run(SESSION, *args)

    def start(self, updater):
        self.updater.write_text(UPDATER + updater)
        self.updater.chmod(0o755)
        started = json.loads(self.session("start").stdout)
        assert started["status"] == "started", started
        self.id = started["runId"]
        self.sock = self.root / self.id / "tmux.sock"

    def go(self, name):
        (self.dir / name).touch()

    def state(self):
        state = json.loads((self.root / "current.json").read_text())
        assert state["runId"] == self.id, state
        if state["status"] in ("running", "needs_input"):
            asking = state["status"] == "needs_input"
            assert asking == (state["attention"] != "none"), f"status and attention disagree: {state}"
            assert asking or state["prompt"] is None, f"a prompt while nothing is asked: {state}"
        return state

    def wait(self, description, ready, timeout=30):
        deadline = time.monotonic() + timeout
        while True:
            state = self.state()
            if ready(state):
                return state
            assert time.monotonic() < deadline, f"timed out waiting for {description}: {state}\n{self.screen()}"
            time.sleep(0.05)

    def wait_shown(self, *shown):
        return self.wait(f"{shown}", lambda s: (s["status"], s["attention"]) == shown)

    def wait_done(self):
        state = self.wait("the end of the run", lambda s: s["status"] in ("complete", "failed"))
        assert (state["status"], state["exitCode"]) == ("complete", 0), state
        return state

    def stays(self, seconds, *shown):
        deadline = time.monotonic() + seconds
        while time.monotonic() < deadline:
            state = self.state()
            assert (state["status"], state["attention"]) == shown, f"expected {shown}: {state}\n{self.screen()}"
            time.sleep(0.05)
        return state

    def tmux(self, *args):
        return self.run("tmux", "-S", str(self.sock), *args).stdout

    def screen(self):
        try:
            return self.tmux("capture-pane", "-p", "-t", "omarchy-update")
        except subprocess.TimeoutExpired:
            return "(tmux does not answer)"

    def type(self, *keys):
        self.tmux("send-keys", "-t", "omarchy-update", *keys)

    def reply(self, state, value):
        return self.session("reply", self.id, state["prompt"]["id"], "--value", value).returncode == 0

    def controllers(self):
        pids = []
        for path in Path("/proc").glob("[0-9]*/cmdline"):
            try:
                argv = path.read_bytes().split(b"\0")
            except OSError:
                continue
            if b"run" in argv and self.id.encode() in argv:
                pids.append(int(path.parent.name))
        return pids

    def kill_controller(self):
        (pid,) = self.controllers()
        os.kill(pid, signal.SIGKILL)
        while self.controllers():
            time.sleep(0.02)

    def answers(self):
        return (self.dir / "answers").read_text().split()


def password_prompt():
    live = Live("""
event stage=packages
printf '[sudo] password for x: '
read -rs answer
printf '\\n'
[[ $answer == hunter2 ]] || exit 9
hold silent
exit 0
""")
    state = live.wait_shown("needs_input", "auth")
    assert state["prompt"] is None, state
    refused = live.session("reply", live.id, "p-1", "--value", "y")
    assert refused.returncode != 0 and "Password" in refused.stderr, refused
    live.type("hunter2", "Enter")
    live.wait_shown(*QUIET)
    assert "[sudo] password for x:" in live.screen(), "the answered prompt has left the screen"
    live.stays(1, *QUIET)
    live.go("silent")
    live.wait_done()


def conflict():
    live = Live("""
event stage=packages
event attention=conflict
echo ':: Synchronizing package databases...'
hold ask
echo 'looking for conflicting packages...'
stty -echo
printf ':: foo-git and foo are in conflict. Remove foo? [y/N] '
hold read
read -r answer
stty echo
echo
echo "$answer" >>"$SCENARIO/answers"
echo 'removing foo...'
hold transaction
printf ':: There are 2 providers available for jack:\\n:: Repository extra\\n   1) jack2  2) pipewire-jack\\n'
printf 'Enter a number (default=1): '
read -r answer
echo "$answer" >>"$SCENARIO/answers"
event attention=clear
event stage=migrate
echo 'Running migration (1786643346)'
if gum confirm 'Close the browser windows, then continue'; then
  echo confirmed >>"$SCENARIO/answers"
fi
event done
""")
    live.wait("the conflict event", lambda s: s["eventAttention"] == "conflict")
    live.stays(1.5, *QUIET)
    live.go("ask")
    state = live.wait_shown("needs_input", "conflict")
    prompt = state["prompt"]
    assert prompt and prompt["kind"] == "confirm", state
    assert prompt["question"] == "foo-git and foo are in conflict. Remove foo?", state

    for value in ("y\nrm -rf /", "y;id", "yes", "", "1"):
        assert not live.reply(state, value), f"replied with {value!r}"
    assert live.session("reply", live.id, "p-wrong", "--value", "y").returncode != 0, "replied to an unknown prompt"
    assert json.loads(live.session("start").stdout) == {"runId": live.id, "status": "already_running"}
    live.session("clear")
    for path in [live.root, *live.root.rglob("*")]:
        mode = path.lstat().st_mode
        if not stat.S_ISSOCK(mode):
            assert stat.S_IMODE(mode) == (0o700 if path.is_dir() else 0o600), f"{path} is {oct(mode)}"

    # Two clicks before pacman reads either: the second would answer the next question.
    argv = [SESSION, "reply", live.id, prompt["id"], "--value", "y"]
    clicks = [subprocess.Popen(argv, env=live.env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL) for _ in range(2)]
    assert sorted(click.wait(30) for click in clicks) == [0, 1], "both of two identical replies were sent"
    live.go("read")

    live.wait_shown(*QUIET)
    # Longer than an unanswered prompt takes to be asked again.
    state = live.stays(3.5, *QUIET)
    assert state["eventAttention"] == "conflict" and state["ticker"] == "removing foo...", state

    live.go("transaction")
    state = live.wait_shown("needs_input", "prompt")
    assert state["prompt"]["kind"] == "choice", state
    assert not live.reply(state, "3"), "replied with a provider that is not listed"
    assert live.reply(state, "2")

    state = live.wait("the migration's question", lambda s: s["prompt"] and s["prompt"]["kind"] == "gum_confirm")
    assert state["prompt"]["question"] == "Close the browser windows, then continue", state
    assert "Running migration (1786643346)" in state["prompt"]["context"], state
    assert live.reply(state, "y")
    live.wait_done()
    assert live.answers() == ["y", "2", "confirmed"], live.answers()


def stalled_tmux():
    live = Live("""
"$ROOT/bin/omarchy-update-lock" held || exec "$ROOT/bin/omarchy-update-lock" run "$0" "$@"
event stage=packages
echo 'upgrading glibc...'
hold resumed
event done
""")
    live.wait("the updater's output", lambda s: s["ticker"] == "upgrading glibc...")
    server = int(live.tmux("display-message", "-p", "#{pid}"))
    os.kill(server, signal.SIGSTOP)
    # Long enough for three tmux calls to time out.
    live.stays(8, *QUIET)
    with open(live.dir / "run/omarchy-update.lock") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            raise AssertionError("the updater does not hold the update lock")
        except BlockingIOError:
            pass
    os.kill(server, signal.SIGCONT)
    live.go("resumed")
    live.wait_done()


def initramfs_warning():
    def reboots():
        log = live.dir / "stub-calls"
        log.unlink(missing_ok=True)
        done = live.session("reboot", live.id).returncode
        called = log.exists() and "omarchy-system reboot" in log.read_text()
        if called:
            assert "omarchy-system reboot --execute" in log.read_text(), "reboot returned before the shutdown request"
            assert "reboot lock status 1" in log.read_text(), "the update lock was free during reboot"
        assert called or done != 0, "the reboot was neither refused nor made"
        return called

    live = Live("event stage=packages; event warn=initramfs; event reboot=kernel; event done")
    state = live.wait_done()
    assert state["initramfsWarning"] and state["stages"]["packages"]["status"] == "warning", state
    assert not reboots(), "rebooted into an initramfs that may be broken"

    # A run that itself recorded warn=initramfs must not turn safe if the marker disappears externally.
    private_marker = live.dir / "state/omarchy/initramfs-warning"
    assert private_marker.exists(), "warn=initramfs did not create persistent private marker"
    log = live.dir / "log"
    log.write_text("Updating linux initcpios...\n"
                   "==> Starting build: 6.17.2-arch1-1\n==> Initcpio image generation successful\n"
                   "==> Starting build: 6.12.10-lts\n==> Initcpio image generation successful\n")
    live.env["OMARCHY_UPDATE_LOG_PATH"] = str(log)
    live.run(f"{ROOT}/bin/omarchy-update-analyze-logs", "0")
    assert not private_marker.exists(), "clean build did not remove the private initramfs marker"
    assert not (Path(live.env["OMARCHY_SYSTEM_STATE_DIR"]) / "initramfs-warning").exists(), "unexpected shared initramfs marker remained"
    assert not reboots(), "a finished run with its own initramfs failure turned safe after the fact"

    # Re-create the failure marker so the next clean retry inherits it, then verify
    # a retry that builds nothing stays blocked until an image rebuild clears the marker.
    private_marker.write_text("linux\n")
    live.session("clear")
    assert not (live.root / "current.json").exists(), "clear kept a finished run"

    retry = "event stage=packages; echo 'there is nothing to do'; event reboot=kernel; event done"
    live.start(retry)
    state = live.wait_done()
    assert state["initramfsWarning"] and "initramfs" in state["warnings"], f"a retry forgot the warning: {state}"
    assert not reboots(), "rebooted after a retry that built no initramfs"

    live.run(f"{ROOT}/bin/omarchy-update-analyze-logs", "0")
    status_cleared = json.loads(live.session("status").stdout)
    assert not status_cleared["initramfsWarning"], f"clearing inherited marker left clean retry blocked: {status_cleared}"
    assert reboots(), "a safe reboot was refused after the inherited marker was repaired"
    # The omarchy-system stub exits 1 (failed reboot): current.json must stay so Restart Required stays visible.
    assert (live.root / "current.json").exists(), "failed reboot erased Restart Required state"

    # On a People-enabled machine, reboot runs --confirm outside the update lock
    # and aborts without calling --execute when the user declines.
    people_file = Path(live.env["OMARCHY_PEOPLE_FILE"])
    people_file.touch()
    stub_calls = live.dir / "stub-calls"
    stub_calls.unlink(missing_ok=True)
    declined = live.session("reboot", live.id)
    assert declined.returncode != 0, "declined People confirmation still succeeded"
    lines = stub_calls.read_text(encoding="utf-8").splitlines()
    assert "omarchy-system reboot --confirm" in lines, lines
    assert "reboot lock status 0" in lines, f"--confirm held omarchy-update.lock while prompting: {lines}"
    assert "omarchy-system reboot --execute" not in lines, f"declined --confirm still ran --execute: {lines}"
    people_file.unlink()

    shared = live.dir / "system"
    shared.mkdir()
    live.env["OMARCHY_SYSTEM_STATE_DIR"] = str(shared)
    (shared / "initramfs-warning").write_text("linux-lts\n")
    status = json.loads(live.session("status").stdout)
    assert status["initramfsWarning"], "a later failure on another account left Reboot Now available"
    assert json.loads((live.root / "current.json").read_text())["initramfsWarning"], "the panel missed the warning"
    assert not reboots(), "reboot was allowed while external initramfs-warning was active"

    # Once the other account repairs the boot image and removes the shared marker,
    # the completed clean run must unblock Reboot Now again.
    (shared / "initramfs-warning").unlink()
    status_repaired = json.loads(live.session("status").stdout)
    assert not status_repaired["initramfsWarning"], f"repairing external shared marker left completed run blocked: {status_repaired}"
    assert status_repaired["stages"]["packages"]["status"] == "done", "Packages still warns after external repair"
    assert not json.loads((live.root / "current.json").read_text())["initramfsWarning"], "current.json stayed blocked after repair"

    # While another admin's pacman transaction holds db.lck, Reboot Now must refuse.
    pacman_lock = Path(live.env["OMARCHY_PACMAN_DB_LOCK"])
    pacman_lock.touch()
    assert not reboots(), "reboot proceeded while pacman db.lck was held"
    pacman_lock.unlink()
    assert reboots(), "reboot stayed blocked after external repair and db.lck release"

    # A clean GUI update that finishes while another admin's shared initramfs-warning
    # is already active must block reboot until that admin repairs and clears it,
    # then unblock Reboot Now once the shared marker is removed.
    (shared / "initramfs-warning").write_text("linux-lts\n")
    live.start("event stage=packages; event reboot=kernel; event done; exit 0")
    state = live.wait_done()
    assert state["initramfsWarning"], f"pre-existing shared warning not reflected on finished run: {state}"
    assert not reboots(), "reboot proceeded while pre-existing shared initramfs-warning was active"
    (shared / "initramfs-warning").unlink()
    status_after_repair = json.loads(live.session("status").stdout)
    assert not status_after_repair["initramfsWarning"], f"reboot stayed blocked after pre-existing external marker was repaired: {status_after_repair}"
    assert reboots(), "reboot did not unblock after pre-existing external initramfs-warning was repaired"

    (shared / "boot-unverified").touch()
    live.start(retry)
    state = live.wait("inherited boot warning", lambda s: s["status"] in ("complete", "failed"))
    assert state["bootUnverified"] and not reboots(), "ignored an inherited boot verification warning"
    (shared / "boot-unverified").unlink()
    assert reboots(), "an inherited boot verification warning outlived the repair"

    # A GUI run that already persisted a scoped shared initramfs-warning must NOT have
    # read_events recreate an empty private marker (which analyze-logs treats as wildcard '*').
    private_initramfs = live.dir / "state/omarchy/initramfs-warning"
    private_initramfs.unlink(missing_ok=True)
    (shared / "initramfs-warning").write_text("linux\n")
    live.start("event stage=verify; event warn=initramfs; event done; exit 0")
    state = live.wait_done()
    assert state["initramfsWarning"], f"shared warning not reflected on finished run: {state}"
    assert not private_initramfs.exists(), "read_events recreated an empty private marker alongside a scoped shared marker"
    log.write_text("Updating Omarchy boot images...\n==> Starting build: 6.17.2-arch1-1\n==> Initcpio image generation successful\nOmarchy boot images updated.\n")
    live.run(f"{ROOT}/bin/omarchy-update-analyze-logs", "0")
    assert not (shared / "initramfs-warning").exists(), "targeted linux rebuild could not clear scoped shared warning"

    # An early exit with a delayed transcript writer (450 ms) must wait for
    # the writer to confirm it drained before analyzing or tearing down tmux.
    delayed_bin = live.dir / "delayed-cat-bin"
    delayed_bin.mkdir()
    delayed_cat = delayed_bin / "cat"
    delayed_cat.write_text("#!/bin/bash\nsleep 0.45\nexec /usr/bin/cat \"$@\"\n", encoding="utf-8")
    delayed_cat.chmod(0o755)
    orig_path = live.env["PATH"]
    live.env["PATH"] = f"{delayed_bin}:{orig_path}"
    live.start(
        "event stage=packages; "
        "printf '(4/9) Updating Omarchy boot images...\\n==> Starting build: 6.17.2-arch1-1\\n"
        "mkinitcpio failed for kernel linux (6.17.2-arch1-1)\\nerror: command failed to execute correctly\\n'; "
        "exit 1"
    )
    state = live.wait("early exit initramfs failure", lambda s: s["status"] == "failed")
    assert state["initramfsWarning"], f"finish_run missed initramfs failure with 450ms delayed writer: {state}"
    assert (shared / "initramfs-warning").exists(), "finish_run did not persist initramfs-warning marker after delayed drain"
    (shared / "initramfs-warning").unlink()
    private_initramfs.unlink(missing_ok=True)

    # If the transcript writer fails to confirm drain at all, fail closed and keep reboot blocked.
    broken_bin = live.dir / "broken-cat-bin"
    broken_bin.mkdir()
    broken_cat = broken_bin / "cat"
    broken_cat.write_text("#!/bin/bash\nexit 1\n", encoding="utf-8")
    broken_cat.chmod(0o755)
    live.env["PATH"] = f"{broken_bin}:{orig_path}"
    live.env["OMARCHY_UPDATE_FLUSH_TIMEOUT_MS"] = "200"
    live.env["OMARCHY_BOOT_TRIAL_HOOK"] = str(live.dir / "trial.hook")
    live.go("trial.hook")
    live.start("event stage=packages; event reboot=kernel; event done")
    state = live.wait_done()
    assert state["initramfsWarning"], f"unconfirmed transcript drain left reboot unblocked: {state}"
    assert not reboots(), "reboot proceeded after transcript writer failed to confirm drain"
    assert "staged:*" in (shared / "initramfs-warning").read_text().splitlines(), "lost transcript left trial images unguarded"
    live.env["PATH"] = orig_path
    live.env.pop("OMARCHY_UPDATE_FLUSH_TIMEOUT_MS", None)
    private_initramfs.unlink(missing_ok=True)
    (shared / "initramfs-warning").unlink(missing_ok=True)


def terminal_preserves_unsafe():
    live = Live("event stage=verify; event fail=boot; exit 1")
    state = live.wait("unsafe boot failure", lambda s: s["status"] == "failed" and s["bootUnverified"])
    failed_id = state["runId"]

    # A terminal update acquires and releases the lock without verifying boot (e.g. user declined confirmation).
    lock_fd = os.open(live.dir / "run/omarchy-update.lock", os.O_RDWR | os.O_CREAT, 0o600)
    fcntl.flock(lock_fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
    os.write(lock_fd, f"{os.getpid()}\n".encode())
    ext = json.loads(live.session("status").stdout)
    assert ext["externalCli"] is True, ext

    # Inherited flock with a dead recorded PID must still report lock held.
    os.ftruncate(lock_fd, 0)
    os.lseek(lock_fd, 0, os.SEEK_SET)
    os.write(lock_fd, b"99999999\n")
    ext_dead_pid = json.loads(live.session("status").stdout)
    assert ext_dead_pid["externalCli"] is True, f"dead PID treated inherited flock as free: {ext_dead_pid}"

    os.close(lock_fd)
    restored = json.loads(live.session("status").stdout)
    assert restored["runId"] == failed_id and restored["bootUnverified"] is True, f"terminal update erased Do Not Reboot Yet: {restored}"

    # Cancelling a GUI Retry Update (Esc at password prompt) must also restore Do Not Reboot Yet and keep its log.
    live.start("event stage=prepare; event cancelled; exit 1")
    deadline = time.monotonic() + 15
    while True:
        cur = json.loads(live.session("status").stdout)
        if cur.get("runId") == failed_id and cur.get("bootUnverified") is True:
            break
        assert time.monotonic() < deadline, f"cancelled retry erased Do Not Reboot Yet: {cur}"
        time.sleep(0.05)
    assert (live.root / failed_id / "transcript.log").is_file(), "cancelled retry pruned the unsafe run's recovery log"


def prune_runs():
    live = Live("event done")
    first_id = live.wait_done()["runId"]
    assert (live.root / first_id).is_dir()
    live.start("event done")
    second_id = live.wait_done()["runId"]
    assert not (live.root / first_id).exists(), "starting a new run did not prune prior run directory"
    assert (live.root / second_id).is_dir()
    live.session("clear")
    assert not (live.root / second_id).exists(), "clear did not prune finished run directory"


def dead_controller():
    live = Live("""
hold question
printf ':: Replace foo with extra/bar? [Y/n] '
read -r answer
echo "$answer" >>"$SCENARIO/answers"
event done
""")
    first = live.wait("the updater", lambda s: s["updaterPid"])
    live.wait("a heartbeat from a silent run", lambda s: s["updatedAt"] >= first["updatedAt"] + 3, timeout=10)
    live.kill_controller()

    # Every monitor's shell may ask at once.
    asks = [subprocess.Popen([SESSION, "status"], env=live.env, stdout=subprocess.PIPE) for _ in range(3)]
    for ask in asks:
        assert json.loads(ask.communicate(timeout=30)[0])["runId"] == live.id
    deadline = time.monotonic() + 1.5
    while time.monotonic() < deadline:
        assert len(live.controllers()) == 1, f"controllers: {live.controllers()}"
        time.sleep(0.05)

    live.go("question")
    state = live.wait("the prompt", lambda s: s["prompt"])
    assert live.reply(state, "n")
    state = live.wait_done()
    assert live.answers() == ["n"], live.answers()
    assert state["startedAt"] == first["startedAt"], (first, state)
    assert state["stages"]["prepare"]["startedAt"] == first["stages"]["prepare"]["startedAt"], (first, state)


def missed_ending():
    live = Live("event stage=packages; hold finish; event warn=aur; event done")
    live.wait("the packages stage", lambda s: s["phase"] == "packages")
    live.kill_controller()
    live.go("finish")
    deadline = time.monotonic() + 30
    while "1" not in live.tmux("list-panes", "-t", "omarchy-update", "-F", "#{pane_dead}"):
        assert time.monotonic() < deadline, "the updater did not finish"
        time.sleep(0.05)
    live.session("status")
    state = live.state()
    assert (state["status"], state["exitCode"], state["warnings"]) == ("complete", 0, ["aur"]), state
    assert not live.controllers(), "a finished run got a new controller"


def unknown_question():
    live = Live("""
event stage=packages
printf ' linux-6.17.2-1  120.0 MiB  3.4 MiB/s 00:20 [#####-----]  45%%'
hold loading
printf '\\r(12/18) upgrading linux                    [#######---]  70%%'
hold question
printf '\\nWhich keyboard is this (type its name): '
read -r answer
echo "$answer" >>"$SCENARIO/answers"
event done
""")
    live.wait("a download bar", lambda s: "45%" in s["ticker"])
    live.stays(4, *QUIET)
    live.go("loading")
    live.wait("an install bar", lambda s: "70%" in s["ticker"])
    live.stays(4, *QUIET)
    live.go("question")
    state = live.wait_shown("needs_input", "prompt")
    assert state["prompt"] is None, state
    live.type("ansi", "Enter")
    live.wait_done()
    assert live.answers() == ["ansi"], live.answers()


def terminal_only_unsafe_and_logout():
    # A failed terminal update with NO prior GUI run must still surface Do Not
    # Reboot Yet after wait-lock, survive logout/login (wiped runtime dir),
    # honor Dismiss within the same login session, and clear once resolved.
    d = Path(sys.argv[2])
    runtime_dir = d / "run"
    state_home = d / "state"
    runtime_dir.mkdir(mode=0o700)
    (state_home / "omarchy").mkdir(mode=0o700, parents=True)
    env = dict(os.environ, XDG_RUNTIME_DIR=str(runtime_dir), XDG_STATE_HOME=str(state_home))

    def session(*args):
        out = subprocess.check_output([SESSION, *args], env=env, text=True, timeout=15)
        return json.loads(out) if out.strip() else None

    # 1. Simulate a terminal update acquiring the lock, failing boot verification, and exiting.
    lock_path = runtime_dir / "omarchy-update.lock"
    fd = os.open(lock_path, os.O_CREAT | os.O_RDWR, 0o600)
    try:
        fcntl.flock(fd, fcntl.LOCK_EX)
        os.write(fd, f"{os.getpid()}\n".encode())
        ext = session("status")
        assert ext and ext.get("externalCli") is True, ext

        boot_marker = state_home / "omarchy/boot-unverified"
        boot_marker.write_text("", encoding="utf-8")
        waiter = subprocess.Popen([SESSION, "wait-lock"], env=env, stdout=subprocess.PIPE, text=True)
        time.sleep(0.15)
    finally:
        os.close(fd)

    after_wait = json.loads(waiter.communicate(timeout=15)[0])
    assert after_wait["bootUnverified"] is True and after_wait["status"] == "failed", after_wait
    assert not after_wait.get("externalCli"), after_wait
    current = json.loads((runtime_dir / "omarchy-update/current.json").read_text(encoding="utf-8"))
    assert current["bootUnverified"] is True, current

    # 2. Explicit Dismiss hides the banner for the current login session while keeping the marker.
    session("clear")
    assert boot_marker.exists(), "Dismiss must not clear persistent boot-unverified marker"
    assert session("status")["status"] == "idle"
    assert not (runtime_dir / "omarchy-update/current.json").exists()

    # 3. Logout + login wipes XDG_RUNTIME_DIR while boot-unverified persists -> status restores it.
    shutil.rmtree(runtime_dir / "omarchy-update", ignore_errors=True)
    relogged = session("status")
    assert relogged["bootUnverified"] is True and relogged["status"] == "failed", relogged
    assert (runtime_dir / "omarchy-update/current.json").exists()

    # 4. A subsequent terminal update that verifies boot clears boot-unverified -> idle.
    fd = os.open(lock_path, os.O_CREAT | os.O_RDWR, 0o600)
    try:
        fcntl.flock(fd, fcntl.LOCK_EX)
        os.write(fd, f"{os.getpid()}\n".encode())
        assert session("status").get("externalCli") is True
        boot_marker.unlink()
    finally:
        os.close(fd)
    assert session("wait-lock")["status"] == "idle"
    assert not (runtime_dir / "omarchy-update/current.json").exists()

    # A read-only holder lets us release flock after the final write-close.
    with lock_path.open("rb") as holder:
        fcntl.flock(holder, fcntl.LOCK_EX)
        assert session("status")["externalCli"]
        waiter = subprocess.Popen([SESSION, "wait-lock"], env=env, stdout=subprocess.PIPE, text=True)
        lock_path.write_text(f"{os.getpid()}\n")
        time.sleep(0.5)
    assert json.loads(waiter.communicate(timeout=15)[0])["status"] == "idle"


globals()[sys.argv[1]]()
PY

declare -A runs=(
  [password_prompt]="a password asked for mid-run needs the terminal, and stops needing it once it is given"
  [conflict]="only a question on screen needs an answer, and each answer is delivered once"
  [stalled_tmux]="a run survives a stalled tmux while its updater holds the update lock"
  [initramfs_warning]="an initramfs warning withholds the reboot until an image is built"
  [dead_controller]="a run whose controller died gets exactly one new one and goes on"
  [missed_ending]="a run that ended without its controller is finished by status"
  [unknown_question]="a question the panel cannot answer goes to the terminal, and a progress bar is not a question"
  [terminal_preserves_unsafe]="an aborted terminal update preserves Do Not Reboot Yet and inherited flocks stay held"
  [terminal_only_unsafe_and_logout]="a failed terminal update surfaces Do Not Reboot Yet without a prior GUI run and across logout/login"
  [prune_runs]="starting or clearing a run prunes old runtime directories"
)
declare -A pids=()
for name in "${!runs[@]}"; do
  mkdir "$test_tmp/$name"
  python3 -B "$live" "$name" "$test_tmp/$name" >"$test_tmp/$name.log" 2>&1 &
  pids[$name]=$!
done
failed=0
for name in "${!runs[@]}"; do
  if wait "${pids[$name]}"; then
    pass "${runs[$name]}"
  else
    cat "$test_tmp/$name.log" >&2
    printf 'not ok - %s\n' "${runs[$name]}" >&2
    failed=1
  fi
done
exit "$failed"
