#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT

stub_bin="$root/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/pacman-conf" <<'STUB'
#!/bin/bash
[[ ${1:-} == "DBPath" ]] || exit 1
printf 'pacman-conf %s\n' "$*" >>"$PACMAN_CONF_LOG"
# Print a trailing slash, matching real pacman-conf DBPath.
db=$(sed -n 's/^DBPath = //p' "$OMARCHY_PACMAN_CONF" | head -n1)
[[ -n $db ]] || db="$FIXTURE_DB"
printf '%s/\n' "${db%/}"
STUB
chmod +x "$stub_bin/pacman-conf"

cat >"$stub_bin/pacman" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$PACMAN_LOG"

db="$FIXTURE_DB"
while (($#)); do
  case $1 in
    -Qo) shift ;;
    -b) db=$2; shift 2 ;;
    --) shift; break ;;
    *) shift ;;
  esac
done

case ${PACMAN_DURING_QO:-} in
  install) mkdir -p "$db/local/zed-1.0.0-1" ;;
  lock) touch "$db/db.lck" ;;
  conf) printf 'DBPath = %s/other-db\n' "${db%/db}" >"$OMARCHY_PACMAN_CONF" ;;
esac

if [[ ${PACMAN_QO_FAILS:-0} == 1 ]]; then
  printf 'error: failed to initialize alpm library\n' >&2
  exit 1
fi

rc=0
for f in "$@"; do
  # Match real pacman -Qo: canonicalize dirname via lrealpath before reporting.
  d=$(cd -P -- "$(dirname -- "$f")" 2>/dev/null && pwd || dirname -- "$f")
  norm="$d/$(basename -- "$f")"
  base="${norm##*/}"
  pkg="${base%.desktop}"
  dir=$(find "$db/local" -maxdepth 1 -mindepth 1 -type d -name "${pkg}-*" 2>/dev/null | head -n1)
  if [[ -n $dir ]]; then
    entry="${dir##*/}"
    ver="${entry#"${pkg}"-}"
    printf '%s is owned by %s %s\n' "$norm" "$pkg" "$ver"
    if [[ ${PACMAN_QO_DUAL_OWNED:-0} == 1 ]]; then
      printf '%s is owned by %s-alt %s\n' "$norm" "$pkg" "$ver"
    fi
    if [[ ${PACMAN_QO_TRUNCATE:-0} == 1 ]]; then
      exit 1
    fi
  else
    printf 'error: No package owns %s\n' "$norm" >&2
    ((rc++))
  fi
done

exit "$rc"
STUB
chmod +x "$stub_bin/pacman"

make_case() {
  local dir="$root/$1"
  mkdir -p "$dir/runtime" "$dir/home/.local/share/applications" "$dir/sys/applications" \
    "$dir/db/local/foot-1:1.20.2-1" "$dir/db/local/firefox-135.0-2"
  printf 'DBPath = %s/db\n' "$dir" >"$dir/pacman.conf"
  : >"$dir/sys/applications/foot.desktop"
  : >"$dir/sys/applications/firefox.desktop"
  : >"$dir/home/.local/share/applications/webapp1.desktop"
  : >"$dir/home/.local/share/applications/webapp2.desktop"
  echo "$dir"
}

run_versions() {
  local dir=$1
  shift
  : >"$dir/pacman.log"
  : >"$dir/pacman-conf.log"
  env PATH="$stub_bin:$PATH" HOME="$dir/home" XDG_DATA_HOME="$dir/home/.local/share" \
    XDG_DATA_DIRS="$dir/sys" XDG_RUNTIME_DIR="$dir/runtime" \
    FIXTURE_DB="$dir/db" OMARCHY_PACMAN_CONF="$dir/pacman.conf" \
    OMARCHY_PACMAN_DB_PATH="$dir/db" \
    PACMAN_LOG="$dir/pacman.log" PACMAN_CONF_LOG="$dir/pacman-conf.log" \
    "$@" "$ROOT/bin/omarchy-launch-versions"
}

queried() {
  [[ -s $1/pacman.log ]]
}

conf_queried() {
  [[ -s $1/pacman-conf.log ]]
}

expected=$'firefox\t135.0\nfoot\t1.20.2'

