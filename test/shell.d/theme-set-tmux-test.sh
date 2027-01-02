#!/bin/bash

source "$(dirname "$0")/base-test.sh"
source "$(dirname "$0")/theme-core.sh"

require_command tmux

REAL_TMUX=$(command -v tmux)
TEST_HOME=$(mktemp -d) || fail "create a scratch home"
# A tmux socket path must stay short, so the scratch server's socket lives in
# /tmp. Every tmux call names it, so none can reach the user's own server.
SOCKET_DIR=$(mktemp -d /tmp/omarchy-tmux-test.XXXXXX) || fail "create a scratch tmux socket directory"
TMUX_SOCKET="$SOCKET_DIR/tmux"
unset TMUX
trap '"$REAL_TMUX" -S "$TMUX_SOCKET" kill-server 2>/dev/null; rm -rf "$TEST_HOME" "$SOCKET_DIR"' EXIT

tmux() {
  "$REAL_TMUX" -S "$TMUX_SOCKET" "$@"
}

FAKE_BIN="$TEST_HOME/bin"
CURRENT_THEME="$TEST_HOME/.local/state/omarchy/current/theme"
TMUX_LOG="$TEST_HOME/tmux.log"
mkdir -p "$FAKE_BIN" "$CURRENT_THEME"

cat >"$FAKE_BIN/tmux" <<EOF
#!/bin/bash
printf '%s\n' "\$1" >>"$TMUX_LOG"
exec "$REAL_TMUX" -S "$TMUX_SOCKET" -f /dev/null "\$@"
EOF
chmod +x "$FAKE_BIN/tmux"

cat >"$CURRENT_THEME/colors.toml" <<'EOF'
background = "#f4f4f4"
foreground = "#222222"
bright_foreground = "#111111"
EOF

# Panes run a plain sleep under the scratch home, so no shell startup file of
# the developer's runs or writes anywhere.
for session in one two three; do
  HOME="$TEST_HOME" "$FAKE_BIN/tmux" new-session -d -s "$session" "exec sleep 600"
done
: >"$TMUX_LOG"

for session in one two; do
  stty -F "$(tmux display-message -p -t "$session" '#{pane_tty}')" ixon echo || fail "enable flow control and echo"
  mkfifo "$SOCKET_DIR/$session" || fail "create a pipe for pane $session"
  # Open the FIFO read/write so a timeout before the first read cannot strand the writer.
  tmux pipe-pane -t "$session" "exec cat 1<>'$SOCKET_DIR/$session'" || fail "capture pane $session"
done

# Ctrl+S in one pane must not hold up the theme change for every session.
tmux send-keys -t one C-s || fail "pause the first pane"
PATH="$FAKE_BIN:$PATH" HOME="$TEST_HOME" timeout 5 "$ROOT/bin/omarchy-theme-set-tmux" ||
  fail "tmux theme sync finishes with a paused pane"

# Wait for an echoed marker after resume so an empty capture proves the pane was skipped.
declare -A output
tmux send-keys -t one C-q || fail "resume the first pane"
for session in one two; do
  tmux send-keys -t "$session" -l '|' || fail "mark pane $session"
  IFS= read -r -d '|' -t 5 "output[$session]" <>"$SOCKET_DIR/$session" || fail "read pane $session"
done
[[ -z ${output[one]} ]] || fail "the paused pane received output"
[[ ${output[two]} == *$'\e]11;#f4f4f4\a'* ]] || fail "the active pane missed the background color"
pass "tmux theme sync retints the active pane and skips the paused pane"

for target in -g "-t one" "-t two" "-t three"; do
  [[ $(tmux show-environment $target COLORFGBG) == "COLORFGBG=0;15" ]] || fail "tmux theme sync sets a light COLORFGBG ($target)"
done
pass "tmux theme sync sets theme variables globally and in every session"

[[ $(tmux show-options -gv window-style) == "fg=#222222,bg=#f4f4f4" ]] || fail "tmux theme sync sets the window style"
[[ $(tmux show-options -gv window-active-style) == "fg=#222222,bg=#f4f4f4" ]] || fail "tmux theme sync sets the active window style"
[[ $(tmux show-options -gv cursor-colour) == "#111111" ]] || fail "tmux theme sync sets the cursor colour"
pass "tmux theme sync sets window styles and the cursor colour"

(( $(wc -l <"$TMUX_LOG") <= 8 )) || fail "tmux theme sync batches its settings into a few tmux clients" "$(sort "$TMUX_LOG" | uniq -c)"
pass "tmux theme sync batches its settings into a few tmux clients"
