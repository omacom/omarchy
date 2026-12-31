#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

write_data_pack() {
  local dir="$1"
  local id="$2"
  local name="$3"

  mkdir -p "$dir/theme" "$dir/icons" "$dir/cursors" "$dir/templates" "$dir/screensavers/plasma"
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
screensavers = ["screensavers/plasma"]

[preset]
activate_theme = true
TOML

  cat >"$dir/theme/colors.toml" <<'TOML'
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
  printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16"></svg>\n' >"$dir/icons/app.svg"
  printf 'default = [3, 2]\n' >"$dir/cursors/cursors.toml"
  printf 'color = "{{ accent }}"\n' >"$dir/templates/custom-app.conf.tpl"
  printf 'void main() {}\n' >"$dir/screensavers/plasma/screensaver.frag"
}

write_code_pack() {
  local dir="$1"
  local id="$2"
  local plugin_id="$3"

  mkdir -p "$dir/theme" "$dir/plugins/$plugin_id" "$dir/hooks/theme-set.d" "$dir/apps/kaiju"
  cat >"$dir/pack.toml" <<TOML
schema_version = 1
id = "$id"
name = "Code Pack $id"
version = "1.0.0"

[provides]
theme = "theme"
plugins = ["plugins/$plugin_id"]
hooks = "hooks"

[provides.apps]
kaiju = "apps/kaiju"

[preset]
activate_theme = true
enable_plugins = ["$plugin_id"]
TOML

  cat >"$dir/theme/colors.toml" <<'TOML'
background = "#11111b"
foreground = "#cdd6f4"
accent = "#89b4fa"
red = "#f38ba8"
green = "#a6e3a1"
yellow = "#f9e2af"
blue = "#89b4fa"
magenta = "#cba6f7"
cyan = "#94e2d5"
TOML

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
  printf '#!/bin/bash\necho hook\n' >"$dir/hooks/theme-set.d/notify"
  printf '{"name":"%s"}\n' "$id" >"$dir/apps/kaiju/plugin.json"
}

commit_repo() {
  local dir="$1"
  git -C "$dir" init -q
  git -C "$dir" add .
  git -C "$dir" -c user.name=Test -c user.email=test@example.com commit -qm "Initial"
}

stub_dir="$TMPDIR/stubs"
mkdir -p "$stub_dir"
shell_log="$TMPDIR/shell.log"
theme_log="$TMPDIR/theme.log"
theme_file="$TMPDIR/current-theme"
printf 'tokyo-night\n' >"$theme_file"

cat >"$stub_dir/omarchy-shell" <<STUB
#!/bin/bash
printf '%s\n' "\$*" >>"$shell_log"
exit 0
STUB

cat >"$stub_dir/omarchy-theme-current" <<STUB
#!/bin/bash
cat "$theme_file"
STUB

cat >"$stub_dir/omarchy-theme-set" <<STUB
#!/bin/bash
printf '%s\n' "\$1" >"$theme_file"
printf '%s\n' "\$1" >>"$theme_log"
STUB

