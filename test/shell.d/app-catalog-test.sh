#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

catalog="$ROOT/default/apps/catalog.tsv"
[[ -r $catalog ]] || fail "catalog.tsv exists and is readable" "$catalog"

# 1. Catalog TSV schema integrity.
declare -A seen_entries=()
entry_count=0
line_no=0

while IFS= read -r line || [[ -n $line ]]; do
  (( line_no += 1 ))
  if [[ -z $line || $line == \#* ]]; then
    continue
  fi

  if [[ $line == *$'\t\t'* || $line == *$'\t' ]]; then
    fail "catalog.tsv has no empty tab fields" "line $line_no: $line"
  fi

  tab_only=${line//[^$'\t']/}
  field_count=$(( ${#tab_only} + 1 ))
  if (( field_count != 4 && field_count != 8 )); then
    fail "catalog.tsv rows have 4 or 8 tab-separated fields" "line $line_no has $field_count fields"
  fi

  IFS=$'\t' read -r col_id col_action col_method col_packages col_label col_extra col_cleanup col_done <<<"$line"

  [[ $col_id =~ ^[a-z0-9][a-z0-9-]*$ ]] ||
    fail "catalog.tsv id matches ^[a-z0-9][a-z0-9-]*$" "line $line_no: $col_id"

  [[ $col_action == "install" || $col_action == "remove" ]] ||
    fail "catalog.tsv action is install or remove" "line $line_no: $col_action"

  key="$col_action:$col_id"
  [[ -z ${seen_entries[$key]+x} ]] ||
    fail "catalog.tsv has no duplicate (id, action) entries" "duplicate $key at line $line_no"
  seen_entries[$key]=1

  if [[ $col_action == "install" ]]; then
    case $col_method in
      pacman | curated | aur) ;;
      *) fail "catalog.tsv install method is valid" "line $line_no: $col_method" ;;
    esac
    if [[ -n ${col_cleanup:-} && $col_cleanup != "-" ]]; then
      fail "catalog.tsv install entries do not specify cleanup paths" "line $line_no: $col_cleanup"
    fi
  else
    [[ $col_method == "drop" ]] ||
      fail "catalog.tsv remove method is drop" "line $line_no: $col_method"
    if [[ -n ${col_cleanup:-} && $col_cleanup != "-" ]]; then
      IFS='|' read -r -a paths <<<"$col_cleanup"
      for rel in "${paths[@]}"; do
        if [[ -z $rel || $rel == /* || $rel == ".." || $rel == ../* || $rel == */.. || $rel == */../* ]]; then
          fail "catalog.tsv cleanup paths are strictly relative without .." "line $line_no: $rel"
        fi
      done
    fi
  fi

  read -r -a pkgs <<<"$col_packages"
  (( ${#pkgs[@]} > 0 )) ||
    fail "catalog.tsv package list is non-empty" "line $line_no: $key"

  (( entry_count += 1 ))
done <"$catalog"

(( entry_count > 0 )) || fail "catalog.tsv contains at least one entry"
pass "catalog.tsv schema is valid ($entry_count entries)"

# 2. Every wrapper calling omarchy-app-catalog-run matches a catalog entry, and vice versa.
wrapper_count=0
declare -A seen_wrappers=()

for script in "$ROOT"/bin/omarchy-install-* "$ROOT"/bin/omarchy-remove-*; do
  [[ -f $script ]] || continue
  if ! grep -q 'omarchy-app-catalog-run' "$script"; then
    continue
  fi

  exec_line=$(grep -E '^exec "\$\(dirname -- "\$0"\)/omarchy-app-catalog-run" ' "$script" || true)
  [[ -n $exec_line ]] || fail "wrapper invokes omarchy-app-catalog-run via exec" "$script"

  read -r _ _ _ _ w_action w_id w_rest <<<"$exec_line"
  [[ $w_rest == '"$@"' ]] || fail "wrapper forwards arguments with \"\$@\"" "$script: $exec_line"

  key="$w_action:$w_id"
  [[ -n ${seen_entries[$key]+x} ]] ||
    fail "wrapper references an existing catalog.tsv entry" "$script -> $key"

  expected_name="omarchy-$w_action-$w_id"
  [[ $(basename -- "$script") == "$expected_name" ]] ||
    fail "wrapper filename matches catalog action and id" "$script != $expected_name"

  seen_wrappers[$key]=1
  (( wrapper_count += 1 ))
done

for key in "${!seen_entries[@]}"; do
  [[ -n ${seen_wrappers[$key]+x} ]] ||
    fail "every catalog.tsv entry has a matching wrapper in bin/" "$key"
done

(( wrapper_count == entry_count )) ||
  fail "wrapper count matches catalog entry count" "$wrapper_count != $entry_count"
pass "all $wrapper_count wrappers match catalog.tsv entries"

# 3. Stubbed execution tests.
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin" "$tmp_dir/home" "$tmp_dir/fixture/default/apps"
export TEST_LOG="$tmp_dir/log"
: >"$TEST_LOG"

for cmd in omarchy-pkg-add omarchy-pkg-add-curated omarchy-pkg-aur-add omarchy-pkg-drop pkill omarchy-launch-app; do
  cat >"$tmp_dir/bin/$cmd" <<SCRIPT
#!/bin/bash
printf '%s:%s\n' "$cmd" "\$*" >>"\$TEST_LOG"
SCRIPT
  chmod +x "$tmp_dir/bin/$cmd"
done

cat >"$tmp_dir/bin/setsid" <<'SCRIPT'
#!/bin/bash
exec "$@"
SCRIPT
chmod +x "$tmp_dir/bin/setsid"

cat >"$tmp_dir/fixture/default/apps/catalog.tsv" <<'TSV'
# Fixture catalog for testing all methods and guards
demo-pacman	install	pacman	pkg-alpha pkg-beta
demo-aur	install	aur	aur-gamma
demo-drop	remove	drop	pkg-old
demo-unsafe	remove	drop	pkg-bad	Bad App	-	../escape	-
TSV

run_with_stubs() {
  PATH="$tmp_dir/bin:$ROOT/bin:$PATH" HOME="$tmp_dir/home" "$@"
}

# 3a. pacman install
: >"$TEST_LOG"
run_with_stubs env OMARCHY_PATH="$tmp_dir/fixture" "$ROOT/bin/omarchy-app-catalog-run" install demo-pacman
grep -Fxq 'omarchy-pkg-add:pkg-alpha pkg-beta' "$TEST_LOG" ||
  fail "pacman install dispatches to omarchy-pkg-add" "$(cat "$TEST_LOG")"
pass "pacman install dispatches to omarchy-pkg-add"

# 3b. aur install
: >"$TEST_LOG"
run_with_stubs env OMARCHY_PATH="$tmp_dir/fixture" "$ROOT/bin/omarchy-app-catalog-run" install demo-aur
grep -Fxq 'omarchy-pkg-aur-add:aur-gamma' "$TEST_LOG" ||
  fail "aur install dispatches to omarchy-pkg-aur-add" "$(cat "$TEST_LOG")"
pass "aur install dispatches to omarchy-pkg-aur-add"

# 3c. drop remove (minimal 4-column row)
: >"$TEST_LOG"
run_with_stubs env OMARCHY_PATH="$tmp_dir/fixture" "$ROOT/bin/omarchy-app-catalog-run" remove demo-drop
grep -Fxq 'omarchy-pkg-drop:pkg-old' "$TEST_LOG" ||
  fail "drop remove dispatches to omarchy-pkg-drop" "$(cat "$TEST_LOG")"
pass "drop remove dispatches to omarchy-pkg-drop"

# 3d. curated install via real wrapper (with launch & output)
: >"$TEST_LOG"
out=$(run_with_stubs "$ROOT/bin/omarchy-install-ai-chatgpt")
for _ in {1..250}; do
  grep -Fxq 'omarchy-launch-app:-- /usr/bin/chatgpt' "$TEST_LOG" && break
  sleep 0.02
done
grep -Fxq 'omarchy-pkg-add-curated:openai-codex-desktop' "$TEST_LOG" ||
  fail "curated wrapper dispatches to omarchy-pkg-add-curated" "$(cat "$TEST_LOG")"
grep -Fxq 'omarchy-launch-app:-- /usr/bin/chatgpt' "$TEST_LOG" ||
  fail "curated wrapper launches configured binary" "$(cat "$TEST_LOG")"
[[ $out == *"Installing ChatGPT..."* && $out == *"Opening ChatGPT..."* && $out == *"ChatGPT has been installed."* ]] ||
  fail "curated wrapper prints expected progress and completion messages" "$out"
pass "curated install wrapper installs, launches, and reports completion"

# 3e. drop remove via real wrapper (pkill + cleanup + multi-line done message)
: >"$TEST_LOG"
mkdir -p "$tmp_dir/home/.config/retroarch" "$tmp_dir/home/.local/share/retroarch" "$tmp_dir/home/.cache/retroarch" "$tmp_dir/home/Games/roms"
out=$(run_with_stubs "$ROOT/bin/omarchy-remove-gaming-retroarch")
grep -q '^omarchy-pkg-drop:retroarch ' "$TEST_LOG" ||
  fail "retroarch wrapper drops retroarch packages" "$(cat "$TEST_LOG")"
[[ ! -e $tmp_dir/home/.config/retroarch && ! -e $tmp_dir/home/.local/share/retroarch && ! -e $tmp_dir/home/.cache/retroarch ]] ||
  fail "retroarch wrapper cleans configured home directories"
[[ -d $tmp_dir/home/Games/roms ]] ||
  fail "retroarch wrapper preserves ROMs directory"
[[ $out == *"RetroArch and its cores have been removed."* && $out == *"ROMs and BIOS files at ~/Games/roms and ~/Games/bios were left in place."* ]] ||
  fail "retroarch wrapper prints multi-line completion message" "$out"
pass "remove wrapper drops packages, cleans home paths, and prints multi-line done message"

# 4. Help flags, unknown IDs, extra arguments, and safety guards.
: >"$TEST_LOG"
run_with_stubs "$ROOT/bin/omarchy-app-catalog-run" -h >/dev/null ||
  fail "omarchy-app-catalog-run -h exits 0"
run_with_stubs "$ROOT/bin/omarchy-app-catalog-run" --help >/dev/null ||
  fail "omarchy-app-catalog-run --help exits 0"
run_with_stubs "$ROOT/bin/omarchy-install-ai-chatgpt" --help >/dev/null ||
  fail "wrapper --help exits 0"
[[ ! -s $TEST_LOG ]] || fail "--help does not execute package commands" "$(cat "$TEST_LOG")"
pass "-h and --help exit 0 without invoking package commands"

if err=$(run_with_stubs "$ROOT/bin/omarchy-app-catalog-run" install nonexistent-app 2>&1); then
  fail "unknown catalog id fails non-zero"
fi
[[ $err == *"unknown catalog entry"* ]] || fail "unknown id prints diagnostic to stderr" "$err"
pass "unknown catalog id fails non-zero with diagnostic"

if err=$(run_with_stubs "$ROOT/bin/omarchy-app-catalog-run" install ai-chatgpt extra-arg 2>&1); then
  fail "unexpected extra arguments fail non-zero"
fi
[[ $err == *"unexpected extra arguments"* ]] || fail "extra arguments print diagnostic to stderr" "$err"

if err=$(run_with_stubs "$ROOT/bin/omarchy-install-ai-chatgpt" unexpected-arg 2>&1); then
  fail "wrapper rejects unexpected extra arguments"
fi
[[ $err == *"unexpected extra arguments"* ]] || fail "wrapper extra arguments print diagnostic to stderr" "$err"
pass "unexpected extra arguments fail non-zero with diagnostic"

: >"$TEST_LOG"
if err=$(PATH="$tmp_dir/bin:$ROOT/bin:$PATH" env -u HOME "$ROOT/bin/omarchy-remove-ai-amp" 2>&1); then
  fail "remove entry with cleanup refuses to run when HOME is unset"
fi
[[ ! -s $TEST_LOG ]] || fail "unset HOME aborts before pkill or omarchy-pkg-drop" "$(cat "$TEST_LOG")"
pass "unset HOME fails safely before package drop or cleanup"

: >"$TEST_LOG"
mkdir -p "$tmp_dir/home/.config/amp-desktop" "$tmp_dir/home/.cache/amp-desktop-updater"
PATH="$tmp_dir/bin:$ROOT/bin:$PATH" HOME="$tmp_dir/home" env -u OMARCHY_PATH "$ROOT/bin/omarchy-remove-ai-amp" >/dev/null
grep -Fxq 'omarchy-pkg-drop:amp-desktop-bin' "$TEST_LOG" ||
  fail "wrapper works when OMARCHY_PATH is unset" "$(cat "$TEST_LOG")"
[[ ! -e $tmp_dir/home/.config/amp-desktop && ! -e $tmp_dir/home/.cache/amp-desktop-updater ]] ||
  fail "wrapper cleans up config when OMARCHY_PATH is unset"
pass "wrapper works when OMARCHY_PATH is unset"

: >"$TEST_LOG"
if err=$(run_with_stubs env OMARCHY_PATH="$tmp_dir/fixture" "$ROOT/bin/omarchy-app-catalog-run" remove demo-unsafe 2>&1); then
  fail "unsafe cleanup path fails non-zero"
fi
[[ $err == *"unsafe cleanup path"* && ! -s $TEST_LOG ]] ||
  fail "unsafe cleanup path aborts with diagnostic before package drop" "$err"
pass "unsafe cleanup path fails safely before package drop"
