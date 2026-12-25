#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/hyprctl" <<'SH'
#!/bin/bash
case $1 in
  getoption) printf '{"bool": %s}\n' "${INVISIBLE:-false}" ;;
  eval) printf '%s\n' "$2" >>"${CALLS:?}" ;;
  monitors) echo '[]' ;;
esac
SH
printf '#!/bin/bash\necho hyprpicker >>"${CALLS:?}"\n' >"$test_tmp/bin/hyprpicker"
# Cancelling the selection ends each script right after the freeze.
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/slurp"
# The settle after starting hyprpicker waits for its stub, so the order holds on a loaded machine.
cat >"$test_tmp/bin/sleep" <<'SH'
#!/bin/bash
[[ $1 == ".1" ]] || exit 0
for _ in {1..500}; do
  grep -q hyprpicker "${CALLS:?}" && exit 0
  /bin/sleep .01
done
SH
chmod +x "$test_tmp/bin"/*
export CALLS="$test_tmp/calls"
export PATH="$test_tmp/bin:$PATH"

run() {
  : >"$CALLS"
  XDG_RUNTIME_DIR="$test_tmp" "$ROOT/bin/$1" "${@:2}" >/dev/null 2>&1 || true
}

hidden='hl.config({ cursor = { invisible = true } })'
shown='hl.config({ cursor = { invisible = false } })'

for script in omarchy-capture-text omarchy-capture-qr "omarchy-capture-region region"; do
  read -r name mode <<<"$script"
  run "$name" $mode
  [[ $(head -n 3 "$CALLS") == "$hidden"$'\n'hyprpicker$'\n'"$shown" ]] ||
    fail "$name hides the pointer around the freeze" "$(cat "$CALLS")"

  INVISIBLE=true run "$name" $mode
  [[ $(cat "$CALLS") != *"$shown"* ]] ||
    fail "$name leaves an already hidden pointer hidden" "$(cat "$CALLS")"
done
pass "capture hides the pointer around the freeze and restores it"

run omarchy-capture-region fullscreen
[[ ! -s $CALLS ]] || fail "a fullscreen capture leaves the pointer setting alone" "$(cat "$CALLS")"
pass "a fullscreen capture leaves the pointer setting alone"
