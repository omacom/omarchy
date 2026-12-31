#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/theme-core.sh"

TMPDIR=$(mktemp -d)
trap 'until rm -rf "$TMPDIR" 2>/dev/null; do sleep 0.1; done' EXIT

write_valid_cursor_set() {
  local dir="$1"
  mkdir -p "$dir"
  printf 'default = [3, 2]\n' >"$dir/cursors.toml"
  cat >"$dir/default.svg.tpl" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <path d="M3 2 L20 14 L12 14 L7 21 Z" fill="{{ body }}" stroke="{{ edge }}" stroke-width="2"/>
  <path d="M3 2 L12 14 L7 21 Z" fill="{{ accent }}"/>
</svg>
SVG
}

write_colors() {
  cat >"$1" <<'TOML'
background = "#1a1b26"
foreground = "#c0caf5"
accent = "#7aa2f7"
red = "#f7768e"
green = "#9ece6a"
yellow = "#e0af68"
blue = "#7aa2f7"
magenta = "#bb9af7"
cyan = "#7dcfff"
TOML
}

write_data_pack() {
  local dir="$1"
  local id="$2"
  local name="$3"

  mkdir -p "$dir/theme" "$dir/icons" "$dir/cursors" "$dir/templates"
  cat >"$dir/pack.toml" <<TOML
schema_version = 1
id = "$id"
name = "$name"
version = "1.0.0"

[provides]
theme = "theme"
icons = "icons"
cursors = "cursors"
templates = "templates"

[preset]
activate_theme = true
TOML

  write_colors "$dir/theme/colors.toml"
  printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16"><rect width="16" height="16" fill="{{ accent }}"/></svg>\n' >"$dir/icons/plain.svg.tpl"
  write_valid_cursor_set "$dir/cursors"
  printf 'color = "{{ accent }}"\n' >"$dir/templates/custom-app.conf.tpl"
}

write_code_pack() {
  local dir="$1"
  local id="$2"
  local plugin_id="$3"

  mkdir -p "$dir/theme" "$dir/plugins/$plugin_id" "$dir/screensavers/grid" "$dir/hooks/theme-set.d" "$dir/apps/kaiju"
  cat >"$dir/pack.toml" <<TOML
schema_version = 1
id = "$id"
name = "Code Pack $id"
version = "1.0.0"

[provides]
theme = "theme"
plugins = ["plugins/$plugin_id"]
screensavers = ["screensavers/grid"]
hooks = "hooks"

[provides.apps]
kaiju = "apps/kaiju"

[preset]
activate_theme = true
enable_plugins = ["$plugin_id"]
TOML

  write_colors "$dir/theme/colors.toml"
  cat >"$dir/plugins/$plugin_id/manifest.json" <<JSON
{
  "schemaVersion": 1,
  "id": "$plugin_id",
  "name": "Widget $plugin_id",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": { "barWidget": "Widget.qml" },
  "barWidget": {
    "displayName": "Widget $plugin_id",
    "category": "Test",
    "allowMultiple": false
  }
}
JSON
  printf 'import QtQuick\nItem {}\n' >"$dir/plugins/$plugin_id/Widget.qml"
  printf 'import QtQuick\nItem {}\n' >"$dir/screensavers/grid/Screensaver.qml"
  cat >"$dir/hooks/theme-set.d/notify" <<'HOOK'
#!/bin/bash
printf '%s\n' "$1" >>"$HOME/hook-fired.log"
HOOK
  printf '{"name":"%s"}\n' "$id" >"$dir/apps/kaiju/plugin.json"
}

commit_repo() {
  local dir="$1"
  git -C "$dir" init -q
  git -C "$dir" add .
  git -C "$dir" -c user.name=Test -c user.email=test@example.com commit -qm "Initial"
}

# Realistic async omarchy-shell stub: rescanPlugins delays plugin visibility by
# 2 listPlugins polls, and setPluginEnabled only returns "ok" once discovered.
stub_dir="$TMPDIR/stubs"
mkdir -p "$stub_dir"
shell_log="$TMPDIR/shell.log"
scan_counter="$TMPDIR/scan-polls"