chmod +x "$stub_dir"/*

run_pack() {
  HOME="$test_home" OMARCHY_PATH="$ROOT" PATH="$stub_dir:$ROOT/bin:$PATH" "$@"
}

test_home="$TMPDIR/home"
mkdir -p "$test_home"

# --- Validation and trust classification -------------------------------------

data_repo="$TMPDIR/repo-data"
write_data_pack "$data_repo" "acme.data" "Acme Data"
commit_repo "$data_repo"

json=$(run_pack omarchy-pack-validate --json "$data_repo")
[[ $(jq -r '.trust' <<<"$json") == "data" ]] || fail "data pack trust should be data" "$json"
pass "pack validate classifies visual-only pack as data"

code_repo_a="$TMPDIR/repo-code-a"
write_code_pack "$code_repo_a" "acme.alpha" "acme.alpha-widget"
commit_repo "$code_repo_a"

json=$(run_pack omarchy-pack-validate --json "$code_repo_a")
[[ $(jq -r '.trust' <<<"$json") == "code" ]] || fail "code pack trust should be code" "$json"
[[ $(jq -r '.unsafeComponents | map(.kind) | sort | join(",")' <<<"$json") == "app-kaiju,hook,plugin" ]] ||
  fail "code pack lists every executable component" "$json"
pass "pack validate classifies code-bearing pack and lists unsafe components"

# Reject symlinks inside a pack.
bad_symlink="$TMPDIR/bad-symlink"
write_data_pack "$bad_symlink" "acme.symlink" "Bad Symlink"
ln -s /etc/passwd "$bad_symlink/theme/leak"
if out=$(run_pack omarchy-pack-validate "$bad_symlink" 2>&1); then
  fail "pack validate accepted a symlink inside the pack" "$out"
fi
grep -qF "symlinks are not allowed" <<<"$out" || fail "unexpected symlink error" "$out"
pass "pack validate rejects symlinks inside a pack"

# Reject executable files in a cloned pack theme.
bad_theme="$TMPDIR/bad-theme"
write_data_pack "$bad_theme" "acme.badtheme" "Bad Theme"
printf 'os.execute("id")\n' >"$bad_theme/theme/hyprland.lua"
commit_repo "$bad_theme"
if out=$(run_pack omarchy-pack-validate "$bad_theme" 2>&1); then
  fail "pack validate accepted hyprland.lua inside a cloned pack theme" "$out"
fi
grep -qF "may not ship executable file" <<<"$out" || fail "unexpected cloned theme error" "$out"
pass "pack validate rejects executable files in a cloned pack theme"

# Reject reserved omarchy.* pack ids.
bad_id="$TMPDIR/bad-id"
write_data_pack "$bad_id" "omarchy.reserved" "Reserved"
if out=$(run_pack omarchy-pack-validate "$bad_id" 2>&1); then
  fail "pack validate accepted reserved omarchy.* id" "$out"
fi
grep -qF "reserved omarchy.* namespace" <<<"$out" || fail "unexpected reserved id error" "$out"
pass "pack validate rejects reserved omarchy.* ids"

# --- Add, trust gating, and git URL check ------------------------------------

if out=$(run_pack omarchy-pack-add "ext::sh -c id" --yes 2>&1); then
  fail "pack add accepted ext:: transport helper" "$out"
fi
pass "pack add rejects unsafe git transport helpers"

# Code pack requires --yes non-interactively.
if out=$(run_pack omarchy-pack-add "$code_repo_a" 2>&1); then
  fail "pack add accepted code-bearing pack without --yes non-interactively" "$out"
fi
grep -qF "pass --yes" <<<"$out" || fail "unexpected confirmation failure" "$out"
[[ ! -e $test_home/.config/omarchy/packs/acme.alpha ]] || fail "aborted pack add left pack behind"
pass "pack add requires confirmation for code-bearing packs"

run_pack omarchy-pack-add "$code_repo_a" --yes >/dev/null
[[ -d $test_home/.config/omarchy/packs/acme.alpha ]] || fail "pack add did not install acme.alpha"
[[ ! -e $test_home/.config/kaiju/plugins/acme.alpha ]] || fail "pack add should leave pack disabled by default"
pass "pack add installs code pack disabled by default"

code_repo_b="$TMPDIR/repo-code-b"
write_code_pack "$code_repo_b" "acme.beta" "acme.beta-widget"
commit_repo "$code_repo_b"
run_pack omarchy-pack-add "$code_repo_b" --yes >/dev/null
run_pack omarchy-pack-add "$data_repo" --yes >/dev/null

# --- Pack switching: use pack-a -> use pack-b -> use --none ------------------

run_pack omarchy-pack-use acme.alpha --yes >/dev/null
[[ -L $test_home/.config/omarchy/themes/acme.alpha ]] || fail "acme.alpha theme link missing"
[[ -L $test_home/.config/omarchy/plugins/acme.alpha-widget ]] || fail "acme.alpha plugin link missing"
[[ -L $test_home/.config/kaiju/plugins/acme.alpha ]] || fail "acme.alpha kaiju link missing"
[[ ! -e $test_home/.config/omarchy/hooks/theme-set.d/50-pack-acme.alpha-notify ]] ||
  fail "hooks should stay unlinked without --allow-hooks"
[[ $(cat "$theme_file") == "acme.alpha" ]] || fail "acme.alpha theme was not activated"
grep -qF "setPluginEnabled acme.alpha-widget true" "$shell_log" || fail "acme.alpha plugin was not enabled"
pass "pack use activates pack-a links, Kaiju extension, preset theme, and plugins while skipping hooks by default"

# Switch to pack-b with --allow-hooks: pack-a must be fully deactivated first.
run_pack omarchy-pack-use acme.beta --allow-hooks --yes >/dev/null
[[ ! -e $test_home/.config/omarchy/themes/acme.alpha ]] || fail "pack-a theme link remained after switch"
[[ ! -e $test_home/.config/omarchy/plugins/acme.alpha-widget ]] || fail "pack-a plugin link remained after switch"
[[ ! -e $test_home/.config/kaiju/plugins/acme.alpha ]] || fail "pack-a kaiju link remained after switch"
grep -qF "setPluginEnabled acme.alpha-widget false" "$shell_log" || fail "pack-a plugin was not disabled on switch"

[[ -L $test_home/.config/omarchy/themes/acme.beta ]] || fail "pack-b theme link missing"
[[ -L $test_home/.config/omarchy/plugins/acme.beta-widget ]] || fail "pack-b plugin link missing"
[[ -L $test_home/.config/kaiju/plugins/acme.beta ]] || fail "pack-b kaiju link missing"
[[ -L $test_home/.config/omarchy/hooks/theme-set.d/50-pack-acme.beta-notify ]] || fail "pack-b hook link missing with --allow-hooks"
[[ $(cat "$theme_file") == "acme.beta" ]] || fail "pack-b theme was not activated"
pass "pack use switches from pack-a to pack-b and deactivates everything pack-a added"

# List reflects active pack status.
list_json=$(run_pack omarchy-pack-list --json)
[[ $(jq -r '.[] | select(.id == "acme.beta") | .status' <<<"$list_json") == "active" ]] ||
  fail "pack list did not report acme.beta as active" "$list_json"
[[ $(jq -r '.[] | select(.id == "acme.alpha") | .status' <<<"$list_json") == "disabled" ]] ||
  fail "pack list did not report acme.alpha as disabled" "$list_json"
pass "pack list reports active and disabled packs"

# Deactivate active pack with --none and restore user's original pre-pack theme.
run_pack omarchy-pack-use --none >/dev/null
[[ ! -e $test_home/.config/omarchy/themes/acme.beta ]] || fail "pack-b theme link remained after --none"
[[ ! -e $test_home/.config/omarchy/plugins/acme.beta-widget ]] || fail "pack-b plugin link remained after --none"
[[ ! -e $test_home/.config/kaiju/plugins/acme.beta ]] || fail "pack-b kaiju link remained after --none"
[[ ! -e $test_home/.config/omarchy/hooks/theme-set.d/50-pack-acme.beta-notify ]] || fail "pack-b hook link remained after --none"
[[ $(cat "$theme_file") == "tokyo-night" ]] || fail "original pre-pack theme was not restored" "$(cat "$theme_file")"
pass "pack use --none removes everything the pack added and restores the pre-pack theme"

# --- Collision protection against user files ---------------------------------

mkdir -p "$test_home/.config/omarchy/themed"
printf 'user template\n' >"$test_home/.config/omarchy/themed/custom-app.conf.tpl"
if out=$(run_pack omarchy-pack-enable acme.data 2>&1); then
  fail "pack enable overwrote existing user template" "$out"
fi
[[ ! -e $test_home/.config/omarchy/themes/acme.data ]] || fail "failed pack enable left partial symlinks behind"
[[ $(cat "$test_home/.config/omarchy/themed/custom-app.conf.tpl") == "user template" ]] ||
  fail "user template was modified"
pass "pack enable fails atomically without overwriting existing user files"
rm -f "$test_home/.config/omarchy/themed/custom-app.conf.tpl"

# --- Remove cleans up active pack first --------------------------------------

run_pack omarchy-pack-use acme.data >/dev/null
[[ -L $test_home/.config/omarchy/themes/acme.data ]] || fail "acme.data should activate without --yes as a data pack"
run_pack omarchy-pack-remove acme.data --yes >/dev/null
[[ ! -e $test_home/.config/omarchy/themes/acme.data ]] || fail "pack remove left active pack theme link behind"
[[ ! -e $test_home/.config/omarchy/packs/acme.data ]] || fail "pack remove left git pack folder behind"
[[ $(cat "$theme_file") == "tokyo-night" ]] || fail "pack remove did not restore pre-pack theme"
pass "pack remove deactivates active pack and deletes clean git checkout"