# Unchanged database and desktop entries answer from cache without asking pacman
# (even when multiple unowned user webapps cause pacman -Qo to exit >1).
dir=$(make_case reuse)
out=$(run_versions "$dir")
[[ $out == "$expected" ]] || fail "first run answers from pacman" "$out"
queried "$dir" || fail "first run asks pacman"
[[ -f $dir/runtime/omarchy-launch-versions ]] || fail "first run stores the version list"

out=$(run_versions "$dir")
[[ $out == "$expected" ]] || fail "cached run answers identically" "$out"
! queried "$dir" || fail "unchanged run does not ask pacman" "$(<"$dir/pacman.log")"
pass "an unchanged database and desktop set answers from cache without asking pacman"

# Installs, upgrades, and removals in the local database invalidate the cache.
mkdir "$dir/db/local/zed-0.180.0-1"
: >"$dir/sys/applications/zed.desktop"
out=$(run_versions "$dir")
[[ $out == $'firefox\t135.0\nfoot\t1.20.2\nzed\t0.180.0' ]] || fail "install reaches next run" "$out"
queried "$dir" || fail "install asks pacman"

mv "$dir/db/local/firefox-135.0-2" "$dir/db/local/firefox-136.0-1"
out=$(run_versions "$dir")
[[ $out == $'firefox\t136.0\nfoot\t1.20.2\nzed\t0.180.0' ]] || fail "upgrade reaches next run" "$out"
queried "$dir" || fail "upgrade asks pacman"

rmdir "$dir/db/local/zed-0.180.0-1"
out=$(run_versions "$dir")
[[ $out == $'firefox\t136.0\nfoot\t1.20.2' ]] || fail "removal reaches next run" "$out"
queried "$dir" || fail "removal asks pacman"
pass "database installs, upgrades, and removals invalidate the cache"

# Adding, removing, or retargeting a desktop entry invalidates the cache even
# when the pacman database itself did not change.
dir=$(make_case desktop-change)
run_versions "$dir" >/dev/null
rm "$dir/sys/applications/firefox.desktop"
out=$(run_versions "$dir")
[[ $out == $'foot\t1.20.2' ]] || fail "removed desktop entry drops from output" "$out"
queried "$dir" || fail "removed desktop entry asks pacman"

ln -s "$dir/sys/applications/foot.desktop" "$dir/home/.local/share/applications/alias.desktop"
: >"$dir/sys/applications/firefox.desktop"
run_versions "$dir" >/dev/null
queried "$dir" || fail "added symlink desktop entry asks pacman"
ln -sf "$dir/sys/applications/firefox.desktop" "$dir/home/.local/share/applications/alias.desktop"
run_versions "$dir" >/dev/null
queried "$dir" || fail "retargeted symlink desktop entry asks pacman"
pass "desktop entry additions, removals, and symlink retargets invalidate the cache"

# Without OMARCHY_PACMAN_DB_PATH, pacman-conf DBPath is called once on cold miss,
# skipped on both warm hits and post-transaction misses when pacman.conf is
# unchanged, and re-queried immediately when pacman.conf changes.
dir=$(make_case dbpath)
out=$(run_versions "$dir" OMARCHY_PACMAN_DB_PATH=)
[[ $out == "$expected" ]] || fail "first run via pacman-conf answers" "$out"
conf_queried "$dir" || fail "first run asks pacman-conf DBPath"
[[ -f $dir/runtime/omarchy-launch-versions ]] || fail "dbpath from pacman-conf is cached"

out=$(run_versions "$dir" OMARCHY_PACMAN_DB_PATH=)
[[ $out == "$expected" ]] || fail "warm hit via pacman.conf answers identically" "$out"
! queried "$dir" || fail "warm hit skips pacman"
! conf_queried "$dir" || fail "warm hit skips pacman-conf"

mv "$dir/db/local/foot-1:1.20.2-1" "$dir/db/local/foot-1:1.21.0-1"
out=$(run_versions "$dir" OMARCHY_PACMAN_DB_PATH=)
[[ $out == $'firefox\t135.0\nfoot\t1.21.0' ]] || fail "upgrade under pacman-conf DBPath reaches next run" "$out"
queried "$dir" || fail "upgrade under pacman-conf DBPath asks pacman"
! conf_queried "$dir" || fail "post-transaction miss reuses cached DBPath while pacman.conf is unchanged"