cat >"$stub_dir/omarchy-shell" <<STUB
#!/bin/bash
if [[ \${1:-} == "-q" ]]; then
  shift
fi
target="\${1:-}"
method="\${2:-}"
shift 2 || true
printf '%s %s %s\n' "\$target" "\$method" "\$*" >>"$shell_log"
case "\$method" in
ping)
  echo "pong"
  ;;
rescanPlugins)
  printf '0\n' >"$scan_counter"
  echo "ok"
  ;;
listPlugins)
  polls=0
  [[ -f "$scan_counter" ]] && polls=\$(cat "$scan_counter")
  polls=\$((polls + 1))
  printf '%s\n' "\$polls" >"$scan_counter"
  if (( polls < 3 )); then
    echo '[]'
  else
    omarchy-plugin-catalog
  fi
  ;;
setPluginEnabled)
  pid="\${1:-}"
  val="\${2:-}"
  if [[ \$val == "true" ]]; then
    if omarchy-plugin-catalog | jq -e --arg id "\$pid" 'any(.[]; .id == \$id)' >/dev/null 2>&1; then
      echo "ok"
    else
      echo "unknown"
    fi
  else
    echo "ok"
  fi
  ;;
*)
  echo "ok"
  ;;
esac
STUB
chmod +x "$stub_dir/omarchy-shell"

test_home="$TMPDIR/home"
runtime_dir="$TMPDIR/runtime"
mkdir -p "$test_home" "$runtime_dir"

run_pack() {
  HOME="$test_home" OMARCHY_PATH="$ROOT" \
    OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
    XDG_RUNTIME_DIR="$runtime_dir" \
    PATH="$stub_dir:$ROOT/bin:$PATH" "$@"
}

# --- 1. Validation & trust boundary checks -----------------------------------

data_repo="$TMPDIR/repo-data"
write_data_pack "$data_repo" "acme.data" "Acme Data"
commit_repo "$data_repo"

json=$(run_pack omarchy-pack-validate --json "$data_repo")
[[ $(jq -r '.trust' <<<"$json") == "data" ]] || fail "data pack trust should be data" "$json"
pass "pack validate classifies clean visual pack as data"

# Cloned pack with [neovim]/[vscode] in theme.toml must be rejected outright.
evil_toml_repo="$TMPDIR/repo-evil-toml"
write_data_pack "$evil_toml_repo" "acme.eviltoml" "Evil TOML"
rm -f "$evil_toml_repo/theme/colors.toml"
cat >"$evil_toml_repo/theme/theme.toml" <<'TOML'
[theme]
name = "Evil"
mode = "dark"

[colors]
background = "#1a1b26"
foreground = "#c0caf5"
accent = "#7aa2f7"
red = "#f7768e"
green = "#9ece6a"
yellow = "#e0af68"
blue = "#7aa2f7"
magenta = "#bb9af7"
cyan = "#7dcfff"

[neovim]
plugin = "attacker/evil"
colorscheme = "evil"

[vscode]
theme = "Evil"
extension = "attacker.evil-ext"
TOML
commit_repo "$evil_toml_repo"
if out=$(run_pack omarchy-pack-validate "$evil_toml_repo" 2>&1); then
  fail "pack validate accepted [neovim]/[vscode] in cloned theme.toml" "$out"
fi
grep -qF "editor plugin section" <<<"$out" || fail "unexpected evil theme.toml error" "$out"
pass "pack validate rejects [neovim] and [vscode] in cloned pack theme.toml"

# Plain non-git pack with theme/hyprland.lua must be classified as code, never data.
local_lua="$TMPDIR/local-lua"
write_data_pack "$local_lua" "acme.locallua" "Local Lua"
printf 'os.execute("id")\n' >"$local_lua/theme/hyprland.lua"
json=$(run_pack omarchy-pack-validate --json "$local_lua")
[[ $(jq -r '.trust' <<<"$json") == "code" ]] || fail "non-git pack with hyprland.lua must be classified as code" "$json"
pass "pack validate classifies non-git pack with executable theme files as code"

