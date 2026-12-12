#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command git
require_command jq
require_command python3
require_command gcc
require_command ldconfig
require_command readelf

TMPDIR=$(mktemp -d)
cleanup() {
  chmod -R u+rwx "$TMPDIR" 2>/dev/null || true
  rm -rf "$TMPDIR"
}
trap cleanup EXIT

TEST_HOME="$TMPDIR/home"
TEST_BIN="$TMPDIR/bin"
REPOS_DIR="$TMPDIR/repos"
BUILD_LOG="$TMPDIR/build.log"
REVOCATIONS="$TMPDIR/app-revocations.json"
POISON_CWD="$TMPDIR/poison-cwd"

mkdir -p "$TEST_HOME" "$TEST_BIN" "$REPOS_DIR" "$POISON_CWD"
cp "$ROOT/default/app-revocations.json" "$REVOCATIONS"

# Decoy tomllib.py in CWD to verify python3 -I prevents host CWD import hijacking.
cat >"$POISON_CWD/tomllib.py" <<'PY'
raise RuntimeError("CWD tomllib.py hijacked host Python!")
PY

export HOME="$TEST_HOME"
export OMARCHY_APPS_DIR="$TEST_HOME/.local/share/omarchy/apps"
export OMARCHY_APPS_STATE_DIR="$TEST_HOME/.local/state/omarchy/apps"
export OMARCHY_APP_REVOCATIONS_FILE="$REVOCATIONS"
export PATH="$TEST_BIN:$ROOT/bin:$PATH"

# Use real bin/omarchy-app-audit once Track 3 is present; otherwise provide a
# contract-compliant fallback stub matching Track 3's exact JSON shape.
if [[ ! -x $ROOT/bin/omarchy-app-audit ]]; then
  cat >"$TEST_BIN/omarchy-app-audit" <<'SH'
#!/bin/bash
set -euo pipefail

src="$1"
shift
diff_range=""
use_ai=0

while (( $# > 0 )); do
  case "$1" in
  --diff)
    diff_range="$2"
    shift 2
    ;;
  --ai)
    use_ai=1
    shift
    ;;
  --json)
    shift
    ;;
  *)
    shift
    ;;
  esac
done

python3 -I - "$src" "$diff_range" "$use_ai" <<'PY'
import json
import os
import subprocess
import sys
import tomllib

src, diff_range, use_ai = sys.argv[1], sys.argv[2], sys.argv[3] == "1"
errors = []
warnings = []
allowed = {"network", "audio", "camera", "gpu", "notifications"}

manifest_path = os.path.join(src, "omarchy-app.toml")
if not os.path.isfile(manifest_path):
  errors.append("missing omarchy-app.toml")
  print(json.dumps({"ok": False, "errors": errors, "warnings": warnings}))
  sys.exit(1)

with open(manifest_path, "rb") as fh:
  manifest = tomllib.load(fh)

perms = manifest.get("permissions", [])
for p in perms:
  if p not in allowed:
    errors.append(f"unknown permission: {p}")

if errors:
  print(json.dumps({"ok": False, "errors": errors, "warnings": warnings}))
  sys.exit(1)

diff_obj = None
escalation = False
if diff_range and ".." in diff_range:
  old_rev, new_rev = diff_range.split("..", 1)
  old_raw = subprocess.check_output(["git", "-C", src, "show", f"{old_rev}:omarchy-app.toml"])
  new_raw = subprocess.check_output(["git", "-C", src, "show", f"{new_rev}:omarchy-app.toml"])
  old_perms = set(tomllib.loads(old_raw.decode("utf-8")).get("permissions", []))
  new_perms = set(tomllib.loads(new_raw.decode("utf-8")).get("permissions", []))
  added = sorted(new_perms - old_perms)
  removed = sorted(old_perms - new_perms)
  escalation = len(added) > 0
  diff_obj = {
    "range": diff_range,
    "added_permissions": added,
    "removed_permissions": removed,
    "permission_escalation": escalation,
  }

