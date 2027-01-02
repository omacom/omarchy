#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export PATH="$ROOT/bin:$PATH"
export _OMARCHY_ENV_BOOTSTRAPPED=1 BAT_PAGING=never
unset NO_COLOR BAT_OPTS BAT_PAGER PAGER
source "$ROOT/default/bash/envs"

# bat can split a link terminator while highlighting an option argument.
open=$'\e]8;;https://example.org/ls\e\\'
close=$'\e]8;;\e\\'
page=$'LS(1)\n\nOPTIONS\n     --block-size=SIZE\n     Next line'
linked=${page/--block-size=SIZE/"$open--block-size=SIZE$close"}
export BAT_CONFIG_PATH
BAT_CONFIG_PATH=$(mktemp)
trap 'rm -f "$BAT_CONFIG_PATH"' EXIT
echo --color=always >"$BAT_CONFIG_PATH"

out=$(sh -c "$MANPAGER" <<<"${linked/--block-size=SIZE/$'\e[1m--block-size=SIZE\e[0m'}")
colored=$out
plain=${out//"$open"/}
[[ ${plain//"$close"/} == "$(bat -l man -p <<<"$page")" ]] || fail "man pages keep bat highlighting"
[[ $(sed -E $'s/\033\\[[0-9;]*m//g' <<<"$out") == "$linked" ]] ||
  fail "the man page link covers just the option and its argument"
pass "man pages keep OSC 8 links and bat highlighting"

# col expands the tab on the line carrying the closing marker.
span=$'part 1\n\tpart 2'
out=$(printf '%s%s%s\nnext\n' "$open" "$span" "$close" | sh -c "$MANPAGER")
[[ $out == "$(printf '%s\nnext\n' "$span" | col -bx | bat -l man -p)" ]] ||
  fail "an unmappable link leaves neither the next line nor the terminal linked"
pass "man pages drop both ends of an unmappable link"

# A pipe would hide bat's automatic terminal color selection.
echo --color=never >"$BAT_CONFIG_PATH"
python3 -I - "$linked" "$colored" <<'PY'
import os
import signal
import subprocess
import sys
import tty

page, colored = [(arg + "\n").encode() for arg in sys.argv[1:]]

def render(text=page, expected=0, **settings):
  master, slave = os.openpty()
  with os.fdopen(master, "rb", buffering=0) as output, os.fdopen(slave, "wb") as terminal:
    tty.setraw(slave)
    os.set_blocking(master, False)
    env = dict(os.environ, **settings)
    result = subprocess.run([env["MANPAGER"]], input=text, stdout=terminal, env=env,
                            start_new_session=True, timeout=5)
    assert result.returncode == expected, (result.returncode, expected)
    return output.read(4096)

assert render() == page, "bat --color=never"
# On plain pages, bat's configured pager takes precedence over PAGER.
with open(os.environ["BAT_CONFIG_PATH"], "a") as config:
  config.write('--pager="tr a-z A-Z"\n')
for value in ("", 'bad "'):
  assert render(b"plain\n", BAT_PAGING="auto", PAGER=value) == b"PLAIN\n", "configured pager"

os.environ["BAT_CONFIG_PATH"] = os.devnull
assert render() == colored, "automatic color"
assert render(NO_COLOR="1") == page, "NO_COLOR"
assert render(BAT_PAGING="auto", BAT_PAGER="", PAGER="false") == colored, "empty pager"
assert render(BAT_PAGING="auto", BAT_PAGER="bad '") == colored, "malformed BAT_PAGER"
assert render(BAT_PAGING="auto", PAGER='bad "') == colored, "malformed PAGER"

# The viewer leads its own session, so the pager can interrupt it once ready.
interrupt = """python3 -I -c '
import os, signal, sys
assert signal.getsignal(signal.SIGINT) != signal.SIG_IGN
os.kill(os.getpgrp(), signal.SIGINT)
if sys.argv[1:] == ["quit"]:
  signal.signal(signal.SIGINT, signal.SIG_DFL)
  signal.raise_signal(signal.SIGINT)
sys.stdout.buffer.write(sys.stdin.buffer.read())
'"""
for text in (page, b"plain\n"):
  assert render(text, BAT_PAGING="auto", PAGER=interrupt) == render(text), "Ctrl+C while paging"
render(BAT_PAGING="auto", PAGER=interrupt + " quit", expected=-signal.SIGINT)
for code in (2, 130):
  render(BAT_PAGING="auto", PAGER=f"sh -c 'exit {code}'", expected=code)
PY
pass "man pages respect bat colors, pager settings and Ctrl+C"
