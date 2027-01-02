#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
stub_bin="$test_tmp/bin"
work_dir="$test_tmp/project dir"
downloads_dir="$test_tmp/Downloads"
mkdir -p "$stub_bin" "$work_dir" "$downloads_dir"

# A stand-in terminal: script puts its shell on a pty in a session of its own,
# as a terminal does. The trailing ":" keeps bash from exec'ing sleep.
(cd "$work_dir" && SHELL=/bin/bash exec script -qec "sleep 30; :" /dev/null) </dev/null >/dev/null 2>&1 &
terminal_pid=$!

# A stand-in browser whose newest child is a helper shell in Downloads, with no
# pty or session of its own.
bash -c '(cd "$1" && bash -c "sleep 30; :") & wait' _ "$downloads_dir" &
browser_pid=$!

# The same browser started from a terminal's shell: it and its helper share that
# shell's pty, but only the browser leads a session.
(cd "$test_tmp" && DIR="$downloads_dir" SHELL=/bin/bash exec script -qec '(cd "$DIR" && bash -c "sleep 30; :") & wait' /dev/null) </dev/null >/dev/null 2>&1 &
pty_script_pid=$!

# A stand-in Files: a process whose executable is called folio, sitting in
# the folder it shows.
files_dir="$test_tmp/Pictures"
mkdir -p "$files_dir"
cp "$(command -v sleep)" "$stub_bin/folio"
(cd "$files_dir" && exec "$stub_bin/folio" 30) &
files_pid=$!

# Children first: killing a parent reparents its children out of reach.
kill_tree() {
  local child
  for child in $(cat /proc/"$1"/task/*/children 2>/dev/null); do
    kill_tree "$child"
  done
  kill "$1" 2>/dev/null || true
}
trap 'kill_tree "$files_pid"; kill_tree "$terminal_pid"; kill_tree "$browser_pid"; kill_tree "$pty_script_pid"; wait 2>/dev/null || true; rm -rf "$test_tmp"' EXIT

# Ready once each newest child has exec'd bash in its directory: script's child
# takes its session and pty before the exec, so a ready terminal shell has both.
wait_for_shell() {
  local child
  for _ in $(seq 100); do
    child=$(cat /proc/"$1"/task/*/children 2>/dev/null | tr ' ' '\n' | sort -n | tail -n1)
    if [[ -n $child && $(readlink /proc/"$child"/exe 2>/dev/null) == */bash && $(readlink -f /proc/"$child"/cwd 2>/dev/null) == "$2" ]]; then
      ready_shell=$child
      return
    fi
    sleep 0.05
  done
  fail "the stand-in shell starts in $2"
}
wait_for_shell "$terminal_pid" "$work_dir"
wait_for_shell "$browser_pid" "$downloads_dir"
wait_for_shell "$pty_script_pid" "$test_tmp"
pty_browser_pid=$ready_shell
wait_for_shell "$pty_browser_pid" "$downloads_dir"

cat >"$stub_bin/hyprctl" <<'SH'
#!/bin/bash
[[ -n ${ACTIVE_PID:-} ]] && printf 'Window 1 -> terminal:\n\tpid: %s\n' "$ACTIVE_PID"
exit 0
SH
chmod +x "$stub_bin/hyprctl"

cwd=$(ACTIVE_PID="$terminal_pid" PATH="$stub_bin:$PATH" XDG_RUNTIME_DIR="$test_tmp" "$ROOT/bin/omarchy-cmd-terminal-cwd")
[[ $cwd == "$work_dir" ]] || fail "a new terminal opens in the focused terminal's shell directory" "got: $cwd"
pass "a new terminal opens in the focused terminal's shell directory"

output=$(PATH="$stub_bin:$PATH" XDG_RUNTIME_DIR="$test_tmp" HOME="$test_tmp" "$ROOT/bin/omarchy-cmd-terminal-cwd" 2>&1)
[[ $output == "$test_tmp" ]] || fail "with no focused terminal the new one opens in HOME" "got: $output"
pass "with no focused terminal the new one opens in HOME, quietly"