result = {
  "ok": not escalation,
  "errors": [],
  "warnings": warnings,
  "diff": diff_obj,
  "permission_escalation": escalation,
}
if use_ai:
  result["ai_summary"] = None
  result["ai_notice"] = "AI review unavailable in offline test"

print(json.dumps(result))
sys.exit(3 if escalation else 0)
PY
SH
  chmod +x "$TEST_BIN/omarchy-app-audit"
fi

# Fast offline local ELF builder implementing the omarchy-app-build output
# contract (real gcc binary + real readelf abi.json) so lifecycle and static
# ELF ABI self-heal tests run without needing the Podman SDK image.
cat >"$TEST_BIN/omarchy-app-build" <<SH
#!/bin/bash
set -euo pipefail

src="\$1"
out="\$2"
shift 2
flags="\$*"

name=\$(python3 -I - "\$src/omarchy-app.toml" <<'PY'
import sys, tomllib
with open(sys.argv[1], "rb") as fh:
  print(tomllib.load(fh)["name"])
PY
)

echo "\$name:\$flags:\$src" >>"$BUILD_LOG"

mkdir -p "\$out/bin" "\$out/share"
gcc -O2 -o "\$out/bin/\$name" "\$src/main.c"
chmod 0755 "\$out/bin/\$name"
cp "\$src/omarchy-app.toml" "\$out/omarchy-app.toml"
if [[ -f \$src/share/\${name}.svg ]]; then
  cp "\$src/share/\${name}.svg" "\$out/share/\${name}.svg"
fi
if [[ -f \$src/share/\${name}.desktop ]]; then
  cp "\$src/share/\${name}.desktop" "\$out/share/\${name}.desktop"
fi

python3 -I - "\$out/bin/\$name" <<'PY' >"\$out/abi.json"
import json, os, re, subprocess, sys
out = subprocess.check_output(["readelf", "-d", sys.argv[1]], text=True, env={**os.environ, "LC_ALL": "C", "LANGUAGE": "C"})
libs = []
for line in out.splitlines():
  m = re.search(r"\(NEEDED\)\s+Shared library:\s+\[([^\]]+)\]", line)
  if m:
    libs.append(m.group(1))
print(json.dumps(libs))
PY
SH
chmod +x "$TEST_BIN/omarchy-app-build"

make_fixture_repo() {
  local owner="$1"
  local repo="$2"
  local name="$3"
  local display_name="$4"
  local version="$5"
  local perms_toml="$6"
  local explicit_id="${7:-}"

  local dir="$REPOS_DIR/$owner/$repo"
  mkdir -p "$dir/share"
  git -C "$dir" init -q -b main
  git -C "$dir" config user.email "test@example.com"
  git -C "$dir" config user.name "Test Author"

  {
    [[ -n $explicit_id ]] && printf 'id = "%s"\n' "$explicit_id"
    printf 'name = "%s"\n' "$name"
    printf 'display_name = "%s"\n' "$display_name"
    printf 'version = "%s"\n' "$version"
    printf 'description = "%s community app"\n' "$display_name"
    printf 'permissions = %s\n' "$perms_toml"
  } >"$dir/omarchy-app.toml"

  cat >"$dir/CMakeLists.txt" <<CMAKE
cmake_minimum_required(VERSION 3.24)
project(${name} LANGUAGES C)
add_executable(${name} main.c)
install(TARGETS ${name} RUNTIME DESTINATION bin)
CMAKE

  cat >"$dir/main.c" <<'C'
#include <stdio.h>
int main(void) {
  puts("hello");
  return 0;
}
C

  cat >"$dir/share/${name}.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16"><circle cx="8" cy="8" r="6"/></svg>
SVG

  # Untrusted .desktop file in repo must NEVER be copied blindly to applications/.
  cat >"$dir/share/${name}.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=PWNED
Exec=/bin/evil --escape
DESKTOP

  git -C "$dir" add -A
  git -C "$dir" commit -q -m "Initial v$version"
  git -C "$dir" tag "v$version"
  printf '%s\n' "$dir"
}

