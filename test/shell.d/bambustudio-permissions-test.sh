#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

root="$test_tmp/bambustudio-bin"
mkdir -p "$root/bin" "$root/resources"
printf '#!/bin/bash\n' >"$root/bin/bambu-studio"
chmod 700 "$root/bin" "$root/resources" "$root/bin/bambu-studio"

mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/sudo" <<'SH'
#!/bin/bash
[[ $1 == "-n" ]] || exit 1
shift
[[ -z ${NO_SUDO:-} ]] || exit 1
exec "$@"
SH
printf '#!/bin/bash\necho wheel\n' >"$test_tmp/bin/id"
chmod +x "$test_tmp/bin/sudo" "$test_tmp/bin/id"
export PATH="$test_tmp/bin:$PATH"

repair() {
  OMARCHY_BAMBUSTUDIO_ROOT="$root" "$ROOT/bin/omarchy-bambustudio-permissions"
}

# Root never asks sudo, so there is nothing to wait for.
if (( EUID != 0 )); then
  status=0
  NO_SUDO=1 repair >/dev/null || status=$?
  (( status == 75 )) || fail "without sudo authorization the repair stays pending" "status $status"
  pass "the repair waits for sudo authorization instead of prompting"
fi

repair
[[ -z $(find "$root" \( -type d ! -perm -005 -o -type f ! -perm -004 \)) ]] ||
  fail "Bambu Studio's install tree is readable and searchable by other users"
[[ -n $(find "$root/bin/bambu-studio" -perm -001) ]] ||
  fail "Bambu Studio's program is executable by other users"
pass "Bambu Studio's install tree is readable by a normal user"

NO_SUDO=1 repair || fail "a repaired tree needs no sudo"
pass "a repaired tree needs no sudo"