# The Super+Return binding hands over the focused window's pid, so Hyprland is
# not asked again; a hyprctl that fails the test proves it goes unasked.
cat >"$stub_bin/hyprctl" <<'SH'
#!/bin/bash
echo "hyprctl was asked for the active window" >&2
exit 1
SH

cwd=$(PATH="$stub_bin:$PATH" XDG_RUNTIME_DIR="$test_tmp" "$ROOT/bin/omarchy-cmd-terminal-cwd" "$terminal_pid" 2>&1)
[[ $cwd == "$work_dir" ]] || fail "a terminal pid passed in finds its shell directory without hyprctl" "got: $cwd"
pass "a terminal pid passed in finds its shell directory without hyprctl"

cwd=$(PATH="$stub_bin:$PATH" XDG_RUNTIME_DIR="$test_tmp" HOME="$test_tmp" "$ROOT/bin/omarchy-cmd-terminal-cwd" "$browser_pid" 2>&1)
[[ $cwd == "$test_tmp" ]] || fail "a focused app that is not a terminal opens a new terminal in HOME, not its helper shell's directory" "got: $cwd"
pass "a focused app that is not a terminal opens a new terminal in HOME, not its helper shell's directory"

cwd=$(PATH="$stub_bin:$PATH" XDG_RUNTIME_DIR="$test_tmp" HOME="$test_tmp" "$ROOT/bin/omarchy-cmd-terminal-cwd" "$pty_browser_pid" 2>&1)
[[ $cwd == "$test_tmp" ]] || fail "an app started from a terminal, sharing its pty, still opens a new terminal in HOME" "got: $cwd"
pass "an app started from a terminal, sharing its pty, still opens a new terminal in HOME"

for _ in $(seq 100); do
  [[ $(readlink -f /proc/"$files_pid"/cwd 2>/dev/null) == "$files_dir" ]] && break
  sleep 0.05
done
cwd=$(PATH="$stub_bin:$PATH" XDG_RUNTIME_DIR="$test_tmp" HOME="$test_tmp" "$ROOT/bin/omarchy-cmd-terminal-cwd" "$files_pid" 2>&1)
[[ $cwd == "$files_dir" ]] || fail "a terminal opened over Files starts in the folder it shows" "got: $cwd"
pass "a terminal opened over Files starts in the folder it shows"