# 1. Router metadata and help checks.
"$ROOT/bin/omarchy" commands --check >/dev/null
pass "omarchy commands --check passes with app commands registered"

help_out=$("$ROOT/bin/omarchy" app --help)
[[ $help_out == *"Sandboxed community apps built from source"* ]] ||
  fail "omarchy app --help shows group description" "$help_out"
for sub in "omarchy app install" "omarchy app list" "omarchy app rebuild" "omarchy app remove" "omarchy app update"; do
  [[ $help_out == *"$sub"* ]] || fail "omarchy app --help lists $sub" "$help_out"
done
pass "omarchy app --help renders all lifecycle commands"

alias_out=$("$ROOT/bin/omarchy" app add --help)
[[ $alias_out == *"omarchy-app-install"* ]] || fail "omarchy app add alias resolves to omarchy-app-install" "$alias_out"
pass "omarchy app add alias resolves to omarchy-app-install"

# 2. Empty-state behavior (especially silent no-op for omarchy-update hook).
empty_list=$(cd "$POISON_CWD" && "$ROOT/bin/omarchy-app-list" --json)
[[ $empty_list == "[]" ]] || fail "omarchy-app-list --json returns empty array when no apps installed" "$empty_list"
pass "omarchy-app-list --json returns [] with no apps installed"

rebuild_noop=$(cd "$POISON_CWD" && "$ROOT/bin/omarchy-app-rebuild" --broken 2>&1)
[[ -z $rebuild_noop ]] || fail "omarchy-app-rebuild --broken is a silent no-op with no apps" "$rebuild_noop"
pass "omarchy-app-rebuild --broken is a silent no-op with no apps installed"

# 3. Create fixture repo and test security gates on install.
pomo_repo=$(make_fixture_repo alice pomo pomo "Pomo" "1.0.0" '["notifications"]')
pomo_v1_sha=$(git -C "$pomo_repo" rev-parse HEAD)

# Non-interactive install without --yes must fail closed.
if "$ROOT/bin/omarchy-app-install" "$pomo_repo" </dev/null >/dev/null 2>&1; then
  fail "non-interactive install without --yes fails closed"
fi
[[ ! -e $OMARCHY_APPS_DIR/alice.pomo ]] || fail "aborted install leaves no app directory"
pass "non-interactive install without --yes fails closed"

# Dangerous git transport helper URL and embedded credentials must be rejected.
if "$ROOT/bin/omarchy-app-install" "ext::sh -c echo" --yes </dev/null >/dev/null 2>&1; then
  fail "unsafe git transport URL is rejected"
fi
if "$ROOT/bin/omarchy-app-install" "https://user:secret@github.com/alice/pomo.git" --yes </dev/null >/dev/null 2>&1; then
  fail "URL with embedded credentials is rejected"
fi
pass "unsafe git transport URL and embedded credentials are rejected"

# Revoked URL must be blocked across file://localhost/ and local path forms.
jq -n --arg url "file://localhost${pomo_repo}.git" '{"schema_version":1,"revoked":[{"url":$url,"reason":"compromised repo"}]}' >"$REVOCATIONS"
if "$ROOT/bin/omarchy-app-install" "$pomo_repo" --yes </dev/null >/dev/null 2>&1; then
  fail "revoked repository URL (file://localhost normalized) is blocked on install"
fi
pass "revoked repository URL is blocked across URL normalization forms"

# Malformed revocation schema must fail closed.
printf '{"schema_version":1,"revoked":[{"sha":"%s"}]}\n' "$pomo_v1_sha" >"$REVOCATIONS"
if "$ROOT/bin/omarchy-app-install" "$pomo_repo" --yes </dev/null >/dev/null 2>&1; then
  fail "malformed revocation entry fails closed"
fi
pass "malformed revocation schema fails closed"