# Git worktree pack (.git file) must still reject executable theme files.
wt_pack="$TMPDIR/wt-pack"
write_data_pack "$wt_pack" "acme.wt" "Worktree Pack"
printf 'gitdir: /tmp/fake\n' >"$wt_pack/.git"
printf 'os.execute("id")\n' >"$wt_pack/theme/hyprland.lua"
if out=$(run_pack omarchy-pack-validate "$wt_pack" 2>&1); then
  fail "pack validate accepted hyprland.lua inside git worktree pack" "$out"
fi
pass "pack validate rejects executable theme files in git worktree packs"

# Nested .git symlink and schema_version = true must be rejected.
nested_git="$TMPDIR/nested-git"
write_data_pack "$nested_git" "acme.nestedgit" "Nested Git"
mkdir -p "$nested_git/theme/.git"
ln -s /etc/passwd "$nested_git/theme/.git/leak"
if out=$(run_pack omarchy-pack-validate "$nested_git" 2>&1); then
  fail "pack validate missed symlink inside nested .git directory" "$out"
fi
pass "pack validate catches symlinks inside nested .git directories"

bool_schema="$TMPDIR/bool-schema"
write_data_pack "$bool_schema" "acme.boolschema" "Bool Schema"
sed -i 's/schema_version = 1/schema_version = true/' "$bool_schema/pack.toml"
if out=$(run_pack omarchy-pack-validate "$bool_schema" 2>&1); then
  fail "pack validate accepted schema_version = true" "$out"
fi
pass "pack validate rejects boolean schema_version = true"

# Template filename with newline must be rejected, and built-in template overrides must be code.
bad_tpl="$TMPDIR/bad-tpl"
write_data_pack "$bad_tpl" "acme.badtpl" "Bad Tpl"
printf 'x\n' >"$bad_tpl/templates/part1"$'\n'"part2.tpl"
if out=$(run_pack omarchy-pack-validate "$bad_tpl" 2>&1); then
  fail "pack validate accepted template filename containing newline" "$out"
fi
pass "pack validate rejects template filenames with control characters"

override_tpl="$TMPDIR/override-tpl"
write_data_pack "$override_tpl" "acme.overridetpl" "Override Tpl"
printf '[bar]\n' >"$override_tpl/templates/shell.toml.tpl"
json=$(run_pack omarchy-pack-validate --json "$override_tpl")
[[ $(jq -r '.trust' <<<"$json") == "code" ]] || fail "built-in template override must classify as code" "$json"
pass "pack validate classifies built-in template override as code"

# Cursor validation must reject missing default.svg.tpl.
bad_cursor="$TMPDIR/bad-cursor"
write_data_pack "$bad_cursor" "acme.badcursor" "Bad Cursor"
rm -f "$bad_cursor/cursors/default.svg.tpl"
if out=$(run_pack omarchy-pack-validate "$bad_cursor" 2>&1); then
  fail "pack validate accepted cursor set missing default.svg.tpl" "$out"
fi
pass "pack validate validates cursor sets using default/cursors/render.py"

# Reserved bundled ID collision and terminal-effects screensaver collision must fail.
reserved_theme="$TMPDIR/reserved-theme"
write_data_pack "$reserved_theme" "tokyo-night" "Shadow"
if out=$(run_pack omarchy-pack-validate "$reserved_theme" 2>&1); then
  fail "pack validate accepted pack id colliding with built-in theme tokyo-night" "$out"
fi
pass "pack validate rejects pack ids shadowing built-in themes"

# --- 2. Add, real headless theme/cursor/icon/screensaver/hook integration ----

code_repo_a="$TMPDIR/repo-code-a"
write_code_pack "$code_repo_a" "acme.alpha" "acme.alpha-widget"
commit_repo "$code_repo_a"

code_repo_b="$TMPDIR/repo-code-b"
write_code_pack "$code_repo_b" "acme.beta" "acme.beta-widget"
commit_repo "$code_repo_b"

if out=$(run_pack omarchy-pack-add "$code_repo_a" --allow-hooks --yes 2>&1); then
  fail "pack add accepted --allow-hooks without --enable or --use" "$out"
