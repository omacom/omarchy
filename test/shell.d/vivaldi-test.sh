#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

# Every section below owns its scratch directories and background writers, so
# one failure tears down whatever the sections before it left behind.
SCRATCH_DIRS=()
SCRATCH_PIDS=()

cleanup() {
  local dir pid
  for pid in "${SCRATCH_PIDS[@]}"; do
    [[ -n $pid ]] || continue
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
  done
  for dir in "${SCRATCH_DIRS[@]}"; do
    [[ -n $dir ]] || continue
    rm -rf "$dir"
  done
}
trap cleanup EXIT

# --- theme writer ---------------------------------------------------------

unset PGREP_LOG VIVALDI_OMARCHY_JSON

TEST_HOME=$(mktemp -d)
SCRATCH_DIRS+=("$TEST_HOME")

FAKE_BIN="$TEST_HOME/bin"
PREFS_DIR="$TEST_HOME/.config/vivaldi/Default"
CHANNEL="$TEST_HOME/channel.json"
PGREP_LOG="$TEST_HOME/pgrep.log"
export PGREP_LOG
mkdir -p "$FAKE_BIN" "$PREFS_DIR"

cat >"$FAKE_BIN/pgrep" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$PGREP_LOG"
exit 1
EOF

cat >"$FAKE_BIN/omarchy-theme-color" <<'EOF'
#!/bin/bash
case $1 in
  background) echo "#1e1e2e" ;;
  foreground) echo "#cdd6f4" ;;
  accent) echo "#89b4fa" ;;
  lighter_background) echo "#313244" ;;
esac
EOF