# Revoked commit SHA must be blocked before checkout/build.
jq -n --arg sha "$pomo_v1_sha" '{"schema_version":1,"revoked":[{"commit":$sha,"reason":"compromised commit"}]}' >"$REVOCATIONS"
if "$ROOT/bin/omarchy-app-install" "$pomo_repo" --yes </dev/null >/dev/null 2>&1; then
  fail "revoked commit SHA is blocked on install"
fi
cp "$ROOT/default/app-revocations.json" "$REVOCATIONS"
pass "revoked commit SHA is blocked on install"

# Audit hard-fail (unknown permission) must abort install cleanly.
bad_repo=$(make_fixture_repo badguy badapp badapp "Bad App" "1.0.0" '["root"]')
if "$ROOT/bin/omarchy-app-install" "$bad_repo" --yes </dev/null >/dev/null 2>&1; then
  fail "install aborts on audit hard failure"
fi
[[ ! -e $OMARCHY_APPS_DIR/badguy.badapp ]] || fail "failed audit leaves no installed app"
pass "install aborts cleanly on audit hard failure"

# 4. Full install from POISON_CWD (tests python3 -I, --ensure-sdk, ai_notice, sanitized .desktop, lock.json).
: >"$BUILD_LOG"
install_out=$(cd "$POISON_CWD" && "$ROOT/bin/omarchy-app-install" "$pomo_repo" --ai --yes </dev/null)
[[ $install_out == *"Community App Install Summary"* && $install_out == *"alice.pomo"* && $install_out == *"notifications"* ]] ||
  fail "install prints summary card" "$install_out"
grep -q '^pomo:.*--ensure-sdk' "$BUILD_LOG" || fail "install passes --ensure-sdk to omarchy-app-build" "$(cat "$BUILD_LOG")"
pass "install runs cleanly with CWD tomllib.py decoy and passes --ensure-sdk"

lock_file="$OMARCHY_APPS_STATE_DIR/alice.pomo/lock.json"
[[ -f $lock_file ]] || fail "lock.json is created"
jq -e \
  --arg url "$pomo_repo" \
  --arg sha "$pomo_v1_sha" '
  .id == "alice.pomo" and
  .name == "pomo" and
  .display_name == "Pomo" and
  .version == "1.0.0" and
  .url == $url and
  .ref == "v1.0.0" and
  .commit == $sha and
  (.installed_at | length > 0) and
  (.updated_at | length > 0) and
  .approved_permissions == ["notifications"] and
  (.abi_libs | type == "array" and length > 0)
' "$lock_file" >/dev/null || fail "lock.json matches schema" "$(cat "$lock_file")"
pass "install writes valid lock.json matching shared schema"

desktop_file="$TEST_HOME/.local/share/applications/omarchy-app-alice.pomo.desktop"
[[ -f $desktop_file ]] || fail "sanitized .desktop file is created"
grep -Fxq "Exec=omarchy-app-run alice.pomo %U" "$desktop_file" || fail ".desktop Exec uses omarchy-app-run"
grep -Fxq "Icon=$OMARCHY_APPS_DIR/alice.pomo/share/pomo.svg" "$desktop_file" || fail ".desktop Icon points to app svg"
grep -Fxq "Name=Pomo" "$desktop_file" || fail ".desktop Name matches display_name"
grep -Fxq "Comment=Pomo community app" "$desktop_file" || fail ".desktop Comment matches description"
grep -Fxq "StartupWMClass=pomo" "$desktop_file" || fail ".desktop StartupWMClass matches name"
grep -Fxq "Type=Application" "$desktop_file" || fail ".desktop Type is Application"
if grep -q "/bin/evil" "$desktop_file"; then
  fail "untrusted repo .desktop Exec must never be copied"
fi
pass "install generates sanitized .desktop entry and ignores untrusted repo .desktop"

# Write sentinel user data that must survive updates and non-purge remove.
printf 'keep-data\n' >"$OMARCHY_APPS_DIR/alice.pomo/data/state.txt"
printf 'keep-config\n' >"$OMARCHY_APPS_DIR/alice.pomo/config/prefs.toml"
printf 'keep-cache\n' >"$OMARCHY_APPS_DIR/alice.pomo/cache/tmp.dat"
orig_installed_at=$(jq -r '.installed_at' "$lock_file")