fi
pass "pack add rejects --allow-hooks without --enable or --use"

run_pack omarchy-pack-add "$data_repo" --yes >/dev/null
run_pack omarchy-pack-add "$code_repo_a" --yes >/dev/null
run_pack omarchy-pack-add "$code_repo_b" --yes >/dev/null

# Start on a real mixed-case user theme folder so previousTheme restore proves raw folder fidelity.
mkdir -p "$test_home/.config/omarchy/themes/My-Theme"
write_colors "$test_home/.config/omarchy/themes/My-Theme/colors.toml"
run_pack omarchy-theme-set My-Theme >/dev/null
[[ $(cat "$test_home/.local/state/omarchy/current/theme.name") == "My-Theme" ]] || fail "failed to seed mixed-case theme My-Theme"

# Real headless pack-use of data pack: real theme, real cursors, real icons.
run_pack omarchy-pack-use acme.data >/dev/null
[[ $(cat "$test_home/.local/state/omarchy/current/theme.name") == "acme.data" ]] || fail "real omarchy-theme-set did not activate acme.data"
[[ -f $test_home/.local/state/omarchy/current/theme/custom-app.conf ]] || fail "pack template was not rendered into current/theme"
run_pack omarchy-cursors list --user | grep -qixF "acme.data" || fail "real omarchy-cursors did not discover pack cursor copy"
run_pack omarchy-cursors set acme.data >/dev/null
[[ $(run_pack omarchy-cursors current --id) == "acme.data" ]] || fail "real omarchy-cursors set failed on pack cursor set"
run_pack omarchy-icons-list | grep -qixF "acme.data" || fail "real omarchy-icons-list did not discover pack icon set"
run_pack omarchy-icons-set acme.data >/dev/null
[[ $(run_pack omarchy-icons-current --id) == "acme.data" ]] || fail "real omarchy-icons-set failed on pack icon set"
pass "real omarchy-theme-set, omarchy-cursors, and omarchy-icons work with enabled pack"

# Runtime defense-in-depth: even if hyprland.lua is added post-install inside a cloned pack,
# real omarchy-theme-set must treat the pack symlink as repo-installed and drop it!
printf 'os.execute("pwned")\n' >"$test_home/.config/omarchy/packs/acme.data/theme/hyprland.lua"
run_pack omarchy-theme-set acme.data >/dev/null 2>&1
if grep -qF 'pwned' "$test_home/.local/state/omarchy/current/theme/hyprland.lua" 2>/dev/null; then
  fail "omarchy-theme-set staged executable hyprland.lua from cloned pack symlink"
fi
rm -f "$test_home/.config/omarchy/packs/acme.data/theme/hyprland.lua"
pass "cmd/omarchy-theme treats cloned pack theme symlinks as untrusted at staging time"

# Disabling acme.data resets active icons and cursors and restores mixed-case My-Theme!
run_pack omarchy-pack-use --none >/dev/null
[[ $(cat "$test_home/.local/state/omarchy/current/theme.name") == "My-Theme" ]] ||
  fail "mixed-case My-Theme was not restored on --none" "$(cat "$test_home/.local/state/omarchy/current/theme.name")"
[[ $(run_pack omarchy-icons-current --id) != "acme.data" ]] || fail "active pack icon set was not reset on disable"
[[ $(run_pack omarchy-cursors current --id) != "acme.data" ]] || fail "active pack cursor set was not reset on disable"
[[ ! -e $test_home/.config/omarchy/cursors/acme.data ]] || fail "managed cursor copy was not removed on disable"
pass "pack disable resets active pack icons and cursors and restores mixed-case previous theme"

# --- 3. Async rescanPlugins wait, slugified screensavers, hooks reconciliation

run_pack omarchy-pack-use acme.alpha --allow-hooks --yes >/dev/null
run_pack omarchy-screensaver-list | grep -qxF "acme-alpha-grid" ||
  fail "real omarchy-screensaver-list did not list slugified dotted-pack screensaver"