# Plain launches (Super+Return) resolve the default terminal from
# xdg-terminals.list directly without running xdg-terminal-exec; custom args,
# actions, and exclusions fall through to xdg-terminal-exec.
launch_bin="$test_tmp/launch-bin"
launch_cfg="$test_tmp/launch-cfg"
launch_data="$test_tmp/launch-data"
launch_out="$test_tmp/launch-out"
mkdir -p "$launch_bin" "$launch_cfg" "$launch_data/applications"
printf '#!/bin/bash\nexec "$@"\n' >"$launch_bin/setsid"
cat >"$launch_bin/omarchy-launch-app" <<'SH'
#!/bin/bash
launch_opts=()
while (($# > 0)); do
  if [[ $1 == "--" ]]; then
    shift
    break
  fi
  launch_opts+=("$1")
  shift
done
printf 'PWD=%s OPTS=%s ARGS=%s\n' "$PWD" "${launch_opts[*]}" "$*" >"$OMARCHY_TEST_LAUNCH_OUT"
SH
printf '#!/bin/bash\nexit 0\n' >"$launch_bin/foot"
printf '#!/bin/bash\n[[ ${OMARCHY_TEST_FORBID_CWD:-0} == 1 ]] && exit 99\nprintf "%%s\\n" "%s"\n' "$work_dir" >"$launch_bin/omarchy-cmd-terminal-cwd"
chmod +x "$launch_bin"/*

printf 'foot.desktop\n' >"$launch_cfg/xdg-terminals.list"
cat >"$launch_data/applications/foot.desktop" <<'EOF'
[Desktop Entry]
TryExec=foot
Exec=foot
X-TerminalArgDir=--working-directory=
X-TerminalArgAppId=--app-id=
X-TerminalArgExec=-e
EOF

run_launch() {
  rm -f "$launch_out"
  OMARCHY_TINY="${OMARCHY_TEST_TINY:-}" OMARCHY_TEST_LAUNCH_OUT="$launch_out" PATH="$launch_bin:/usr/bin" \
    XDG_CONFIG_HOME="$launch_cfg" XDG_CONFIG_DIRS="$test_tmp/no-etc" \
    XDG_DATA_HOME="$launch_data" XDG_DATA_DIRS="$test_tmp/no-sys" \
    bash "$ROOT/bin/omarchy-launch-terminal" "$@"
  cat "$launch_out"
}

[[ $(run_launch --pid="$terminal_pid") == *"OPTS=-p OOMPolicy=continue ARGS=foot --working-directory=$work_dir" ]] ||
  fail "plain terminal launch uses X-TerminalArgDir directly with OOMPolicy=continue" "$(cat "$launch_out")"
[[ $(run_launch --app-id=org.omarchy.herdr herdr) == *"ARGS=foot --working-directory=$work_dir --app-id=org.omarchy.herdr -e herdr" ]] ||
  fail "terminal launch with --app-id and command uses fast path directly" "$(cat "$launch_out")"
[[ $(OMARCHY_TEST_FORBID_CWD=1 run_launch --dir="$downloads_dir" --app-id=org.omarchy.btop -e btop --utf-force) == *"ARGS=foot --working-directory=$downloads_dir --app-id=org.omarchy.btop -e btop --utf-force" ]] ||
  fail "terminal launch with --dir, --app-id, and -e uses fast path without running terminal-cwd" "$(cat "$launch_out")"
[[ $(OMARCHY_TEST_FORBID_CWD=1 run_launch --app-id=org.omarchy.btop --dir="$downloads_dir" -e btop --utf-force) == *"ARGS=foot --working-directory=$downloads_dir --app-id=org.omarchy.btop -e btop --utf-force" ]] ||
  fail "terminal launch accepts --dir after --app-id without running terminal-cwd" "$(cat "$launch_out")"
[[ $(run_launch --title=Custom herdr) == *"OPTS=-p OOMPolicy=continue ARGS=xdg-terminal-exec --dir=$work_dir --title=Custom herdr" ]] ||
  fail "terminal launch fallback to xdg-terminal-exec also sets OOMPolicy=continue" "$(cat "$launch_out")"

printf 'foot.desktop:New\nfoot.desktop\n' >"$launch_cfg/xdg-terminals.list"
[[ $(run_launch) == *"ARGS=xdg-terminal-exec --dir=$work_dir" ]] ||
  fail "terminal launch with a desktop action entry falls back to xdg-terminal-exec" "$(cat "$launch_out")"

printf -- '-foot.desktop\nfoot.desktop\n' >"$launch_cfg/xdg-terminals.list"
[[ $(run_launch) == *"ARGS=xdg-terminal-exec --dir=$work_dir" ]] ||
  fail "excluded terminal entries are skipped by the fast path" "$(cat "$launch_out")"

printf 'foot.desktop\n' >"$launch_cfg/xdg-terminals.list"
cat >"$launch_data/applications/foot.desktop" <<'EOF'
[Desktop Entry]
TryExec=foot
Exec=foot
EOF
[[ $(run_launch) == "PWD=$work_dir OPTS=-p OOMPolicy=continue ARGS=foot" ]] ||
  fail "terminal without X-TerminalArgDir changes directory before launching" "$(cat "$launch_out")"
pass "plain terminal launch resolves xdg-terminals.list directly, falls back for complex entries, and sets OOMPolicy=continue"

[[ $(OMARCHY_TEST_TINY=1 run_launch) == "PWD=$work_dir OPTS=-p OOMPolicy=continue ARGS=foot" ]] ||
  fail "Tiny terminal launch also uses omarchy-launch-app with OOMPolicy=continue" "$(cat "$launch_out")"
pass "Tiny terminal launch uses omarchy-launch-app with OOMPolicy=continue"

# Ghostty's windows share one process: a plain launch over one leaves the
# directory to Ghostty, and any other launch into it hands the directory over.
cp "$(command -v sleep)" "$stub_bin/ghostty"
"$stub_bin/ghostty" 30 &
ghostty_pid=$!
trap 'kill_tree "$ghostty_pid"; kill_tree "$files_pid"; kill_tree "$terminal_pid"; kill_tree "$browser_pid"; kill_tree "$pty_script_pid"; wait 2>/dev/null || true; rm -rf "$test_tmp"' EXIT
for _ in $(seq 100); do
  [[ $(readlink /proc/"$ghostty_pid"/exe 2>/dev/null) == */ghostty ]] && break
  sleep 0.05