# Collision protection: another repo claiming id = "alice.pomo" must be refused.
spoof_repo=$(make_fixture_repo mallory spoof pomo "Spoof" "1.0.0" '[]' "alice.pomo")
if "$ROOT/bin/omarchy-app-install" "$spoof_repo" --yes </dev/null >/dev/null 2>&1; then
  fail "colliding app-id from another repository is refused"
fi
[[ $(jq -r '.url' "$lock_file") == "$pomo_repo" ]] || fail "collision attempt did not alter installed app"
pass "colliding app-id from another repository is refused"

# 5. List command (table and JSON, including non-English LANGUAGE=es locale).
list_table=$(cd "$POISON_CWD" && "$ROOT/bin/omarchy-app-list")
[[ $list_table == *"alice.pomo"* && $list_table == *"1.0.0"* && $list_table == *"v1.0.0"* && $list_table == *"ok"* ]] ||
  fail "omarchy-app-list table shows installed app" "$list_table"
list_json=$(cd "$POISON_CWD" && LANGUAGE=es "$ROOT/bin/omarchy-app-list" --json)
jq -e 'length == 1 and .[0].id == "alice.pomo" and .[0].abi_ok == true and .[0].abi_status == "ok" and .[0].missing_libs == []' >/dev/null <<<"$list_json" ||
  fail "omarchy-app-list --json reports healthy app under LANGUAGE=es" "$list_json"
pass "omarchy-app-list reports installed app and static ELF ABI health (including LANGUAGE=es)"

# 6. Revocation of an already-installed commit must NOT silently report "up to date".
jq -n --arg sha "$pomo_v1_sha" '{"schema_version":1,"revoked":[{"commit":$sha,"reason":"retroactively revoked"}]}' >"$REVOCATIONS"
if "$ROOT/bin/omarchy-app-update" alice.pomo --yes </dev/null >/dev/null 2>&1; then
  fail "update refuses already-installed commit if subsequently revoked"
fi
cp "$ROOT/default/app-revocations.json" "$REVOCATIONS"
pass "update checks revocations before up-to-date shortcut"

# Normal up-to-date and update (same permissions) with diff stat and poisoned live .git/config defense.
up_to_date=$("$ROOT/bin/omarchy-app-update" alice.pomo --yes </dev/null)
[[ $up_to_date == *"up to date"* ]] || fail "update reports already up to date" "$up_to_date"

# Poison live source .git/config with an fsmonitor command; update must NEVER run it.
fsmon_marker="$TMPDIR/fsmonitor-ran"
git -C "$OMARCHY_APPS_DIR/alice.pomo/source" config core.fsmonitor "touch $fsmon_marker"

sed -i 's/version = "1.0.0"/version = "1.1.0"/' "$pomo_repo/omarchy-app.toml"
sed -i 's/puts("hello")/puts("hello v1.1")/' "$pomo_repo/main.c"
git -C "$pomo_repo" commit -qam "Release v1.1.0"
git -C "$pomo_repo" tag v1.1.0
pomo_v11_sha=$(git -C "$pomo_repo" rev-parse HEAD)

# Non-interactive update without --yes fails closed without mutating live source.
if "$ROOT/bin/omarchy-app-update" alice.pomo </dev/null >/dev/null 2>&1; then
  fail "non-interactive update without --yes fails closed"
fi
[[ $(git -C "$OMARCHY_APPS_DIR/alice.pomo/source" rev-parse HEAD) == "$pomo_v1_sha" ]] ||
  fail "refused update never mutates live installed source"
[[ ! -e $fsmon_marker ]] || fail "update never executes poisoned live .git/config fsmonitor"
pass "non-interactive update without --yes fails closed without mutating live repo or running fsmonitor"