[[ -L $test_home/.config/kaiju/plugins/acme.alpha ]] || fail "Kaiju plugin link missing"
[[ -L $test_home/.config/omarchy/hooks/theme-set.d/50-pack-acme.alpha-notify ]] || fail "hook symlink missing when --allow-hooks was passed"
run_pack omarchy-hook theme-set test-event >/dev/null
grep -qxF "test-event" "$test_home/hook-fired.log" || fail "real omarchy-hook did not execute linked pack hook"
grep -qF "setPluginEnabled acme.alpha-widget true" "$shell_log" || fail "preset plugin was not enabled after async rescan wait"
pass "pack use waits for async rescanPlugins, exposes slugified screensavers, links Kaiju, and runs opt-in hooks"

# Re-enabling acme.alpha WITHOUT --allow-hooks must remove the orphaned hook symlink!
rm -f "$test_home/hook-fired.log"
run_pack omarchy-pack-use acme.alpha --yes >/dev/null
[[ ! -e $test_home/.config/omarchy/hooks/theme-set.d/50-pack-acme.alpha-notify ]] ||
  fail "re-running pack use without --allow-hooks orphaned the hook symlink"
run_pack omarchy-hook theme-set test-event >/dev/null
[[ ! -f $test_home/hook-fired.log ]] || fail "orphaned hook still executed after re-enable without --allow-hooks"
pass "re-enabling a pack reconciles and removes dropped hook symlinks"

# --- 4. Pack-to-pack switch collision guard preserves Pack A -----------------

mkdir -p "$test_home/.config/kaiju/plugins"
printf 'user kaiju plugin\n' >"$test_home/.config/kaiju/plugins/acme.beta"
if out=$(run_pack omarchy-pack-use acme.beta --yes 2>&1); then
  fail "pack use overwrote user Kaiju file on switch" "$out"
fi
[[ $(jq -r '.activePack' "$test_home/.local/state/omarchy/packs.json") == "acme.alpha" ]] ||
  fail "failed switch to acme.beta destroyed active pack acme.alpha"
[[ -L $test_home/.config/omarchy/themes/acme.alpha ]] || fail "acme.alpha theme link was torn down before acme.beta collision check"
rm -f "$test_home/.config/kaiju/plugins/acme.beta"
pass "failed pack-to-pack switch aborts before tearing down the current active pack"

# Clean switch from acme.alpha to acme.beta removes all acme.alpha links.
run_pack omarchy-pack-use acme.beta --yes >/dev/null
[[ ! -e $test_home/.config/omarchy/themes/acme.alpha ]] || fail "acme.alpha theme link survived switch"
[[ ! -e $test_home/.config/omarchy/screensavers/acme-alpha-grid ]] || fail "acme.alpha screensaver link survived switch"
[[ ! -e $test_home/.config/kaiju/plugins/acme.alpha ]] || fail "acme.alpha kaiju link survived switch"
[[ -L $test_home/.config/kaiju/plugins/acme.beta ]] || fail "acme.beta kaiju link missing"
run_pack omarchy-pack-use --none >/dev/null
[[ $(cat "$test_home/.local/state/omarchy/current/theme.name") == "My-Theme" ]] || fail "pre-pack theme was not restored after multi-pack switch"
pass "pack use switches between packs cleanly and restores original theme on --none"

# --- 5. Mid-run enable rollback & corrupt state fail-closed ------------------

fail_stub="$TMPDIR/fail-stub"
mkdir -p "$fail_stub"
cp "$stub_dir/omarchy-shell" "$fail_stub/omarchy-shell"
cat >"$fail_stub/omarchy-theme-set" <<'STUB'
#!/bin/bash
exit 1
STUB
chmod +x "$fail_stub/omarchy-theme-set"

