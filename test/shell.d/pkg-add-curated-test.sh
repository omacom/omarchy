#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

policy="$ROOT/default/polkit/org.omarchy.pkg-add-curated.policy"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir "$test_tmp/bin"

# The command with the packaged paths pointed at this checkout.
command="$test_tmp/omarchy-pkg-add-curated"
sed -e "s|^policy=.*|policy=$policy|" -e "s|-x /usr/bin/omarchy-pkg-add-curated|-x $command|" "$ROOT/bin/omarchy-pkg-add-curated" >"$command"
chmod +x "$command"

for tool in sudo pkexec; do
  printf '#!/bin/bash\necho "%s $*" >>"$TEST_TMP/log"\n[[ ! -e $TEST_TMP/refused ]] || exit 1\ntouch "$TEST_TMP/installed"\n' "$tool" >"$test_tmp/bin/$tool"
done
printf '#!/bin/bash\n[[ -e $TEST_TMP/installed ]]\n' >"$test_tmp/bin/omarchy-pkg-present"
# pkcheck answers 2 when the session would have to authenticate.
printf '#!/bin/bash\necho "$2" >"$TEST_TMP/action"\n[[ -e $TEST_TMP/local ]] || exit 2\n' >"$test_tmp/bin/pkcheck"
chmod +x "$test_tmp/bin"/*

export TEST_TMP="$test_tmp" PATH="$test_tmp/bin:$PATH"

in_terminal() {
  rm -f "$test_tmp"/{log,installed}
  script -qec "'$command' claude-code" /dev/null </dev/null >/dev/null
}

without_terminal() {
  rm -f "$test_tmp"/{log,installed}
  "$command" claude-code </dev/null
}

in_terminal || fail "a curated app installs in a terminal that has to authenticate"
[[ $(<"$test_tmp/log") == "sudo /usr/bin/omarchy-pkg-add-curated claude-code" ]] ||
  fail "a terminal that has to authenticate, as over SSH, gets sudo" "$(<"$test_tmp/log")"
[[ $(<"$test_tmp/action") == "org.omarchy.pkg-add-curated.claude_code" ]] ||
  fail "polkit is asked about the package's own action" "$(<"$test_tmp/action")"
pass "a terminal that has to authenticate, as over SSH, gets sudo"

touch "$test_tmp/refused"
if in_terminal; then
  fail "a refused sudo fails the install"
fi
rm "$test_tmp/refused"
pass "a refused sudo fails the install"

without_terminal || fail "a curated app installs without a terminal"
[[ $(<"$test_tmp/log") == "pkexec /usr/bin/omarchy-pkg-add-curated claude-code" ]] ||
  fail "without a terminal pkexec asks in its dialog" "$(<"$test_tmp/log")"
pass "without a terminal pkexec asks in its dialog"

touch "$test_tmp/local"
in_terminal || fail "a curated app installs in the machine's own terminal"
[[ $(<"$test_tmp/log") == "pkexec /usr/bin/omarchy-pkg-add-curated claude-code" ]] ||
  fail "the machine's own terminal installs through pkexec, without a password" "$(<"$test_tmp/log")"
pass "the machine's own terminal installs through pkexec, without a password"

# The command derives an action's id from the package it installs.
while IFS=$'\t' read -r id package; do
  [[ $id == "org.omarchy.pkg-add-curated.${package//-/_}" ]] ||
    fail "curated action ids are the package name with underscores" "$id for $package"
done < <(sed -n -e 's|.*<action id="\(.*\)">.*|\1|p' -e 's|.*exec.argv1">\(.*\)</annotate>.*|\1|p' "$policy" | paste - -)
pass "curated action ids are the package name with underscores"