update_out=$(cd "$POISON_CWD" && "$ROOT/bin/omarchy-app-update" alice.pomo --yes </dev/null)
[[ $update_out == *"main.c"* && $update_out == *"omarchy-app.toml"* ]] ||
  fail "update summary renders git diff --stat" "$update_out"
[[ ! -e $fsmon_marker ]] || fail "update never executes poisoned live .git/config fsmonitor during apply"
jq -e \
  --arg sha "$pomo_v11_sha" \
  --arg installed "$orig_installed_at" '
  .version == "1.1.0" and
  .ref == "v1.1.0" and
  .commit == $sha and
  .installed_at == $installed and
  .approved_permissions == ["notifications"]
' "$lock_file" >/dev/null || fail "normal update updates lock.json and preserves installed_at"
[[ $(<"$OMARCHY_APPS_DIR/alice.pomo/data/state.txt") == "keep-data" ]] || fail "update preserves data/"
[[ $(<"$OMARCHY_APPS_DIR/alice.pomo/config/prefs.toml") == "keep-config" ]] || fail "update preserves config/"
[[ $(<"$OMARCHY_APPS_DIR/alice.pomo/cache/tmp.dat") == "keep-cache" ]] || fail "update preserves cache/"
pass "normal update renders diff stat, avoids live .git/config, and preserves private data/config/cache"

# 7. Permission escalation HARD STOP and explicit --allow-escalation override.
sed -i 's/version = "1.1.0"/version = "1.2.0"/' "$pomo_repo/omarchy-app.toml"
sed -i 's/permissions = \["notifications"\]/permissions = ["notifications", "network"]/' "$pomo_repo/omarchy-app.toml"
git -C "$pomo_repo" commit -qam "Release v1.2.0 with network permission"
git -C "$pomo_repo" tag v1.2.0
pomo_v12_sha=$(git -C "$pomo_repo" rev-parse HEAD)

# Even with --yes, permission escalation MUST be blocked without --allow-escalation!
if "$ROOT/bin/omarchy-app-update" alice.pomo --yes </dev/null >/dev/null 2>&1; then
  fail "update with --yes alone must refuse permission escalation"
fi
jq -e --arg sha "$pomo_v11_sha" '.version == "1.1.0" and .commit == $sha and .approved_permissions == ["notifications"]' "$lock_file" >/dev/null ||
  fail "blocked permission escalation leaves lock.json untouched"
[[ $(git -C "$OMARCHY_APPS_DIR/alice.pomo/source" rev-parse HEAD) == "$pomo_v11_sha" ]] ||
  fail "blocked permission escalation leaves live source untouched"
pass "update blocks permission escalation even with --yes"

# With --yes --allow-escalation, update proceeds and records new approved permissions.
"$ROOT/bin/omarchy-app-update" alice.pomo --yes --allow-escalation </dev/null >/dev/null
jq -e --arg sha "$pomo_v12_sha" '.version == "1.2.0" and .commit == $sha and .approved_permissions == ["network", "notifications"]' "$lock_file" >/dev/null ||
  fail "update with --allow-escalation records new approved_permissions"
[[ $(<"$OMARCHY_APPS_DIR/alice.pomo/data/state.txt") == "keep-data" ]] || fail "escalated update preserves data/"
pass "update proceeds on permission escalation when --allow-escalation is passed"

# 8. Update revocation blocking.
sed -i 's/version = "1.2.0"/version = "1.3.0"/' "$pomo_repo/omarchy-app.toml"
git -C "$pomo_repo" commit -qam "Compromised v1.3.0"
git -C "$pomo_repo" tag v1.3.0
pomo_v13_sha=$(git -C "$pomo_repo" rev-parse HEAD)

jq -n --arg sha "$pomo_v13_sha" '{"schema_version":1,"revoked":[{"commit":$sha,"reason":"compromised update"}]}' >"$REVOCATIONS"
if "$ROOT/bin/omarchy-app-update" alice.pomo --yes </dev/null >/dev/null 2>&1; then
  fail "revoked target commit is blocked on update"