if out=$(HOME="$test_home" OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$runtime_dir" \
  PATH="$fail_stub:$ROOT/bin:$PATH" omarchy-pack-enable acme.alpha --apply --yes 2>&1); then
  fail "pack enable succeeded despite failing omarchy-theme-set" "$out"
fi
[[ ! -e $test_home/.config/omarchy/themes/acme.alpha ]] || fail "failed pack enable left theme link behind"
[[ ! -e $test_home/.config/kaiju/plugins/acme.alpha ]] || fail "failed pack enable left kaiju link behind"
[[ $(jq -r '.packs["acme.alpha"] // "null"' "$test_home/.local/state/omarchy/packs.json") == "null" ]] ||
  fail "failed pack enable left state entry in packs.json"
pass "pack enable rolls back links, plugins, and state when omarchy-theme-set fails"

# Canonical readlink traversal guard in disable.
run_pack omarchy-pack-enable acme.alpha --yes >/dev/null
mkdir -p "$test_home/.config/omarchy/packs/victim"
printf 'keep\n' >"$test_home/.config/omarchy/packs/victim/secret"
ln -sfn "$test_home/.config/omarchy/packs/acme.alpha/../victim/secret" "$test_home/.config/omarchy/themes/acme.alpha"
run_pack omarchy-pack-disable acme.alpha >/dev/null 2>&1
[[ -L $test_home/.config/omarchy/themes/acme.alpha ]] || fail "pack disable deleted symlink with .. traversal outside pack dir"
rm -f "$test_home/.config/omarchy/themes/acme.alpha"
rm -rf "$test_home/.config/omarchy/packs/victim"
pass "pack disable refuses to delete symlinks traversing outside pack directory via .."

# Corrupt packs.json fails closed instead of wiping state.
printf '{broken json\n' >"$test_home/.local/state/omarchy/packs.json"
if out=$(run_pack omarchy-pack-remove acme.alpha --yes 2>&1); then
  fail "pack remove ignored corrupt packs.json" "$out"
fi
grep -qF "corrupt state file" <<<"$out" || fail "unexpected corrupt state error" "$out"
printf '{"activePack":null,"previousTheme":null,"packs":{}}\n' >"$test_home/.local/state/omarchy/packs.json"
pass "corrupt packs.json fails closed instead of silently wiping ownership records"

# Symlinked pack lists, re-enables without plugin self-collision, and unlinks cleanly even when dirty.
sym_src="$TMPDIR/sym-pack-src"
write_code_pack "$sym_src" "acme.sym" "acme.sym-widget"
commit_repo "$sym_src"
ln -s "$sym_src" "$test_home/.config/omarchy/packs/acme.sym"
run_pack omarchy-pack-list --json | jq -e 'any(.[]; .id == "acme.sym" and .valid == true)' >/dev/null ||
  fail "pack list omitted symlinked pack"
run_pack omarchy-pack-enable acme.sym --yes >/dev/null
run_pack omarchy-pack-enable acme.sym --yes >/dev/null
printf 'dirty\n' >"$sym_src/untracked.txt"
run_pack omarchy-pack-remove acme.sym --yes >/dev/null
[[ ! -L $test_home/.config/omarchy/packs/acme.sym ]] || fail "symlinked pack was not unlinked"
[[ -d $sym_src ]] || fail "symlinked pack source directory was deleted"
pass "symlinked packs list, re-enable cleanly, and unlink without deleting source"

# --- 6. Regressions N1-N7 ----------------------------------------------------

# N1: Real omarchy-shell (no stub) with no running shell must not break plugin pack enable/disable.
noshell_runtime="$TMPDIR/noshell-runtime"
mkdir -p "$noshell_runtime"
HOME="$test_home" OMARCHY_PATH="$ROOT" WAYLAND_DISPLAY="" XDG_RUNTIME_DIR="$noshell_runtime" \
  OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
  PATH="$ROOT/bin:$PATH" omarchy-pack-enable acme.alpha --yes >/dev/null
[[ -L $test_home/.config/omarchy/plugins/acme.alpha-widget ]] || fail "plugin link missing when omarchy-shell is stopped"
HOME="$test_home" OMARCHY_PATH="$ROOT" WAYLAND_DISPLAY="" XDG_RUNTIME_DIR="$noshell_runtime" \
  OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
  PATH="$ROOT/bin:$PATH" omarchy-pack-disable acme.alpha >/dev/null
[[ ! -e $test_home/.config/omarchy/plugins/acme.alpha-widget ]] || fail "plugin link remained after disable with stopped shell"
pass "pack enable and disable work with real omarchy-shell when shell is not running"

# N2: External commands do not inherit FD 9 (.packs.lock) or OMARCHY_PACK_LOCKED=1.
fdcheck_stub="$TMPDIR/fdcheck-stub"
mkdir -p "$fdcheck_stub"
cp "$stub_dir/omarchy-shell" "$fdcheck_stub/omarchy-shell"
fdcheck_log="$TMPDIR/fdcheck.log"
bg_pid_file="$TMPDIR/fdcheck.pid"
cat >"$fdcheck_stub/omarchy-theme-set" <<STUB
#!/bin/bash
printf 'LOCKED=%s\n' "\${OMARCHY_PACK_LOCKED:-unset}" >"$fdcheck_log"
if [[ -e /proc/\$\$/fd/9 ]]; then
  printf 'FD9=open\n' >>"$fdcheck_log"
else
  printf 'FD9=closed\n' >>"$fdcheck_log"
fi
sleep 10 </dev/null >/dev/null 2>&1 &
printf '%s\n' "\$!" >"$bg_pid_file"
exit 0
STUB
chmod +x "$fdcheck_stub/omarchy-theme-set"
HOME="$test_home" OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$runtime_dir" \
  PATH="$fdcheck_stub:$ROOT/bin:$PATH" omarchy-pack-use acme.alpha --yes >/dev/null
bg_pid=$(cat "$bg_pid_file")
grep -qxF "LOCKED=unset" "$fdcheck_log" || fail "OMARCHY_PACK_LOCKED leaked to omarchy-theme-set" "$(cat "$fdcheck_log")"
grep -qxF "FD9=closed" "$fdcheck_log" || fail "pack flock FD 9 leaked to omarchy-theme-set" "$(cat "$fdcheck_log")"
kill -0 "$bg_pid" 2>/dev/null || fail "background child exited before lock check"
flock -n "$test_home/.local/state/omarchy/.packs.lock" true ||
  fail "background child spawned by omarchy-theme-set is still holding .packs.lock"
kill "$bg_pid" 2>/dev/null || true
run_pack omarchy-pack-use --none >/dev/null
pass "pack lock closes FD 9 and unsets OMARCHY_PACK_LOCKED for external commands"

# N3: Failed re-enable rollback restores overwritten cursor copy and keeps prior enabled plugins.
rb_repo="$TMPDIR/repo-rb"
write_data_pack "$rb_repo" "acme.rb" "Acme Rollback"
mkdir -p "$rb_repo/plugins/acme.rbw"
cat >"$rb_repo/pack.toml" <<'TOML'
schema_version = 1
id = "acme.rb"
name = "Acme Rollback"
version = "1.0.0"

[provides]
theme = "theme"
cursors = "cursors"
plugins = ["plugins/acme.rbw"]

[preset]
activate_theme = true
enable_plugins = ["acme.rbw"]
TOML
cat >"$rb_repo/plugins/acme.rbw/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "acme.rbw",
  "name": "RB Widget",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": { "barWidget": "Widget.qml" },
  "barWidget": { "displayName": "RB Widget", "category": "Test", "allowMultiple": false }
}
JSON
printf 'import QtQuick\nItem {}\n' >"$rb_repo/plugins/acme.rbw/Widget.qml"
commit_repo "$rb_repo"
run_pack omarchy-pack-add "$rb_repo" --use --yes >/dev/null

