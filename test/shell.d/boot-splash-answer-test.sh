#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# An unlock's exit status always reaches the `plymouth ask-for-password` that
# waits for it. The initramfs's busybox drops what `read -t` has read when its
# time runs out, so a timed read of more than one byte can lose the start of an
# answer. The timed read here loses the first byte it is sent that way once.

test_tmp=$(mktemp -d)
run=$test_tmp/run
mkdir "$run"
sleep 60 >/dev/null &
session=$!
trap 'kill "$session" 2>/dev/null || true; rm -rf "$test_tmp"' EXIT
echo "$session" >"$run/session.pid"
touch "$run/ready"

for script in plymouth answer; do
  sed -e "s|/run/omarchy-splash|$run|g" -e 's|read -r -t 1|timed_read|' \
    "$ROOT/default/splash/$script" >"$test_tmp/$script"
done
grep -q timed_read "$test_tmp/plymouth" || fail "the wait for an answer reads with a time limit"

cat >"$test_tmp/timed-read.sh" <<'SH'
timed_read() {
  if [[ $1 == "-n" ]]; then
    read -r -t 1 "$@"
  elif [[ ! -e $CUT ]]; then
    IFS= read -r -t 1 -N 1 -u 3 _ && : >"$CUT"
    return 1
  else
    read -r -t 1 "$@"
  fi
}
SH

# Asks for a password whose unlock exits with status $1, and prints the status
# ask-for-password gives the hook.
ask() {
  local status=0 asking
  rm -f "$test_tmp/cut"
  CUT=$test_tmp/cut BASH_ENV=$test_tmp/timed-read.sh timeout 10 \
    bash "$test_tmp/plymouth" ask-for-password --command="exit-with $1" --number-of-tries=1 >/dev/null &
  asking=$!
  for _ in {1..250}; do
    [[ ! -s $run/request ]] || break
    sleep 0.02
  done
  timeout 10 bash "$test_tmp/answer" "$(sed -n 's/^id=//p' "$run/request")" bash -c "exit $1" </dev/null || true
  wait "$asking" || status=$?
  echo "$status"
}

for status in 0 2; do
  got=$(ask "$status")
  (( got == status )) || fail "an answer cut short by the read's time limit still arrives" "unlock exited $status, ask-for-password $got"
done
pass "an answer cut short by the read's time limit still arrives"

# The password that unlocks the disk is kept for the login only when people have
# keys of their own on it, and never when it was wrong.
mkdir "$test_tmp/bin"
cat >"$test_tmp/bin/cryptsetup" <<'SH'
#!/bin/bash
if [[ $1 == "luksDump" ]]; then
  echo "$TOKENS"
else
  [[ $(cat) == "right" ]] || exit 2
fi
SH
chmod +x "$test_tmp/bin/cryptsetup"
sed -i "s|/run/omarchy-unlock|$test_tmp/unlock|" "$test_tmp/answer"

unlock_with() {
  printf '%s' "$1" | TOKENS=$2 PATH="$test_tmp/bin:$PATH" timeout 10 \
    bash "$test_tmp/answer" 1 cryptsetup open --type luks /dev/fake root || true
}

people='{"tokens":{"0":{"type":"omarchy-user","keyslots":["0"],"uid":"1000"}}}'
unlock_with right '{"tokens":{}}'
[[ ! -e $test_tmp/unlock ]] || fail "one person's password is not kept"
unlock_with right "${people/'"0"],'/'],'}"
[[ ! -e $test_tmp/unlock ]] || fail "labels a factory reset left without keys are not people"
unlock_with wrong "$people"
[[ ! -e $test_tmp/unlock ]] || fail "a wrong password is not kept"
unlock_with right "$people"
[[ $(<"$test_tmp/unlock") == "right" && $(stat -c %a "$test_tmp/unlock") == "600" ]] ||
  fail "the password that unlocks a disk several people have keys to reaches the login, for root alone"
! compgen -G "$run/pw.*" >/dev/null || fail "no copy of a password is left behind"
pass "only a disk several people have keys to hands its password to the login"

# The text console doesn't read the password, so the login screen has to ask.
printf 'right' | TOKENS=$people PATH="$test_tmp/bin:$PATH" timeout 10 \
  bash "$test_tmp/answer" --console cryptsetup open --type luks /dev/fake root || fail "the text console unlock succeeds"
[[ -e $test_tmp/unlock && ! -s $test_tmp/unlock ]] || fail "a text console unlock leaves the login screen to ask"
pass "a text console unlock leaves the login screen to ask"