chmod +x "$FAKE_BIN"/*

# The channel carries an alpha only when Hyprland has a window opacity set.
write_channel() {
  jq -n --argjson alpha "${1:-null}" '{
    schemaVersion: 1,
    colors: {bg: "#1e1e2e", fg: "#cdd6f4", accent: "#89b4fa", lighterBg: "#313244"},
    radius: -1,
    dimBlurred: true,
    blur: 8,
    contrast: -1,
    alpha: $alpha
  }' >"$CHANNEL"
}

prefs="$PREFS_DIR/Preferences"
jq -n '{
  vivaldi: {
    appearance: {force_dark_mode_theme: true},
    themes: {
      current: "Vivaldi5",
      user: [
        {id: "v5", name: "Vivaldi5", colorBg: "#ffffff"},
        {
          id: "omarchy-theme",
          name: "Omarchy",
          colorBg: "#000000",
          colorPosition: "tabbar",
          accentSaturationLimit: 0.6,
          accentOnWindow: false,
          transparencyTabBar: true,
          transparencyTabs: false,
          simpleScrollbar: false,
          backgroundImage: "/custom.png",
          backgroundPosition: "center",
          alpha: 0.75
        }
      ]
    }
  },
  webkit: {webprefs: {force_dark_mode_enabled: true}}
}' >"$prefs"
chmod 600 "$prefs"

run_theme_set() {
  HOME="$TEST_HOME" PATH="$FAKE_BIN:$PATH" VIVALDI_OMARCHY_JSON="$CHANNEL" \
    bash "$ROOT/bin/omarchy-theme-set-vivaldi"
}

write_channel
run_theme_set

grep -Fxq -- "-u $UID -x vivaldi" "$PGREP_LOG" ||
  fail "native theme scopes the running-browser check to the current user"

[[ $(stat -c '%a' "$prefs") == "600" ]] || fail "native theme keeps the profile file mode"

jq -e '.vivaldi.theme.schedule.o_s == {light: "omarchy-theme", dark: "omarchy-theme"}' \
  "$prefs" >/dev/null ||
  fail "native theme points both schedule slots at the Omarchy theme"

jq -e '[.vivaldi.themes.user[] | select((.name // "") | startswith("Omarchy"))] | length == 1' \
  "$prefs" >/dev/null ||
  fail "native theme reuses the existing Omarchy theme"

jq -e '.vivaldi.themes.user[] | select(.id == "omarchy-theme")
  | .name == "Omarchy" and .colorBg == "#1e1e2e" and .colorFg == "#cdd6f4"
    and .colorAccentBg == "#313244" and .colorHighlightBg == "#89b4fa"
    and .radius == -1 and .blur == 8 and .contrast == -1
    and .dimBlurred == true and .accentFromPage == false
    and .preferSystemAccent == false' "$prefs" >/dev/null ||
  fail "native theme applies the managed fields"

jq -e '.vivaldi.themes.user[] | select(.id == "omarchy-theme")
  | .colorPosition == "tabbar" and .accentSaturationLimit == 0.6
    and .accentOnWindow == false and .transparencyTabBar == true
    and .transparencyTabs == false and .simpleScrollbar == false
    and .backgroundImage == "/custom.png" and .backgroundPosition == "center"' \
  "$prefs" >/dev/null ||
  fail "native theme preserves the user's Vivaldi theme settings"

jq -e '.vivaldi.themes.user[] | select(.id == "omarchy-theme") | .alpha == 0.75' \
  "$prefs" >/dev/null ||
  fail "native theme keeps the user's transparency when Hyprland sets none"

jq -e '.vivaldi.appearance.force_dark_mode_theme == true
  and .webkit.webprefs.force_dark_mode_enabled == true' "$prefs" >/dev/null ||
  fail "native theme preserves existing force-dark preferences"

jq 'del(.vivaldi.appearance.force_dark_mode_theme,
  .webkit.webprefs.force_dark_mode_enabled)' "$prefs" >"$prefs.next" &&
  mv "$prefs.next" "$prefs"
run_theme_set
jq -e '(.vivaldi.appearance | has("force_dark_mode_theme") | not)
  and (.webkit.webprefs | has("force_dark_mode_enabled") | not)' "$prefs" >/dev/null ||
  fail "native theme leaves absent force-dark preferences absent"

write_channel 0.4
run_theme_set
jq -e '.vivaldi.themes.user[] | select(.id == "omarchy-theme") | .alpha == 0.4' \
  "$prefs" >/dev/null ||
  fail "native theme mirrors a Hyprland window opacity"

# A brand new theme gets the export defaults, including a coloring mode
# Vivaldi actually recognizes.
jq '.vivaldi.themes.user |= map(select(.id != "omarchy-theme"))' "$prefs" >"$prefs.next" &&
  mv "$prefs.next" "$prefs"
write_channel
run_theme_set
jq -e '.vivaldi.themes.user[] | select(.name == "Omarchy")
  | .colorPosition == "tabbar" and .transparencyTabBar == true
    and .alpha == 0.92 and .colorBg == "#1e1e2e" and .radius == -1' "$prefs" >/dev/null ||
  fail "native theme creates a new theme with valid defaults"

# A theme set while Vivaldi runs would be discarded on exit, so it must not be
# written then.
cat >"$FAKE_BIN/pgrep" <<'EOF'
#!/bin/bash
exit 0
EOF
chmod +x "$FAKE_BIN/pgrep"
before=$(cat "$prefs")
run_theme_set
[[ $(cat "$prefs") == "$before" ]] || fail "native theme skips writing while Vivaldi runs"

# A theme without accent must not abort the refresh under set -e; it has to
# fall through to the no-op guard exactly like the native writer does.
cat >"$FAKE_BIN/omarchy-cmd-present" <<'EOF'
#!/bin/bash
exit 0
EOF
cat >"$FAKE_BIN/omarchy-theme-color" <<'EOF'
#!/bin/bash
case $1 in
  background) echo "#1e1e2e" ;;
  foreground) echo "#cdd6f4" ;;
  accent) exit 1 ;;
  lighter_background) echo "#313244" ;;
esac
EOF
chmod +x "$FAKE_BIN"/*
if ! HOME="$TEST_HOME" PATH="$FAKE_BIN:$PATH" VIVALDI_OMARCHY_JSON="$CHANNEL" \
  bash "$ROOT/default/vivaldi/vivaldi-theme-refresh"; then
  fail "a theme without accent does not abort the Vivaldi refresh"
fi

pass "Vivaldi native theme follows the Omarchy theme"

# --- channel --------------------------------------------------------------

unset PGREP_LOG

test_tmp=$(mktemp -d)
SCRATCH_DIRS+=("$test_tmp")
mock_bin="$test_tmp/bin"
home_a="$test_tmp/user-a"
home_b="$test_tmp/user-b"
mkdir -p "$mock_bin"
export TEST_JQ
TEST_JQ=$(type -P jq)

cat >"$mock_bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/pgrep" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$mock_bin/omarchy-theme-color" <<'SH'
#!/bin/bash
case $1 in
  background) echo "${CHANNEL_COLOR:-#1e1e2e}" ;;
  foreground) echo '#ffffff' ;;
  accent) echo '#00aaff' ;;
  lighter_background) echo '#555555' ;;
esac
SH
cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
case $3 in
  decoration:rounding) printf '{"int":%s}\n' "${CHANNEL_RADIUS:-0}" ;;
  decoration:dim_inactive) echo '{"bool":false}' ;;
  decoration:blur:enabled) echo '{"bool":true}' ;;
  decoration:blur:size) echo '{"int":3}' ;;
  decoration:blur:contrast) echo '{"float":1.0}' ;;
  decoration:active_opacity) echo '{"float":0.75,"set":true}' ;;
esac
SH
cat >"$mock_bin/jq" <<'SH'
#!/bin/bash
if [[ $1 == "-n" && ${FAIL_CHANNEL:-0} == "1" ]]; then
  printf 'incomplete JSON\n'
  exit 1
fi
exec "$TEST_JQ" "$@"
SH
chmod +x "$mock_bin"/*

for home in "$home_a" "$home_b"; do
  mkdir -p "$home/.config/vivaldi/Default"
  printf '{}\n' >"$home/.config/vivaldi/Default/Preferences"
  chmod 600 "$home/.config/vivaldi/Default/Preferences"
done

run_refresh() {
  HOME="$1" CHANNEL_COLOR="$2" CHANNEL_RADIUS="$3" OMARCHY_PATH="$ROOT" \
    PATH="$mock_bin:$ROOT/bin:$PATH" env -u VIVALDI_OMARCHY_JSON \
    bash "$ROOT/default/vivaldi/vivaldi-theme-refresh"
}

channel_a="$home_a/.local/state/omarchy/vivaldi/theme.json"
channel_b="$home_b/.local/state/omarchy/vivaldi/theme.json"
prefs_a="$home_a/.config/vivaldi/Default/Preferences"
prefs_b="$home_b/.config/vivaldi/Default/Preferences"
run_refresh "$home_a" '#123456' 0
run_refresh "$home_b" '#abcdef' 7
for channel in "$channel_a" "$channel_b"; do
  [[ $(stat -c '%a' "$(dirname "$channel")") == "700" ]] ||
    fail "the Vivaldi channel directory is private"
  [[ $(stat -c '%a' "$channel") == "600" ]] || fail "the Vivaldi channel is private"
done
jq -e '.colors.bg == "#123456" and .radius == -1' "$channel_a" >/dev/null ||
  fail "the first user has its own palette and appearance"
jq -e '.colors.bg == "#abcdef" and .radius == 7' "$channel_b" >/dev/null ||
  fail "the second user has its own palette and appearance"
jq -e '.vivaldi.themes.user[] | .colorBg == "#123456" and .radius == -1' \
  "$prefs_a" >/dev/null || fail "the native writer reads the first user's private channel"
jq -e '.vivaldi.themes.user[] | .colorBg == "#abcdef" and .radius == 7' \
  "$prefs_b" >/dev/null || fail "the native writer reads the second user's private channel"
pass "live channels and native themes keep each user's colors and appearance separate"

before_b=$(cat "$channel_b" "$prefs_b")
chmod 755 "$(dirname "$channel_a")"
chmod 664 "$channel_a"
run_refresh "$home_a" '#654321' 9
[[ $(cat "$channel_b" "$prefs_b") == "$before_b" ]] ||
  fail "a refresh does not change another user's channel or preferences"
[[ $(stat -c '%a' "$(dirname "$channel_a")") == "700" ]] ||
  fail "refresh tightens an existing channel directory"
[[ $(stat -c '%a' "$channel_a") == "600" ]] ||
  fail "refresh replaces an existing channel with a private file"
pass "refresh updates only the caller's channel and preserves private permissions"

before_a=$(cat "$channel_a" "$prefs_a")
if FAIL_CHANNEL=1 run_refresh "$home_a" '#112233' 4; then
  fail "a failed channel write reports failure"
fi
[[ $(cat "$channel_a" "$prefs_a") == "$before_a" ]] ||
  fail "a failed channel write leaves the last channel and native preferences intact"
shopt -s nullglob
staged=("$(dirname "$channel_a")"/.theme.*)
(( ${#staged[@]} == 0 )) || fail "a failed channel write removes its temporary file"
shopt -u nullglob
pass "channel writes are atomic and clean up failed staging files"

mv "$channel_a" "$test_tmp/saved-channel"
mkdir "$channel_a"
if run_refresh "$home_a" '#112233' 4 2>/dev/null; then
  fail "a directory at the channel path does not masquerade as a successful write"
fi
rmdir "$channel_a"
mv "$test_tmp/saved-channel" "$channel_a"
[[ $(cat "$channel_a" "$prefs_a") == "$before_a" ]] ||
  fail "a failed publish leaves the previous channel and native preferences intact"
pass "a failed channel publish reports failure without changing native preferences"

# Run the real hook against a disposable resources directory, never /opt.
test_ui="$test_tmp/ui"
mkdir -p "$test_ui/style"
cat >"$test_ui/window.html" <<'HTML'
<!DOCTYPE html>
<html>
<head>
</head>
<body>
</body>
</html>
HTML
printf 'legacy\n' >"$test_ui/style/omarchy.csv"
printf '{}\n' >"$test_ui/style/omarchy.json"
sed 's|^VIVALDI_UI=.*|VIVALDI_UI=$TEST_VIVALDI_UI|' \
  "$ROOT/default/vivaldi/vivaldi-post-update" >"$test_tmp/post-update"
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
"$@"
SH
cat >"$mock_bin/omarchy-theme-set-browser" <<'SH'
#!/bin/bash
"$OMARCHY_PATH/default/vivaldi/vivaldi-theme-refresh"
SH
chmod +x "$mock_bin"/*
for home in "$home_a" "$home_b"; do
  HOME="$home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
    TEST_VIVALDI_UI="$test_ui" env -u VIVALDI_OMARCHY_JSON \
    bash "$test_tmp/post-update"
  [[ ! -e $test_ui/style/omarchy.json && ! -e $test_ui/style/omarchy.csv ]] ||
    fail "the hook removes shared channels instead of assigning them to its caller"
done
cmp -s "$ROOT/default/vivaldi/omarchy-theme-loader.js" "$test_ui/style/omarchy.js" ||
  fail "the hook installs the same user-independent loader"
[[ $(grep -Fc '<script src="style/omarchy.js">' "$test_ui/window.html") == "1" ]] ||
  fail "repeated hooks install only one loader"
[[ $(grep -Fc 'id="omarchy-theme"' "$test_ui/window.html") == "1" ]] ||
  fail "repeated hooks install only one theme style"
pass "post-update installs only shared code and retires the shared theme data"

# --- concurrency ----------------------------------------------------------

unset VIVALDI_OMARCHY_JSON

test_tmp=$(mktemp -d)
SCRATCH_DIRS+=("$test_tmp")
mkdir -p "$test_tmp/bin" "$test_tmp/home/.config/vivaldi/Default"
cat >"$test_tmp/bin/pgrep" <<'SH'
#!/bin/bash
[[ -f $HOME/browser-started ]]
SH
cat >"$test_tmp/bin/omarchy-theme-color" <<'SH'
#!/bin/bash
case $1 in
  background) echo "${BACKGROUND_COLOR:-#123456}" ;;
  foreground) echo '#ffffff' ;;
  accent) echo '#00aaff' ;;
  lighter_background) echo '#555555' ;;
esac
SH
chmod +x "$test_tmp/bin"/*

HOME="$test_tmp/home" PATH="$test_tmp/bin:$PATH" python3 - <<'PY'
import fcntl
import json
import os
from pathlib import Path
import signal
import subprocess
import time

home = Path(os.environ["HOME"])
profile = home / ".config/vivaldi/Default"
preferences = profile / "Preferences"
preferences.write_text(json.dumps({"unrelated": "original"}))
preferences.chmod(0o600)
legacy_staged = profile / "Preferences.omarchy-staged"
legacy_staged.write_text("do not reuse or remove a fixed staging file")
command = ["bash", os.environ["ROOT"] + "/bin/omarchy-theme-set-vivaldi"]
processes = []
lock = os.open(str(preferences) + ".omarchy-lock", os.O_CREAT | os.O_RDWR, 0o600)


def start_writer(color="#123456"):
    env = os.environ.copy()
    env["BACKGROUND_COLOR"] = color
    env.pop("VIVALDI_OMARCHY_JSON", None)
    proc = subprocess.Popen(command, env=env, stderr=subprocess.PIPE, start_new_session=True)
    processes.append(proc)
    return proc


def assert_blocked(proc):
    try:
        proc.wait(timeout=0.5)
    except subprocess.TimeoutExpired:
        return
    raise AssertionError("a native writer must wait for the profile lock before reading")


def assert_success(proc):
    _, stderr = proc.communicate(timeout=10)
    assert proc.returncode == 0, stderr.decode()


try:
    fcntl.flock(lock, fcntl.LOCK_EX)
    proc = start_writer()
    assert_blocked(proc)
    preferences.write_text(json.dumps({"unrelated": "changed while blocked"}))
    fcntl.flock(lock, fcntl.LOCK_UN)
    assert_success(proc)
    data = json.loads(preferences.read_text())
    assert data["unrelated"] == "changed while blocked", "read-modify-write is inside the lock"
    theme_id = data["vivaldi"]["themes"]["user"][0]["id"]
    print("ok - native writers wait for a stable profile lock and read only after acquiring it")

    fcntl.flock(lock, fcntl.LOCK_EX)
    proc = start_writer("#654321")
    assert_blocked(proc)
    before = preferences.read_bytes()
    (home / "browser-started").touch()
    fcntl.flock(lock, fcntl.LOCK_UN)
    assert_success(proc)
    assert preferences.read_bytes() == before, "a waiting writer must skip a browser that started"
    (home / "browser-started").unlink()
    print("ok - a waiting native writer rechecks whether the user's Vivaldi started")

    data["unrelated"] = "preserved" * 25000
    preferences.write_text(json.dumps(data))
    fcntl.flock(lock, fcntl.LOCK_EX)
    writers = [start_writer("#%06x" % (100000 + n)) for n in range(8)]
    fcntl.flock(lock, fcntl.LOCK_UN)
    deadline = time.monotonic() + 10
    while any(proc.poll() is None for proc in writers):
        assert time.monotonic() < deadline, "concurrent writers finish without deadlock"
        observed = json.loads(preferences.read_text())
        assert observed["unrelated"] == data["unrelated"], "unmanaged preferences survive"
        time.sleep(0.005)
    for proc in writers:
        assert_success(proc)
    result = json.loads(preferences.read_text())
    themes = result["vivaldi"]["themes"]["user"]
    assert len(themes) == 1 and themes[0]["id"] == theme_id, "concurrent writers reuse one theme"
    assert preferences.stat().st_mode & 0o777 == 0o600, "the profile stays private"
    assert legacy_staged.read_text() == "do not reuse or remove a fixed staging file"
    assert not list(profile.glob(".Preferences.omarchy-*")), "unique staging files are removed"
    print("ok - concurrent native writes publish valid JSON and use private unique staging files")

    preferences.write_text("{malformed}")
    proc = start_writer()
    proc.communicate(timeout=10)
    assert proc.returncode != 0, "malformed preferences report failure"
    assert preferences.read_text() == "{malformed}", "failed reads do not rewrite the profile"
    assert not list(profile.glob(".Preferences.omarchy-*"))
    print("ok - malformed preferences remain intact and do not leave temporary files")
finally:
    fcntl.flock(lock, fcntl.LOCK_UN)
    os.close(lock)
    for proc in processes:
        try:
            os.killpg(proc.pid, signal.SIGTERM)
        except ProcessLookupError:
            pass
        try:
            proc.wait(timeout=5)
        except subprocess.TimeoutExpired:
            os.killpg(proc.pid, signal.SIGKILL)
            proc.wait()
PY

# --- refresh order --------------------------------------------------------

unset VIVALDI_OMARCHY_JSON

test_tmp=$(mktemp -d)
SCRATCH_DIRS+=("$test_tmp")
mock_bin="$test_tmp/bin"
older= newer=
mkdir -p "$mock_bin" "$test_tmp/home"

cat >"$mock_bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/omarchy-theme-color" <<'SH'
#!/bin/bash
case $1 in
  background) printf '%s\n' "$REFRESH_COLOR" ;;
  foreground) printf '%s\n' '#ffffff' ;;
  accent) printf '%s\n' '#00aaff' ;;
  lighter_background) printf '%s\n' '#555555' ;;
esac
SH
cat >"$mock_bin/omarchy-theme-set-vivaldi" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
# Pause the older refresh after it has read the palette, so the newer refresh
# runs entirely while the older one is still mid-flight.
if [[ ${REFRESH_ROLE:-} == older ]]; then
  : >"$REFRESH_PAUSED"
  while [[ ! -e $REFRESH_RELEASE ]]; do sleep 0.01; done
fi
case $3 in
  decoration:rounding) printf '{"int":0}\n' ;;
  decoration:active_opacity) printf '{"float":1.0,"set":false}\n' ;;
  *) printf '{"bool":false}\n' ;;
esac
SH
chmod +x "$mock_bin"/*

export REFRESH_PAUSED="$test_tmp/paused" REFRESH_RELEASE="$test_tmp/release"
channel="$test_tmp/channel/theme.json"
export VIVALDI_OMARCHY_JSON="$channel"

refresh() { # role color
  HOME="$test_tmp/home" OMARCHY_PATH="$ROOT" REFRESH_ROLE="$1" REFRESH_COLOR="$2" \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    bash "$ROOT/default/vivaldi/vivaldi-theme-refresh"
}

refresh older '#111111' &
older=$!
SCRATCH_PIDS+=("$older")
for _ in {1..300}; do
  [[ -e $REFRESH_PAUSED ]] && break
  sleep 0.01
done
[[ -e $REFRESH_PAUSED ]] || fail "the older refresh never reached its paused read"

refresh newer '#222222' &
newer=$!
SCRATCH_PIDS+=("$newer")
sleep 0.5
: >"$REFRESH_RELEASE"

wait "$older" || fail "the older refresh failed"
wait "$newer" || fail "the newer refresh failed"

[[ $(jq -r '.colors.bg' "$channel") == "#222222" ]] ||
  fail "an older refresh overwrote the newer palette" \
    "got: $(jq -r '.colors.bg' "$channel")"
pass "a refresh that read the palette earlier cannot overwrite a newer refresh"

# --- loader ---------------------------------------------------------------

unset REFRESH_PAUSED REFRESH_RELEASE VIVALDI_OMARCHY_JSON

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const source = fs.readFileSync(path.join(root, 'default/vivaldi/omarchy-theme-loader.js'), 'utf8')
const channels = new Map()
const channelPath = home => home + '/.local/state/omarchy/vivaldi/theme.json'
const palette = (bg, radius = -1) => JSON.stringify({
  colors: {bg, fg: '#ffffff', accent: '#00aaff', lighterBg: '#555555'},
  radius, dimBlurred: false, blur: 0, contrast: 0, alpha: null
})
const flush = () => new Promise(resolve => setImmediate(resolve))

function startLoader(home) {
  const state = {
    'vivaldi.themes.user': [],
    'vivaldi.theme.schedule.o_s': {}
  }
  const errors = []
  const reads = []
  const style = {textContent: ''}
  let poll, failSave = false, saves = 0, envReads = 0
  const api = {
    utilities: {
      async getEnvVars() { envReads++; return {HOME: home} }
    },
    mailPrivate: {
      async readFileToText(file) {
        reads.push(file)
        if (!channels.has(file)) throw new Error('Error reading file')
        return channels.get(file)
      }
    },
    prefs: {
      async get(key) { return {value: structuredClone(state[key])} },
      async set({path, value}) {
        if (failSave) throw new Error('Preference write rejected')
        saves++
        state[path] = structuredClone(value)
      }
    }
  }
  vm.runInNewContext(source, {
    window: {vivaldi: api, crypto: {randomUUID: () => 'theme-' + home}},
    document: {getElementById: () => style},
    console: {error: (...args) => errors.push(args.map(String).join(' '))},
    fetch: () => { throw new Error('The loader must never fetch a shared resource') },
    setInterval: fn => { poll = fn }
  })
  return {
    state, errors, reads, style, api,
    async tick() { await poll(); await flush() },
    failSave(value) { failSave = value },
    saves: () => saves,
    envReads: () => envReads
  }
}

;(async () => {
  const homeA = '/home/user-a'
  const homeB = '/home/user-b'
  channels.set(channelPath(homeA), palette('#123456'))
  channels.set(channelPath(homeB), palette('#abcdef', 7))
  const a = startLoader(homeA)
  const b = startLoader(homeB)
  await flush()
  assert(a.style.textContent.includes('--colorBg: #123456 !important'),
    'the first loader applies its private channel to CSS')
  assert(b.style.textContent.includes('--colorBg: #abcdef !important'),
    'the second loader applies its private channel to CSS')
  assertEqual(a.state['vivaldi.themes.user'][0].colorBg, '#123456',
    'the first loader persists its own theme')
  assertEqual(b.state['vivaldi.themes.user'][0].colorBg, '#abcdef',
    'the second loader persists its own theme')
  const id = a.state['vivaldi.themes.user'][0].id
  channels.set(channelPath(homeA), palette('#654321', 9))
  await a.tick()
  await b.tick()
  assertEqual(a.state['vivaldi.themes.user'][0].radius, 9,
    'appearance changes reach the running browser')
  assertEqual(a.state['vivaldi.themes.user'][0].id, id,
    'live updates reuse the existing native theme')
  assertEqual(b.state['vivaldi.themes.user'][0].colorBg, '#abcdef',
    'one user changing themes does not change another user')
  assert(a.reads.every(file => file === channelPath(homeA)) &&
    b.reads.every(file => file === channelPath(homeB)), 'loaders only read their own channel')
  assertEqual(a.envReads(), 1, 'the loader resolves its home once, not on every poll')

  const saved = a.saves()
  await a.tick()
  assertEqual(a.saves(), saved, 'unchanged channel data does not rewrite preferences')
  channels.delete(channelPath(homeA))
  await a.tick()
  await a.tick()
  assertEqual(a.errors.length, 1, 'a missing channel logs once while retries continue')
  assertEqual(a.state['vivaldi.themes.user'][0].colorBg, '#654321',
    'a missing channel leaves the user theme intact instead of importing another palette')
  channels.set(channelPath(homeA), palette('#112233'))
  await a.tick()
  channels.delete(channelPath(homeA))
  await a.tick()
  assertEqual(a.errors.length, 2, 'a successful channel read resets the read-error marker')

  channels.set(channelPath(homeA), palette('#445566'))
  a.failSave(true)
  await a.tick()
  await a.tick()
  assert(a.style.textContent.includes('--colorBg: #445566 !important'),
    'CSS still updates when native preference saving fails')
  assertEqual(a.state['vivaldi.themes.user'][0].colorBg, '#112233',
    'failed preference saving does not pretend the native theme was updated')
  const saveErrors = () => a.errors.filter(error => error.includes('Vivaldi theme save failed'))
  assertEqual(saveErrors().length, 1,
    'a preference save failure logs once, independently of successful channel reads')
  a.failSave(false)
  await a.tick()
  assertEqual(a.state['vivaldi.themes.user'][0].colorBg, '#445566',
    'a failed save is retried and persists after recovery')
  channels.set(channelPath(homeA), palette('#778899'))
  a.failSave(true)
  await a.tick()
  assertEqual(saveErrors().length, 2, 'a successful save resets the save-error marker')

  const noHome = startLoader('')
  await flush()
  await noHome.tick()
  assertEqual(noHome.reads.length, 0, 'missing HOME never falls back to a shared file')
  assertEqual(noHome.errors.length, 1, 'missing HOME is reported without repeated console noise')
  const fileApi = b.api.mailPrivate
  delete b.api.mailPrivate
  await b.tick()
  await b.tick()
  assertEqual(b.errors.length, 1, 'an unavailable file API is reported without a global fallback')
  b.api.mailPrivate = fileApi
  channels.set(channelPath(homeB), palette('#aabbcc'))
  await b.tick()
  assertEqual(b.state['vivaldi.themes.user'][0].colorBg, '#aabbcc',
    'the loader recovers when the native file API becomes available')
})().catch(error => fail('Vivaldi loader checks complete', error.stack))
JS
