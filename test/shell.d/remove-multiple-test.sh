#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

cat >"$tmp/omarchy-i18n" <<'STUB'
#!/bin/bash
echo "$1"
STUB
chmod +x "$tmp/omarchy-i18n"

# --- Batch removal runs every selected action -------------------------------

batch="$tmp/batch"
mkdir -p "$batch"

cat >"$batch/catalog.json" <<'JSON'
[
  {"key":"remove.x.first","display":"Group — First","when":"true","action":"omarchy-remove-app First omarchy-remove-x first"},
  {"key":"remove.x.second","display":"Group — Second","when":"true","action":"omarchy-remove-app Second omarchy-remove-x second"},
  {"key":"remove.development.ruby","display":"Development — Ruby on Rails","when":"true","action":"omarchy-launch-floating-terminal-with-presentation 'omarchy-remove-dev-env ruby'"},
  {"key":"remove.x.hidden","display":"Group — Hidden","when":"false","action":"omarchy-remove-app Hidden omarchy-remove-x hidden"}
]
JSON

# Answer with every installed row only when the caller passes --multiple, so
# the test fails when the picker is opened in single-select mode.
cat >"$batch/omarchy-menu-select" <<STUB
#!/bin/bash
printf '%s\n' "\$@" >"$batch/args"
multiple=0
for arg in "\$@"; do
  [[ \$arg == --multiple ]] && multiple=1
done
if (( multiple )); then
  printf '["Group — First", "Group — Second", "Development — Ruby on Rails"]\n'
else
  printf '["Group — First"]\n'
fi
STUB

cat >"$batch/omarchy-remove-app" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >>"$batch/action"
STUB

cat >"$batch/omarchy-remove-dev-env" <<STUB
#!/bin/bash
printf 'dev-env %s\n' "\$*" >>"$batch/action"
STUB

chmod +x "$batch/omarchy-menu-select" "$batch/omarchy-remove-app" "$batch/omarchy-remove-dev-env"

OMARCHY_REMOVE_CATALOG="$batch/catalog.json" OMARCHY_PATH="$ROOT" PATH="$batch:$tmp:$PATH" \
  "$ROOT/bin/omarchy-remove-multiple" || fail "omarchy-remove-multiple exits cleanly"

# All three selected rows run, in selection order; the quoted development
# action loses its terminal wrapper and surrounding quotes before it runs.
expected=$'First omarchy-remove-x first\nSecond omarchy-remove-x second\ndev-env ruby'
if [[ $(cat "$batch/action" 2>/dev/null) == "$expected" ]]; then
  pass "remove-multiple runs every selected removal action"
else
  fail "remove-multiple runs every selected removal action" "$(cat "$batch/action" 2>/dev/null || echo nothing)"
fi

if grep -qx -- '--multiple' "$batch/args"; then
  pass "remove-multiple opens the picker in multi-select mode"
else
  fail "remove-multiple opens the picker in multi-select mode"
fi

if ! grep -q 'Group — Hidden' "$batch/args"; then
  pass "remove-multiple lists only installed entries"
else
  fail "remove-multiple lists only installed entries"
fi

# --- Dependent removals run before the rows that depend on them -------------

order="$tmp/order"
mkdir -p "$order"

cat >"$order/catalog.json" <<'JSON'
[
  {"key":"remove.ai.cli.claude","display":"Ai Cli — Claude Code","when":"true","action":"omarchy-remove-app Cli omarchy-remove-ai-cli claude"},
  {"key":"remove.ai.service.claude","display":"Ai Service — Claude Code","when":"true","action":"omarchy-remove-app Service omarchy-remove-ai-service claude"},
  {"key":"remove.development.php.php","display":"Development Php — PHP","when":"true","action":"omarchy-remove-app Php omarchy-remove-dev-env php"},
  {"key":"remove.development.php.laravel","display":"Development Php — Laravel","when":"true","action":"omarchy-remove-app Laravel omarchy-remove-dev-env laravel"},
  {"key":"remove.development.elixir.elixir","display":"Development Elixir — Elixir","when":"true","action":"omarchy-remove-app Elixir omarchy-remove-dev-env elixir"},
  {"key":"remove.development.elixir.phoenix","display":"Development Elixir — Phoenix","when":"true","action":"omarchy-remove-app Phoenix omarchy-remove-dev-env phoenix"}
]
JSON