mkdir -p "$dir/db2/local/foot-1:2.0.0-1"
printf 'DBPath = %s/db2\n' "$dir" >"$dir/pacman.conf"
out=$(run_versions "$dir" OMARCHY_PACMAN_DB_PATH= FIXTURE_DB="$dir/db2")
[[ $out == $'foot\t2.0.0' ]] || fail "editing pacman.conf invalidates cached DBPath" "$out"
conf_queried "$dir" || fail "editing pacman.conf re-asks pacman-conf DBPath"

# Symlinked pacman.conf (preserved by helpers that replace the target) must
# invalidate when the target changes even though the symlink itself does not.
mkdir -p "$dir/db3/local/foot-1:3.0.0-1"
printf 'DBPath = %s/db2\n' "$dir" >"$dir/pacman.conf.target"
ln -sf "$dir/pacman.conf.target" "$dir/pacman.conf.link"
run_versions "$dir" OMARCHY_PACMAN_CONF="$dir/pacman.conf.link" OMARCHY_PACMAN_DB_PATH= FIXTURE_DB="$dir/db2" >/dev/null
printf 'DBPath = %s/db3\n' "$dir" >"$dir/pacman.conf.target"
out=$(run_versions "$dir" OMARCHY_PACMAN_CONF="$dir/pacman.conf.link" OMARCHY_PACMAN_DB_PATH= FIXTURE_DB="$dir/db3")
[[ $out == $'foot\t3.0.0' ]] || fail "editing symlinked pacman.conf target invalidates cached DBPath" "$out"
conf_queried "$dir" || fail "editing symlinked pacman.conf target re-asks pacman-conf DBPath"
pass "the stamp follows pacman.conf and skips pacman-conf until pacman.conf changes"

# Crafted unowned filenames, dangling symlinks, owned *.desktop directories, and
# non-canonical/duplicated XDG_DATA_DIRS with trailing slashes stay intact.
dir=$(make_case adversarial-paths)
ln -s "$dir/sys" "$dir/sys_link"
ln -s /nonexistent/missing.desktop "$dir/home/.local/share/applications/dead.desktop"
: >"$dir/home/.local/share/applications/x is owned by evil 6.6.6-1.desktop"
mkdir -p "$dir/sys/applications/fake.desktop"
out=$(run_versions "$dir" XDG_DATA_DIRS=":$dir/sys_link/:$dir/sys/:")
[[ $out == "$expected" ]] || fail "adversarial paths preserve exact output" "$out"
[[ -f $dir/runtime/omarchy-launch-versions ]] || fail "adversarial paths still cache cleanly"
# Deduplicated XDG_DATA_DIRS queries each owned file once, not twice.
grep -q "foot.desktop.*foot.desktop" "$dir/pacman.log" && fail "duplicated XDG_DATA_DIRS was not deduplicated"
out=$(run_versions "$dir" XDG_DATA_DIRS=":$dir/sys_link/:$dir/sys/:")
[[ $out == "$expected" ]] || fail "adversarial cached hit preserves exact output" "$out"
! queried "$dir" || fail "adversarial cached hit skips pacman"
pass "trailing slashes, symlinks, duplicates, directories, and crafted filenames stay exact"

# A query while pacman holds db.lck is answered once and never stored.
dir=$(make_case locked)
touch "$dir/db/db.lck"
out=$(run_versions "$dir")
[[ $out == "$expected" ]] || fail "locked run still answers" "$out"
[[ ! -e $dir/runtime/omarchy-launch-versions ]] || fail "locked run stores nothing"
rm "$dir/db/db.lck"
run_versions "$dir" >/dev/null
queried "$dir" || fail "run after unlock asks pacman"
[[ -f $dir/runtime/omarchy-launch-versions ]] || fail "run after unlock stores the list"
pass "a list read while pacman holds its lock is used once and never stored"

