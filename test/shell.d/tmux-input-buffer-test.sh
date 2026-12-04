#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

migration=$ROOT/migrations/1796412375.sh

if [[ -f $migration ]]; then
  pass "the migration exists"
else
  fail "the migration exists" "missing $migration"
fi

test_dir=$(mktemp -d)
trap 'rm -rf -- "$test_dir"' EXIT

# A restart stub that logs, so the test never touches a live tmux server.
stub_dir=$test_dir/bin
mkdir -p "$stub_dir"
restart_log=$test_dir/restarts.log
cat >"$stub_dir/omarchy-restart-tmux" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >>"$restart_log"
STUB
chmod +x "$stub_dir/omarchy-restart-tmux"

export HOME=$test_dir/home
export PATH=$stub_dir:$PATH
mkdir -p "$HOME/.config/tmux"
tmux_config=$HOME/.config/tmux/tmux.conf

run_migration() {
  bash "$migration" >"$test_dir/migration.out" 2>&1 || true
}

count_buffer_lines() {
  grep -c '^set -s input-buffer-size ' "$tmux_config" || true
}

# A pre-quattro config without the buffer raise, ending mid-file like the
# shipped one does.
cat >"$tmux_config" <<'CONF'
set -g prefix C-Space
set -g default-terminal "tmux-256color"
set -g history-limit 50000
CONF

# The migration adds the setting exactly once.
run_migration
if (( $(count_buffer_lines) == 1 )); then
  pass "migration adds the input-buffer-size setting once"
else
  fail "migration adds the input-buffer-size setting once" "found $(count_buffer_lines) occurrences"
fi

# It restarts tmux so a running server picks the option up.
if [[ $(cat "$restart_log") =~ restart ]] || [[ -s $restart_log ]]; then
  pass "migration restarts tmux"
else
  fail "migration restarts tmux" "restart stub never ran"
fi

# Rerunning is a no-op: no duplicate line, no second restart.
run_migration
if (( $(count_buffer_lines) == 1 )); then
  pass "rerunning the migration adds no duplicate"
else
  fail "rerunning the migration adds no duplicate" "found $(count_buffer_lines) occurrences"
fi
if (( $(wc -l <"$restart_log") == 1 )); then
  pass "rerunning the migration does not restart again"
else
  fail "rerunning the migration does not restart again" "$(cat "$restart_log")"
fi

# A config already carrying the setting (any value) is left alone.
printf 'set -s input-buffer-size 33554432\n' >"$tmux_config"
: >"$restart_log"
run_migration
if (( $(count_buffer_lines) == 1 )) && ! grep -q 16777216 "$tmux_config"; then
  pass "a user-set input-buffer-size is kept"
else
  fail "a user-set input-buffer-size is kept" "$(cat "$tmux_config")"
fi

# No tmux config at all must not create one or die.
rm -f "$tmux_config"
run_migration
if [[ ! -e $tmux_config ]]; then
  pass "a missing tmux.conf is left missing"
else
  fail "a missing tmux.conf is left missing"
fi

# New installs get the raise from the shipped config itself.
if grep -q '^set -s input-buffer-size 16777216$' "$ROOT/config/tmux/tmux.conf"; then
  pass "the shipped tmux.conf raises the input buffer"
else
  fail "the shipped tmux.conf raises the input buffer"
fi