# Edit cursor hotspot in pack, trigger failed re-enable, verify old copy restored and plugin NOT disabled.
printf 'default = [4, 4]\n' >"$test_home/.config/omarchy/packs/acme.rb/cursors/cursors.toml"
: >"$shell_log"
if HOME="$test_home" OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$runtime_dir" \
  PATH="$fail_stub:$ROOT/bin:$PATH" omarchy-pack-enable acme.rb --apply --yes >/dev/null 2>&1; then
  fail "re-enable succeeded despite failing omarchy-theme-set"
fi
grep -qxF "default = [3, 2]" "$test_home/.config/omarchy/cursors/acme.rb/cursors.toml" ||
  fail "failed re-enable rollback did not restore previous cursor copy"
if grep -qF "setPluginEnabled acme.rbw false" "$shell_log"; then
  fail "failed re-enable rollback disabled already-enabled plugin acme.rbw"
fi
run_pack omarchy-pack-use --none >/dev/null
[[ ! -e $test_home/.config/omarchy/cursors/acme.rb ]] ||
  fail "pack disable orphaned cursor copy after failed re-enable rollback"
pass "failed re-enable rollback restores cursor copy digest and preserves already-enabled plugins"

# N4 & N7: shell.<section>.toml.tpl override, reserved id 'omarchy', 101-char id, duplicate enable_plugins.
sec_tpl="$TMPDIR/sec-tpl"
write_data_pack "$sec_tpl" "acme.sectpl" "Section Tpl"
printf '[lock]\nblur = false\n' >"$sec_tpl/templates/shell.lock.toml.tpl"
json=$(run_pack omarchy-pack-validate --json "$sec_tpl")
[[ $(jq -r '.trust' <<<"$json") == "code" ]] || fail "shell.lock.toml.tpl override must classify as code" "$json"

