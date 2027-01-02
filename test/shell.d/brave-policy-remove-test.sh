#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

bin=$tmp/bin home=$tmp/home etc=$tmp/brave-etc outside=$tmp/outside copy=$tmp/omarchy-remove-browser
mkdir -p "$bin" "$home/.config" "$outside"
# Rewrite /etc/brave into the scratch tree so host policy files are never touched.
sed "s|/etc/brave|$etc|g" "$ROOT/bin/omarchy-remove-browser" >"$copy" && chmod +x "$copy"
grep -qF -- "$etc" "$copy" && ! grep -qF '/etc/brave' "$copy" ||
  fail "test copy rewrites every /etc/brave path into temp storage"

printf '#!/bin/bash\nexec "$@"\n' >"$bin/sudo"
printf '#!/bin/bash\nexit "${TEST_DROP_STATUS:-0}"\n' >"$bin/omarchy-pkg-drop"
printf '#!/bin/bash\n[[ ${1:-} == "-Q" ]] || exit 98\nshift\n[[ ${1:-} == "--" ]] && shift\n[[ -n ${TEST_SIBLING:-} && ${1:-} == "$TEST_SIBLING" ]]\n' >"$bin/pacman"
printf '#!/bin/bash\nexit 0\n' >"$bin/omarchy-cmd-default-browser"
chmod +x "$bin/"*

owned=("$etc/policies/managed/"{color.json,omarchy.json,omarchy-low-memory.json} "$etc/policies/recommended/omarchy.json")
admin=("$etc/policies/managed/admin.json" "$etc/policies/recommended/admin.json" "$etc/custom.conf")
seed() {
  rm -rf "$etc" && mkdir -p "$etc/policies/managed" "$etc/policies/recommended"
  touch "${owned[@]}" "${admin[@]}"
}
run_remove() {
  HOME="$home" OMARCHY_SUDO="$bin/sudo" PATH="$bin:$ROOT/bin:$PATH" "$copy" "$1" >"$tmp/out" 2>&1
}

for spec in "brave:brave-origin-bin" "brave-origin:brave-bin"; do
  IFS=: read -r variant sibling <<<"$spec"
  seed
  TEST_SIBLING="" run_remove "$variant" || fail "removing last $variant succeeds" "$(<"$tmp/out")"
  for f in "${owned[@]}"; do [[ ! -e $f ]] || fail "removing last $variant deletes ${f#"$etc"/}"; done
  for f in "${admin[@]}"; do [[ -f $f ]] || fail "removing last $variant preserves ${f#"$etc"/}"; done

  seed
  TEST_SIBLING="$sibling" run_remove "$variant" || fail "removing $variant with $sibling succeeds" "$(<"$tmp/out")"
  for f in "${owned[@]}" "${admin[@]}"; do [[ -f $f ]] || fail "removing $variant with $sibling keeps ${f#"$etc"/}"; done
done

rm -rf "$etc" && mkdir -p "$etc/policies" && touch "$outside/"{color.json,admin.json}
ln -s "$outside" "$etc/policies/managed"
TEST_SIBLING="" run_remove brave || fail "removing brave skips symlinked managed dir" "$(<"$tmp/out")"
[[ -L $etc/policies/managed && -f $outside/color.json && -f $outside/admin.json ]] ||
  fail "removing brave does not follow a symlinked policies/managed directory"

seed
status=0
TEST_DROP_STATUS=17 TEST_SIBLING="" run_remove brave || status=$?
(( status == 17 )) && [[ -f $etc/policies/managed/omarchy.json && -f $etc/policies/managed/admin.json ]] ||
  fail "removing brave propagates omarchy-pkg-drop failure without touching policies" "status=$status"

rm -rf "$etc" && mkdir -p "$etc/policies/managed/color.json" && touch "$etc/policies/managed/admin.json"
if TEST_SIBLING="" run_remove brave; then
  fail "removing brave propagates policy rm failure"
fi
[[ -d $etc/policies/managed/color.json && -f $etc/policies/managed/admin.json ]] ||
  fail "failed policy rm leaves directory and admin file intact"
pass "brave policy removal preserves admin files, sibling policies, symlinks, and errors"