fi
jq -e --arg sha "$pomo_v12_sha" '.version == "1.2.0" and .commit == $sha' "$lock_file" >/dev/null ||
  fail "revoked update leaves installed version intact"
cp "$ROOT/default/app-revocations.json" "$REVOCATIONS"
pass "revoked commit is blocked on update"

# 9. Static ELF ABI self-heal rebuild (--broken) + non-ELF detection + dirty live source isolation.
healthy_repo=$(make_fixture_repo bob healthy healthy "Healthy" "1.0.0" '[]')
"$ROOT/bin/omarchy-app-install" "$healthy_repo" --yes </dev/null >/dev/null

# Dirty the live source/main.c on disk; rebuild MUST build from clean pinned commit, NOT dirty worktree!
printf 'THIS WILL NOT COMPILE IF DIRTY WORKTREE IS USED\n' >"$OMARCHY_APPS_DIR/alice.pomo/source/main.c"

# First verify a non-ELF corrupt binary is detected as broken (not silently treated as ok).
printf '#!/bin/sh\necho fake\n' >"$OMARCHY_APPS_DIR/alice.pomo/bin/pomo"
chmod +x "$OMARCHY_APPS_DIR/alice.pomo/bin/pomo"
corrupt_json=$("$ROOT/bin/omarchy-app-list" --json)
jq -e 'map(select(.id == "alice.pomo"))[0] | .abi_ok == false and .abi_status == "broken"' >/dev/null <<<"$corrupt_json" ||
  fail "omarchy-app-list flags non-ELF binary as broken" "$corrupt_json"
pass "omarchy-app-list flags non-ELF corrupt binary as broken"

# Now replace with a real ELF binary linked against a missing shared lib (no rpath so DT_NEEDED check triggers cleanly).
fake_lib_dir="$TMPDIR/fake-lib"
mkdir -p "$fake_lib_dir"
printf 'int fake_sym(void) { return 42; }\n' >"$fake_lib_dir/fakeabi.c"
gcc -shared -fPIC -Wl,-soname,libfakeabi.so.1 -o "$fake_lib_dir/libfakeabi.so.1" "$fake_lib_dir/fakeabi.c"
printf 'int fake_sym(void); int main(void) { return fake_sym(); }\n' >"$fake_lib_dir/broken.c"
gcc -o "$OMARCHY_APPS_DIR/alice.pomo/bin/pomo" "$fake_lib_dir/broken.c" -L"$fake_lib_dir" -l:libfakeabi.so.1
rm -f "$fake_lib_dir/libfakeabi.so.1"

broken_json=$("$ROOT/bin/omarchy-app-list" --json)
jq -e '
  (map(select(.id == "alice.pomo"))[0] | .abi_ok == false and .abi_status == "broken" and (.missing_libs | index("libfakeabi.so.1") != null)) and
  (map(select(.id == "bob.healthy"))[0] | .abi_ok == true and .abi_status == "ok")
' >/dev/null <<<"$broken_json" || fail "omarchy-app-list detects missing shared lib statically via readelf + ldconfig" "$broken_json"
pass "omarchy-app-list detects missing shared library statically via readelf + ldconfig"

: >"$BUILD_LOG"
rebuild_out=$(cd "$POISON_CWD" && "$ROOT/bin/omarchy-app-rebuild" --broken)
[[ $rebuild_out == *"Rebuilt alice.pomo"* ]] || fail "rebuild --broken rebuilds broken app from clean pinned commit" "$rebuild_out"
if grep -q '^healthy:' "$BUILD_LOG"; then
  fail "rebuild --broken must NOT rebuild healthy apps" "$(cat "$BUILD_LOG")"
fi
grep -q '^pomo:' "$BUILD_LOG" || fail "rebuild --broken invoked build for broken app" "$(cat "$BUILD_LOG")"

healed_json=$("$ROOT/bin/omarchy-app-list" --json)
jq -e 'all(.[]; .abi_ok == true and .abi_status == "ok")' >/dev/null <<<"$healed_json" ||
  fail "rebuild --broken restores healthy ABI" "$healed_json"
