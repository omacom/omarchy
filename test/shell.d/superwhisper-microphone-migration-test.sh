#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin" "$work/home/.config/superwhisper"
printf '%s\n' '{"toggleRecordingShortcut":"Alt+Space"}' >"$work/home/.config/superwhisper/preferences.json"

for cmd in omarchy-battery-present omarchy-pkg-present superwhisper; do
  printf '#!/bin/bash\nexit 0\n' >"$work/bin/$cmd"
done
cat >"$work/bin/systemctl" <<'STUB'
#!/bin/bash
echo "${SUPERWHISPER_STATE:-inactive}"
STUB
chmod +x "$work/bin/"*

run_migration() {
  HOME="$work/home" PATH="$work/bin:$PATH" SUPERWHISPER_STATE="$1" \
    bash -euo pipefail "$ROOT/migrations/1797249403.sh" >/dev/null 2>&1
}

for state in activating deactivating reloading; do
  status=0
  run_migration "$state" || status=$?
  (( status == 75 )) || fail "Superwhisper in state $state defers the migration with 75 (got $status)"
done
pass "a Superwhisper service in transition defers the migration instead of failing the update"

run_migration active || fail "an active Superwhisper finishes the migration"
pass "an active Superwhisper finishes the migration"
