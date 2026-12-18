#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

cat >"$test_tmp/getconf" <<'SH'
#!/bin/bash
[[ $1 == "PAGESIZE" ]] || exit 2
printf '%s\n' "$TEST_PAGE_SIZE"
exit "$TEST_GETCONF_STATUS"
SH

for helper in omarchy-pkg-add omarchy-plugin-enable omarchy-launch-app; do
  printf '#!/bin/bash\nprintf "%%s %%s\\n" "${0##*/}" "$*" >&3\n' >"$test_tmp/$helper"
done
chmod +x "$test_tmp"/{getconf,omarchy-pkg-add,omarchy-plugin-enable,omarchy-launch-app}

install_dropbox() {
  PATH="$test_tmp:/usr/bin:/bin" HOME="$test_tmp" TEST_PAGE_SIZE="$1" TEST_GETCONF_STATUS="${2:-0}" \
    "$ROOT/bin/omarchy" install service dropbox 3>&1 >"$test_tmp/out" 2>"$test_tmp/err"
}

# FD 3 keeps the capture pipe open for the background launch stub as well.
for page_size in 16384 65536; do
  if calls=$(install_dropbox "$page_size"); then
    fail "Dropbox installer rejects $page_size-byte pages" "$calls"
  fi
  [[ -z $calls ]] || fail "unsupported page sizes have no install side effects" "$calls"
  grep -Fq '4 KiB' "$test_tmp/err" || fail "Dropbox installer explains the page-size requirement"
done
pass "16 KiB and 64 KiB pages are rejected before any install side effects"

if calls=$(install_dropbox 4096 1); then
  fail "Dropbox installer rejects a failed page-size check" "$calls"
fi
[[ -z $calls ]] || fail "a failed page-size check has no install side effects" "$calls"
pass "a failed page-size check is not mistaken for success"

calls=$(install_dropbox 4096) || fail "Dropbox installer accepts 4 KiB pages" "$(cat "$test_tmp/err")"
expected=$'omarchy-pkg-add dropbox dropbox-cli libappindicator python-gpgme\nomarchy-plugin-enable omarchy.dropbox\nomarchy-launch-app -- dropbox-cli start'
[[ $calls == "$expected" ]] || fail "4 KiB path installs, enables and starts Dropbox" "$calls"
pass "4 KiB pages still go through the existing Dropbox setup"
