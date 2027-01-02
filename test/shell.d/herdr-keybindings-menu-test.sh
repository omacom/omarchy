#!/bin/bash

set -euo pipefail

test_file=$(realpath -e -- "${BASH_SOURCE[0]}")
source "${test_file%/*}/base-test.sh"

home=$(mktemp -d) || exit 1
trap 'rm -rf "$home"' EXIT
cat >"$home/herdr" <<'STUB'
#!/bin/bash
echo '[keys]
# help = "prefix+?"
# detach = "prefix+d"
# zoom = "prefix+z"
# new_tab = "prefix+c"'
STUB
chmod +x "$home/herdr"
# A mise-selected Python may predate tomllib.
ln -s /usr/bin/false "$home/python3"
cat >"$home/config.toml" <<'CONF'
[keys]
"help" = "f1"
detach = [
  "f2", # alternate
  'f3',
]
zoom = "ctrl+\u0078"
  [ui]
  accent = "blue"
CONF
rows=$(HOME="$home" PATH="$home:$PATH" "$ROOT/bin/omarchy-menu-herdr-keybindings" -p --config "$home/config.toml")
[[ $rows == *F1*Help*F2*' / F3'*Detach*'CTRL + X'*Zoom*'PREFIX + C'* ]] || fail "Herdr overrides use TOML strings, keys and arrays" "$rows"
[[ $rows != *Accent* ]] || fail "an indented table ends Herdr bindings" "$rows"
pass "Herdr guide reads TOML overrides and retains untouched defaults"

for invalid in '[keys' 'keys = [["help", "f4"]]'; do
  echo "$invalid" >"$home/config.toml"
  if error=$(PATH="$home:$PATH" "$ROOT/bin/omarchy-menu-herdr-keybindings" -p --config "$home/config.toml" 2>&1); then
    fail "invalid Herdr config produced bindings" "$error"
  fi
  [[ $error == "$home/config.toml: "?* && $error != *$'\n'* ]] || fail "expected a one-line error naming the config" "$error"
done
pass "Herdr guide identifies invalid config files"
