#!/bin/bash

set -euo pipefail

test_file=$(realpath -e -- "${BASH_SOURCE[0]}")
source "${test_file%/*}/base-test.sh"
require_command tmux

home=$(mktemp -d) || exit 1
trap 'rm -rf "$home"' EXIT
export HOME=$home
menu="$ROOT/bin/omarchy-menu-tmux-keybindings"

cat >"$home/tmux.conf" <<'CONF'
setw -g mode-keys emacs
bind -N Dash M-- display-message dash
bind -N Backslash '\' display-message slash
bind -n -N Root F8 display-message root
bind -T copy-mode -N Emacs e display-message emacs
bind -T copy-mode-vi -N Vi v display-message vi
CONF
rows=$("$menu" -p --config "$home/tmux.conf")
[[ $rows == *'PREFIX + ALT + -'* && $rows == *'PREFIX + \'* ]] || fail "tmux punctuation survives formatting" "$rows"
[[ $rows == *"→ Backslash"* && $rows == *"→ Dash"* ]] || fail "literal keys retain their notes" "$rows"
[[ $rows == *'COPY MODE + e'* && $rows != *'COPY MODE + v'* ]] || fail "copy mode follows mode-keys" "$rows"

sed -i '1d' "$home/tmux.conf"
rows=$(env -u VISUAL EDITOR=nano "$menu" -p --config "$home/tmux.conf")
[[ $rows == *'COPY MODE + e'* ]] || fail "non-vi editor selects emacs" "$rows"
rows=$(env -u VISUAL EDITOR=vi "$menu" -p --config "$home/tmux.conf")
[[ $rows == *'COPY MODE + v'* ]] || fail "a changed editor invalidates the cached copy table" "$rows"
rows=$(VISUAL= EDITOR=vi "$menu" -p --config "$home/tmux.conf")
[[ $rows == *'COPY MODE + e'* ]] || fail "an empty VISUAL overrides EDITOR even with a cached vi table" "$rows"
echo 'bind -T mode-keys a display-message hello' >>"$home/tmux.conf"
rows=$(VISUAL=vi EDITOR=nano "$menu" -p --config "$home/tmux.conf")
[[ $rows == *'COPY MODE + v'* ]] || fail "a custom table cannot change the active copy mode" "$rows"

echo 'bind -N Help h display-message help' >"$home/tmux.conf"
rows=$("$menu" -p --config "$home/tmux.conf")
[[ $rows == *'PREFIX + h'* ]] || fail "empty tables do not discard prefix bindings" "$rows"
echo 'bind -r -n F8 display-message repeatable' >"$home/tmux.conf"
rows=$("$menu" -p --config "$home/tmux.conf")
[[ $rows == *'F8 '*'→ display-message repeatable'* ]] || fail "a repeatable root binding without a note shows its command" "$rows"
pass "tmux guide shows literal keys and the active copy table"

echo 'not-a-tmux-command' >"$home/bad.conf"
for config in missing.conf bad.conf; do
  if "$menu" -p --config "$home/$config" >/dev/null 2>&1; then
    fail "an explicit $config must fail instead of returning a successful listing"
  fi
done
pass "tmux guide rejects missing and invalid explicit configs"

touch "$home/empty.conf"
for guide in "$menu" "$ROOT/bin/omarchy-menu-herdr-keybindings"; do
  for arg in --bogus --config; do
    if "$guide" -p "$arg" --config "$home/empty.conf" >"$home/out" 2>"$home/err"; then
      fail "${guide##*/} rejects $arg before a valid config"
    fi
    [[ ! -s $home/out && -s $home/err ]] || fail "invalid arguments only print an error"
  done
done
if "$ROOT/bin/omarchy-menu-herdr-keybindings" -p --config "$home/missing.toml" >/dev/null 2>&1; then
  fail "an explicit missing Herdr config must not show defaults"
fi
pass "keybinding menus reject invalid arguments before listing bindings"