# A transaction or pacman.conf change landing mid-query is never stored.
for during in install lock conf; do
  dir=$(make_case "during-$during")
  if [[ $during == "conf" ]]; then
    run_versions "$dir" OMARCHY_PACMAN_DB_PATH= PACMAN_DURING_QO="$during" >/dev/null
  else
    run_versions "$dir" PACMAN_DURING_QO="$during" >/dev/null
  fi
  queried "$dir" || fail "mid-query run asks pacman ($during)"
  [[ ! -e $dir/runtime/omarchy-launch-versions ]] || fail "mid-query list is never stored ($during)"
  rm -f "$dir/db/db.lck"
  run_versions "$dir" >/dev/null
  queried "$dir" || fail "next run after mid-query change asks pacman ($during)"
done
pass "a list read across a concurrent transaction or config change is never stored"

# Failed or truncated queries (even when dual-owned files inflate line counts)
# are never stored.
dir=$(make_case failed)
run_versions "$dir" PACMAN_QO_FAILS=1 >/dev/null
[[ ! -e $dir/runtime/omarchy-launch-versions ]] || fail "failed query stores nothing"
run_versions "$dir" PACMAN_QO_TRUNCATE=1 >/dev/null
[[ ! -e $dir/runtime/omarchy-launch-versions ]] || fail "truncated query stores nothing"
run_versions "$dir" PACMAN_QO_DUAL_OWNED=1 PACMAN_QO_TRUNCATE=1 >/dev/null
[[ ! -e $dir/runtime/omarchy-launch-versions ]] || fail "dual-owned truncated query stores nothing"
pass "failed or truncated pacman queries are never stored"

# A well-formed cache file with a stale DB stamp or wrong DBPath is ignored and replaced.
dir=$(make_case stale)
run_versions "$dir" >/dev/null
live_hash=$(awk -F '\t' 'NR == 1 { print $4 }' "$dir/runtime/omarchy-launch-versions")
live_local=$(awk -F '\t' 'NR == 1 { print $3 }' "$dir/runtime/omarchy-launch-versions")
printf '%s\t%s\t%s\t%s\n%s\n' "-" "$dir/db" "0:0:0:0" "$live_hash" $'fake\t9.9.9' >"$dir/runtime/omarchy-launch-versions"
out=$(run_versions "$dir")
[[ $out == "$expected" ]] || fail "stale cache is ignored" "$out"
queried "$dir" || fail "stale cache makes the run ask pacman"
! grep -q '^fake' "$dir/runtime/omarchy-launch-versions" || fail "stale cache was replaced"
printf '%s\t%s\t%s\t%s\n%s\n' "-" "$dir/other-db" "$live_local" "$live_hash" $'fake\t9.9.9' >"$dir/runtime/omarchy-launch-versions"
out=$(run_versions "$dir")
[[ $out == "$expected" ]] || fail "wrong DBPath cache is ignored" "$out"
queried "$dir" || fail "wrong DBPath cache makes the run ask pacman"
pass "a well-formed list stored under a stale stamp or wrong DBPath is ignored and replaced"

# Running from a deleted working directory still answers and caches cleanly.
dir=$(make_case deleted-cwd)
mkdir -p "$dir/gone"
out=$(cd "$dir/gone" && rmdir "$dir/gone" && run_versions "$dir")
[[ $out == "$expected" ]] || fail "deleted cwd still answers" "$out"
[[ -f $dir/runtime/omarchy-launch-versions ]] || fail "deleted cwd still stores the list"
pass "a deleted working directory still answers and caches cleanly"

# Missing or nonexistent XDG_RUNTIME_DIR still answers cleanly with zero stderr.
dir=$(make_case no-runtime)
stderr_out=$(run_versions "$dir" XDG_RUNTIME_DIR= 2>&1 >/dev/null)
[[ -z $stderr_out ]] || fail "empty runtime dir writes no stderr" "$stderr_out"
[[ -z $(ls -A "$dir/runtime") ]] || fail "empty runtime dir stores nothing"
stderr_out=$(run_versions "$dir" XDG_RUNTIME_DIR="$dir/missing-runtime" 2>&1 >/dev/null)
[[ -z $stderr_out ]] || fail "nonexistent runtime dir writes no stderr" "$stderr_out"
[[ ! -e $dir/missing-runtime ]] || fail "nonexistent runtime dir is not created"
pass "empty or nonexistent XDG_RUNTIME_DIR answers cleanly and stores nothing"