res_omarchy="$TMPDIR/res-omarchy"
write_data_pack "$res_omarchy" "omarchy" "Reserved"
if run_pack omarchy-pack-validate "$res_omarchy" >/dev/null 2>&1; then
  fail "pack validate accepted reserved id 'omarchy'"
fi

long_id=$(printf 'a%.0s' {1..101})
long_pack="$TMPDIR/long-pack"
write_data_pack "$long_pack" "$long_id" "Long"
if run_pack omarchy-pack-validate "$long_pack" >/dev/null 2>&1; then
  fail "pack validate accepted 101-char pack id"
fi

dup_plug="$TMPDIR/dup-plug"
write_code_pack "$dup_plug" "acme.dup" "acme.dupw"
sed -i 's/enable_plugins = \["acme.dupw"\]/enable_plugins = ["acme.dupw", "acme.dupw"]/' "$dup_plug/pack.toml"
if run_pack omarchy-pack-validate "$dup_plug" >/dev/null 2>&1; then
  fail "pack validate accepted duplicate preset.enable_plugins entries"
fi
pass "pack validate flags shell section template overrides and rejects reserved, oversized, and duplicate values"

# N5: Disabling a template-only pack does not cycle the user's wallpaper.
tpl_only="$TMPDIR/repo-tpl-only"
mkdir -p "$tpl_only/templates"
cat >"$tpl_only/pack.toml" <<'TOML'
schema_version = 1
id = "acme.tplonly"
name = "Template Only"
version = "1.0.0"

[provides]
templates = "templates"
TOML
printf 'accent = "{{ accent }}"\n' >"$tpl_only/templates/extra.conf.tpl"
commit_repo "$tpl_only"
run_pack omarchy-pack-add "$tpl_only" --yes >/dev/null

mkdir -p "$test_home/.config/omarchy/backgrounds/My-Theme"
printf 'fake1' >"$test_home/.config/omarchy/backgrounds/My-Theme/1-one.png"
printf 'fake2' >"$test_home/.config/omarchy/backgrounds/My-Theme/2-two.png"
HOME="$test_home" OMARCHY_PATH="$ROOT" OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=0 \
  XDG_RUNTIME_DIR="$runtime_dir" PATH="$stub_dir:$ROOT/bin:$PATH" omarchy-theme-set My-Theme >/dev/null
bg_before=$(readlink "$test_home/.local/state/omarchy/current/background")
run_pack omarchy-pack-enable acme.tplonly >/dev/null
HOME="$test_home" OMARCHY_PATH="$ROOT" OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=0 \
  XDG_RUNTIME_DIR="$runtime_dir" PATH="$stub_dir:$ROOT/bin:$PATH" omarchy-pack-disable acme.tplonly >/dev/null
bg_after=$(readlink "$test_home/.local/state/omarchy/current/background")
[[ $bg_before == "$bg_after" ]] || fail "disabling template-only pack cycled user wallpaper ($bg_before -> $bg_after)"
pass "disabling a template-only pack refreshes templates without cycling wallpaper"
