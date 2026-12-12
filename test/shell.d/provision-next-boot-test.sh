#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A command queued for the next login runs once and leaves the queue; one that
# fails stays for the login after; only Omarchy commands can be queued.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/bin"
printf '#!/bin/bash\necho ran >>"%s/ran"\n' "$tmp" >"$tmp/bin/omarchy-test-finish"
printf '#!/bin/bash\n[[ -e "%s/app-closed" ]]\n' "$tmp" >"$tmp/bin/omarchy-test-retry"
chmod +x "$tmp/bin"/*
queue="$tmp/home/.local/state/omarchy/next-boot"
next_boot() { HOME="$tmp/home" OMARCHY_PATH="$tmp" "$ROOT/bin/omarchy-provision-next-boot" "$@"; }

next_boot >/dev/null 2>&1 || fail "with nothing queued it does nothing"
next_boot add "rm -rf ~" 2>/dev/null && fail "a shell line can't be queued"
next_boot add omarchy-test-finish
next_boot add omarchy-test-retry
next_boot add omarchy-test-removed
next_boot 2>/dev/null
[[ $(cat "$tmp/ran") == "ran" && ! -e $queue/omarchy-test-finish ]] || fail "a queued command runs and leaves the queue"
[[ -e $queue/omarchy-test-retry ]] || fail "a command that fails stays queued"
[[ ! -e $queue/omarchy-test-removed ]] || fail "a command that no longer exists leaves the queue"
touch "$tmp/app-closed"
next_boot
[[ $(cat "$tmp/ran") == "ran" && ! -e $queue/omarchy-test-retry ]] || fail "the next login runs only what is still queued"
pass "commands queued for the next login run once, and a failure waits for the login after"

printf '#!/bin/bash\necho sb-ran >>"%s/sb-ran"\n' "$tmp" >"$tmp/bin/omarchy-setup-security-secure-boot-resume"
chmod +x "$tmp/bin/omarchy-setup-security-secure-boot-resume"

LC_ALL=C next_boot add omarchy-setup-security-secure-boot-resume
[[ -e $queue/omarchy-setup-security-secure-boot-resume ]] ||
  fail "commands containing i can be queued under LC_ALL=C"
LC_ALL=C next_boot 2>/dev/null
[[ ! -e $queue/omarchy-setup-security-secure-boot-resume ]] ||
  fail "queued commands containing i execute and leave the queue under LC_ALL=C"
pass "commands containing i queue and run under LC_ALL=C"

tr_locale=""
if found_tr=$(locale -a 2>/dev/null | grep -iE '^tr_TR\.utf-?8$' | head -n1) && [[ -n $found_tr ]]; then
  tr_locale=$found_tr
fi

if [[ -n $tr_locale ]]; then
  LC_ALL=$tr_locale next_boot add omarchy-test-finish
  LC_ALL=$tr_locale next_boot add omarchy-setup-security-secure-boot-resume
  [[ -e $queue/omarchy-test-finish && -e $queue/omarchy-setup-security-secure-boot-resume ]] ||
    fail "commands containing i can be queued under Turkish locale"
  LC_ALL=$tr_locale next_boot 2>/dev/null
  [[ ! -e $queue/omarchy-test-finish && ! -e $queue/omarchy-setup-security-secure-boot-resume ]] ||
    fail "queued commands containing i execute and leave the queue under Turkish locale"
  [[ $(cat "$tmp/sb-ran") == $'sb-ran\nsb-ran' ]] ||
    fail "queued command containing i ran under Turkish locale"
  pass "commands containing i queue and run under Turkish locale"
else
  skip "tr_TR.UTF-8 unavailable; skipping Turkish collation assertions"
fi
