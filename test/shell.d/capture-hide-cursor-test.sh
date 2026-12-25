#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export CALLS="$test_tmp/calls"
export PATH="$test_tmp:$PATH"
export XDG_RUNTIME_DIR="$test_tmp"

cat >"$test_tmp/hyprctl" <<'SH'
#!/bin/bash
case $1 in
  getoption) printf '{"bool": %s}\n' "${INVISIBLE:-false}" ;;
  eval) echo "$2" >>"$CALLS" ;;
  monitors) echo '[{"focused":true,"x":0,"y":0,"width":1280,"height":800,"scale":1}]' ;;
esac
SH
printf '#!/bin/bash\necho hyprpicker >>"$CALLS"\n' >"$test_tmp/hyprpicker"
printf '#!/bin/bash\necho slurp >>"$CALLS"\necho "1,1 10x10"\n' >"$test_tmp/slurp"
printf '#!/bin/bash\necho grim >>"$CALLS"\n' >"$test_tmp/grim"
for cmd in tesseract zbarimg wl-copy omarchy-notification-send omarchy-i18n; do
  printf '#!/bin/bash\necho ok\n' >"$test_tmp/$cmd"
done
chmod +x "$test_tmp"/*

# Join the background picker stub at the settle point so its log entry is ordered.
sleep() {
  [[ -z $! ]] || wait "$!" 2>/dev/null
  echo "sleep $1" >>"$CALLS"
}
export -f sleep

hidden='hl.config({ cursor = { invisible = true } })'
shown='hl.config({ cursor = { invisible = false } })'
for mode in text qr region; do
  script="$ROOT/bin/omarchy-capture-$mode"
  expected=$(printf '%s\n' "$hidden" "sleep 0.55" hyprpicker "sleep .1" "$shown" slurp)
  if [[ $mode != "region" ]]; then
    expected+=$'\n'$(printf '%s\n' "$hidden" "sleep 0.55" grim "$shown")
  fi

  : >"$CALLS"
  "$script" region >/dev/null
  [[ $(<"$CALLS") == "$expected" ]] || fail "$mode hides the pointer only for each grab" "$(<"$CALLS")"

  for state in true null; do
    : >"$CALLS"
    INVISIBLE=$state "$script" region >/dev/null
    [[ $(<"$CALLS") != *hl.config* ]] || fail "$mode changed a hidden or unknown pointer" "$(<"$CALLS")"
  done
done
pass "capture waits for the hidden pointer before each grab and restores it for selection"

: >"$CALLS"
"$ROOT/bin/omarchy-capture-region" fullscreen >/dev/null
[[ ! -s $CALLS ]] || fail "a fullscreen capture leaves the pointer setting alone" "$(<"$CALLS")"
pass "a fullscreen capture leaves the pointer setting alone"
