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
exec "$@"
SH
chmod +x "$test_tmp/bin/sudo"
export PATH="$test_tmp/bin:$PATH"

OMARCHY_BAMBUSTUDIO_ROOT="$root" "$ROOT/bin/omarchy-bambustudio-permissions"

[[ -r $root/bin/bambu-studio && -x $root/bin ]] ||
  fail "Bambu Studio's program directory is readable and searchable"
[[ -r $root/resources ]] ||
  fail "Bambu Studio's resources directory is readable"
pass "Bambu Studio's install tree is readable by a normal user"