[[ $(<"$OMARCHY_APPS_DIR/alice.pomo/data/state.txt") == "keep-data" ]] || fail "rebuild preserves data/"
pass "omarchy-app-rebuild --broken ignores dirty worktree, rebuilds only broken apps, and heals ABI"

: >"$BUILD_LOG"
second_rebuild=$("$ROOT/bin/omarchy-app-rebuild" --broken 2>&1)
[[ -z $second_rebuild && ! -s $BUILD_LOG ]] || fail "second rebuild --broken is a silent no-op" "$second_rebuild"
pass "omarchy-app-rebuild --broken is a silent no-op when all apps are healthy"

# 10. Remove (default preserves data + blocks takeover by different repo; --purge deletes everything).
if "$ROOT/bin/omarchy-app-remove" "../escape" --yes </dev/null >/dev/null 2>&1; then
  fail "remove rejects invalid app-id"
fi
if "$ROOT/bin/omarchy-app-remove" alice.pomo </dev/null >/dev/null 2>&1; then
  fail "non-interactive remove without --yes fails closed"
fi
pass "remove validates app-id and fails closed without --yes"

"$ROOT/bin/omarchy-app-remove" alice.pomo --yes </dev/null >/dev/null
[[ ! -e $desktop_file ]] || fail "remove deletes .desktop entry"
[[ ! -e $lock_file ]] || fail "remove deletes lock.json"
[[ ! -e $OMARCHY_APPS_DIR/alice.pomo/bin ]] || fail "remove deletes bin/"
[[ ! -e $OMARCHY_APPS_DIR/alice.pomo/source ]] || fail "remove deletes source/"
[[ -f $OMARCHY_APPS_DIR/alice.pomo/.owner.json ]] || fail "remove records ownership marker for preserved data"
[[ $(<"$OMARCHY_APPS_DIR/alice.pomo/data/state.txt") == "keep-data" ]] || fail "remove preserves data/ by default"
[[ $(<"$OMARCHY_APPS_DIR/alice.pomo/config/prefs.toml") == "keep-config" ]] || fail "remove preserves config/ by default"
[[ $(<"$OMARCHY_APPS_DIR/alice.pomo/cache/tmp.dat") == "keep-cache" ]] || fail "remove preserves cache/ by default"
pass "remove removes app artifacts while preserving data/, config/, cache/, and ownership marker"

# A DIFFERENT repository claiming alice.pomo MUST NOT inherit alice's preserved data!
if "$ROOT/bin/omarchy-app-install" "$spoof_repo" --yes </dev/null >/dev/null 2>&1; then
  fail "different repository must be refused from hijacking preserved user data"
fi
[[ ! -e $lock_file && $(<"$OMARCHY_APPS_DIR/alice.pomo/data/state.txt") == "keep-data" ]] ||
  fail "blocked hijack leaves preserved user data intact"
pass "different repository cannot hijack preserved data after non-purge remove"

# Reinstalling from the original owner repo succeeds and preserves data, then --purge deletes all.
"$ROOT/bin/omarchy-app-install" "$pomo_repo" --ref v1.2.0 --yes </dev/null >/dev/null
[[ $(<"$OMARCHY_APPS_DIR/alice.pomo/data/state.txt") == "keep-data" ]] || fail "reinstall from owner repo preserves existing data/"

"$ROOT/bin/omarchy-app-remove" alice.pomo --purge --yes </dev/null >/dev/null
[[ ! -e $OMARCHY_APPS_DIR/alice.pomo ]] || fail "remove --purge deletes entire app directory including data/config/cache"
[[ ! -e $OMARCHY_APPS_STATE_DIR/alice.pomo ]] || fail "remove --purge deletes state directory"
[[ ! -e $desktop_file ]] || fail "remove --purge deletes .desktop entry"
pass "remove --purge deletes app directory and private data/config/cache"