# The picker returns checked rows in catalog order: the CLI before its service,
# PHP before Laravel, and Elixir before Phoenix, the opposite of the order
# their removals require.
cat >"$order/omarchy-menu-select" <<'STUB'
#!/bin/bash
printf '["Ai Cli — Claude Code", "Ai Service — Claude Code", "Development Php — PHP", "Development Php — Laravel", "Development Elixir — Elixir", "Development Elixir — Phoenix"]\n'
STUB

cat >"$order/omarchy-remove-app" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >>"$order/action"
STUB

chmod +x "$order/omarchy-menu-select" "$order/omarchy-remove-app"

OMARCHY_REMOVE_CATALOG="$order/catalog.json" OMARCHY_PATH="$ROOT" PATH="$order:$tmp:$PATH" \
  "$ROOT/bin/omarchy-remove-multiple" || fail "omarchy-remove-multiple exits cleanly for ordered removals"

# Services run before their AI CLIs, Laravel before PHP, and Phoenix before
# Elixir, regardless of the order the picker returned the rows in.
expected=$'Service omarchy-remove-ai-service claude\nLaravel omarchy-remove-dev-env laravel\nPhoenix omarchy-remove-dev-env phoenix\nCli omarchy-remove-ai-cli claude\nPhp omarchy-remove-dev-env php\nElixir omarchy-remove-dev-env elixir'
if [[ $(cat "$order/action" 2>/dev/null) == "$expected" ]]; then
  pass "remove-multiple removes services, Laravel, and Phoenix before the rows that need them"
else
  fail "remove-multiple removes services, Laravel, and Phoenix before the rows that need them" "$(cat "$order/action" 2>/dev/null || echo nothing)"
fi

# --- The Phoenix row tracks its Mix archive, not the Elixir install --------

# Phoenix used to be gated on the Elixir mise install, so a removed Phoenix
# stayed listed while Elixir remained, and a phx_new archive orphaned by an
# Elixir-first removal lost its only menu entry. The row must follow the
# archive that omarchy-remove-dev-env phoenix actually deletes.
phoenix_when=$(jq -r '.[] | select(.key == "remove.development.elixir.phoenix") | .when' \
  "$ROOT/default/omarchy/remove-catalog.json")

phx_home="$tmp/phx-home"
mkdir -p "$phx_home/.mix/archives/phx_new-1.7.10" "$phx_home/.local/share/mise/installs/elixir"

if HOME="$phx_home" bash -c "$phoenix_when" >/dev/null 2>&1; then
  pass "remove-multiple lists Phoenix while its Mix archive exists"
else
  fail "remove-multiple lists Phoenix while its Mix archive exists"
fi

rm -rf "$phx_home/.mix/archives/phx_new-1.7.10"
if HOME="$phx_home" bash -c "$phoenix_when" >/dev/null 2>&1; then
  fail "remove-multiple hides Phoenix once its Mix archive is removed" "row still listed with Elixir installed"
else
  pass "remove-multiple hides Phoenix once its Mix archive is removed"
fi

mkdir -p "$phx_home/.mix/archives/phx_new-1.7.10"
rm -rf "$phx_home/.local/share/mise/installs/elixir"
if HOME="$phx_home" bash -c "$phoenix_when" >/dev/null 2>&1; then
  pass "remove-multiple keeps Phoenix listed after Elixir was removed first"
else
  fail "remove-multiple keeps Phoenix listed after Elixir was removed first" "orphaned archive has no menu entry"
fi

if grep -q '"remove.development.elixir.phoenix".*phx_new' "$ROOT/default/omarchy/omarchy-menu.jsonc"; then
  pass "the Remove menu gates Phoenix on the Mix archive too"
else
  fail "the Remove menu gates Phoenix on the Mix archive too"
fi

pass "omarchy-remove-multiple"