done

printf '#!/bin/bash\necho ghostty\n' >"$launch_bin/omarchy-default-terminal"
cat >"$launch_bin/busctl" <<'SH'
#!/bin/bash
case "$*" in
*NameHasOwner*) echo "b ${GHOSTTY_RUNNING:-true}" ;;
*GetConnectionUnixProcessID*) echo "u $GHOSTTY_OWNER" ;;
esac
SH
cat >"$launch_bin/ghostty" <<'SH'
#!/bin/bash
if [[ $1 == "+show-config" ]]; then
  echo "gtk-single-instance = ${GHOSTTY_RESOLVED:-false}"
  exit
fi
echo "$*" >>"$OMARCHY_TEST_LAUNCH_OUT"
[[ $1 != "+new-window" || ${NEW_WINDOW_FAILS:-0} == 0 ]]
SH
chmod +x "$launch_bin"/*

[[ $(GHOSTTY_OWNER=$ghostty_pid run_launch --pid="$ghostty_pid") == *"ARGS=xdg-terminal-exec" ]] ||
  fail "a plain launch over the shared Ghostty leaves the directory to it" "$(cat "$launch_out")"
[[ $(GHOSTTY_OWNER=1 run_launch --pid="$ghostty_pid") == "PWD=$work_dir "* ]] ||
  fail "a launch over a Ghostty with a process of its own keeps its directory" "$(cat "$launch_out")"
pass "a plain launch over the shared Ghostty leaves the directory to it"

run_ghostty() {
  rm -f "$launch_out"
  OMARCHY_TEST_LAUNCH_OUT="$launch_out" PATH="$launch_bin:/usr/bin" XDG_CONFIG_HOME="$launch_cfg" \
    bash "$ROOT/bin/omarchy-launch-ghostty" "$@"
  cat "$launch_out"
}

dir_arg="--working-directory=$work_dir"
[[ $(run_ghostty "$dir_arg") == "+new-window $dir_arg" ]] ||
  fail "a running Ghostty is handed the directory" "$(cat "$launch_out")"
[[ $(GHOSTTY_RUNNING=false run_ghostty "$dir_arg") == "--gtk-single-instance=true $dir_arg" ]] ||
  fail "Ghostty starts normally when it isn't running" "$(cat "$launch_out")"
[[ $(NEW_WINDOW_FAILS=1 run_ghostty "$dir_arg") == *$'\n'"--gtk-single-instance=true $dir_arg" ]] ||
  fail "Ghostty still opens when the running one can't be reached" "$(cat "$launch_out")"
[[ $(run_ghostty "$dir_arg" --class=org.omarchy.btop -e btop) == "--gtk-single-instance=true $dir_arg --class=org.omarchy.btop -e btop" ]] ||
  fail "a Ghostty launch with a class or command is unchanged" "$(cat "$launch_out")"
pass "omarchy-launch-ghostty hands the directory to a running Ghostty and otherwise launches as before"

# Ghostty reports false for an unset gtk-single-instance too, as this stub does.
mkdir -p "$launch_cfg/ghostty"
echo "# gtk-single-instance = false" >"$launch_cfg/ghostty/config"
[[ $(run_ghostty "$dir_arg") == "+new-window $dir_arg" ]] ||
  fail "Ghostty keeps its shared process when the setting is unset" "$(cat "$launch_out")"
echo "gtk-single-instance = false" >"$launch_cfg/ghostty/config"
[[ $(run_ghostty "$dir_arg") == "$dir_arg" ]] ||
  fail "gtk-single-instance = false gives each launch its own process" "$(cat "$launch_out")"
[[ $(GHOSTTY_RESOLVED=true run_ghostty "$dir_arg") == "+new-window $dir_arg" ]] ||
  fail "a false that a later setting overrides doesn't count" "$(cat "$launch_out")"
pass "omarchy-launch-ghostty follows the user's gtk-single-instance setting"
