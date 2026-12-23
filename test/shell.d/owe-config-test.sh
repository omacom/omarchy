#!/bin/bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
config_file="$repo_root/config/owe/config.toml"

fail() {
  echo "FAIL: $1" >&2
  exit 1
}

[[ -f $config_file ]] || fail "missing $config_file"
grep -qxF '[pause]' "$config_file" || fail "config/owe/config.toml missing [pause] section"
grep -qxF 'occupied_workspace = true' "$config_file" || fail "config/owe/config.toml missing occupied_workspace = true"

migration="$repo_root/migrations/1798024213.sh"
[[ -f $migration ]] || fail "missing $migration"

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

stub_bin="$tmpdir/bin"
mkdir -p "$stub_bin"
reload_log="$tmpdir/reload.log"

cat >"$stub_bin/systemctl" <<'EOF'
#!/bin/bash
if [[ "$*" == "--user is-active --quiet owed.service" ]]; then
  exit "${MOCK_OWED_ACTIVE:-1}"
fi
exit 1
EOF
chmod +x "$stub_bin/systemctl"

cat >"$stub_bin/owe" <<EOF
#!/bin/bash
echo "\$*" >>"$reload_log"
EOF
chmod +x "$stub_bin/owe"

# Case 1: missing config with inactive owed.service seeds file without reloading.
case1_xdg="$tmpdir/case1"
mkdir -p "$case1_xdg"
XDG_CONFIG_HOME="$case1_xdg" PATH="$stub_bin:$PATH" MOCK_OWED_ACTIVE=1 bash "$migration" >/dev/null
[[ -f "$case1_xdg/owe/config.toml" ]] || fail "migration did not create config.toml"
diff -u "$config_file" "$case1_xdg/owe/config.toml" || fail "seeded config.toml differs from default"
[[ ! -s "$reload_log" ]] || fail "migration reloaded owe while owed.service was inactive"

# Case 2: missing config with active owed.service seeds file and reloads owe.
case2_xdg="$tmpdir/case2"
mkdir -p "$case2_xdg"
XDG_CONFIG_HOME="$case2_xdg" PATH="$stub_bin:$PATH" MOCK_OWED_ACTIVE=0 bash "$migration" >/dev/null
[[ -f "$case2_xdg/owe/config.toml" ]] || fail "migration did not create config.toml when owed active"
[[ "$(cat "$reload_log")" == "reload-config" ]] || fail "migration did not run owe reload-config"

# Case 3: existing config is preserved and not reloaded.
: >"$reload_log"
case3_xdg="$tmpdir/case3"
mkdir -p "$case3_xdg/owe"
printf '[pause]\noccupied_workspace = false\n' >"$case3_xdg/owe/config.toml"
XDG_CONFIG_HOME="$case3_xdg" PATH="$stub_bin:$PATH" MOCK_OWED_ACTIVE=0 bash "$migration" >/dev/null
grep -qxF 'occupied_workspace = false' "$case3_xdg/owe/config.toml" || fail "migration overwrote existing config.toml"
[[ ! -s "$reload_log" ]] || fail "migration reloaded owe despite existing config.toml"

echo "PASS: owe-config-test"
