#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

home="$test_tmp/home"
theme="$home/.local/state/omarchy/current/theme"
vault="$test_tmp/vault"
mkdir -p "$theme" "$home/.t3/userdata" "$home/.config/obsidian" "$vault/.obsidian" "$test_tmp/stubs"
printf '{"vaults":{"one":{"path":"%s"}}}\n' "$vault" >"$home/.config/obsidian/obsidian.json"
printf '#!/bin/bash\necho %s\n' "'{\"int\":8}'" >"$test_tmp/stubs/hyprctl"
chmod +x "$test_tmp/stubs/hyprctl"

printf '{"name":"Omarchy"}\n' >"$theme/t3code.json"
printf 'body { color: #abcdef; }\n' >"$theme/t3code.css"
printf 'body { color: #fedcba; }\n' >"$theme/obsidian.css"

set_apps() {
  for app in t3code obsidian; do
    HOME="$home" T3CODE_HOME="$home/.t3" XDG_RUNTIME_DIR="$test_tmp" PATH="$test_tmp/stubs:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-$app" || fail "omarchy-theme-set-$app succeeds ($1)"
  done
  t3code_css=$(jq -r .css "$home/.t3/userdata/themes/omarchy.json")
  obsidian_css=$(<"$vault/.obsidian/themes/Omarchy/theme.css")
}

# A theme generated before theme.css existed still reaches both apps.
set_apps "without theme.css"
[[ $t3code_css == *"color: #abcdef"* && $t3code_css == *"--omarchy-radius: 8px"* ]] || fail "T3 Code takes a theme generated before theme.css"
[[ $obsidian_css == "body { color: #fedcba; }" ]] || fail "Obsidian takes a theme generated before theme.css"
pass "CSS apps take a theme generated before theme.css"

printf ':root { --omarchy-red: #ff0000; }\n' >"$theme/theme.css"
set_apps "with theme.css"
[[ $t3code_css == *"--omarchy-red: #ff0000; }"$'\n'"body { color: #abcdef; }" ]] || fail "T3 Code gets theme.css ahead of its own CSS"
[[ $obsidian_css == ":root { --omarchy-red: #ff0000; }"$'\n'"body { color: #fedcba; }" ]] || fail "Obsidian gets theme.css ahead of its own CSS"
pass "CSS apps get theme.css ahead of their own CSS"
