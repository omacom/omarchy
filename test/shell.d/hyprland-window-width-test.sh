#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

home_dir="$work/home"
stub_bin="$work/bin"
width_file="$work/width"
calls_file="$work/hyprctl.calls"
mkdir -p "$home_dir" "$stub_bin"
echo 900 >"$width_file"

cat >"$stub_bin/hyprctl" <<'EOF'
#!/bin/bash
set -euo pipefail

printf '%s\n' "$*" >>"$HYPRCTL_CALLS"

seen_sep=0
if [[ ${1:-} == "--" ]]; then
  seen_sep=1
  shift
fi

case "${1:-}" in
activewindow)
  w=$(<"$WIDTH_FILE")
  printf '{"address":"0x1234","class":"kitty","workspace":{"id":2},"size":[%s,700]}\n' "$w"
  ;;
clients)
  w=$(<"$WIDTH_FILE")
  printf '[{"address":"0x1234","size":[%s,700]}]\n' "$w"
  ;;
dispatch)
  shift
  if [[ ${1:-} == hl.dsp.* ]]; then
    exit 1
  fi
  # Mimic real hyprctl rejecting leading-dash args unless -- preceded dispatch.
  if (( ! seen_sep )); then
    for arg in "$@"; do
      if [[ $arg == -* ]]; then
        echo "unexpected flag: $arg" >&2
        exit 1
      fi
    done
  fi
  if [[ ${1:-} != "resizewindowpixel" || $# -ne 2 ]]; then
    echo "bad dispatch: $*" >&2
    exit 1
  fi
  if [[ $2 =~ ^(-?[0-9]+)\ 0,address:0x1234$ ]]; then
    delta="${BASH_REMATCH[1]}"
    w=$(<"$WIDTH_FILE")
    echo $((w + delta)) >"$WIDTH_FILE"
  else
    echo "bad resizewindowpixel payload: $2" >&2
    exit 1
  fi
  ;;
*)
  exit 1
  ;;
esac
EOF

printf '#!/bin/bash\nexit 0\n' >"$stub_bin/omarchy-notification-send"
printf '#!/bin/bash\nprintf "%%s\\n" "$*"\n' >"$stub_bin/omarchy-i18n"
chmod +x "$stub_bin"/*

run_width() {
  HOME="$home_dir" PATH="$stub_bin:$PATH" \
    WIDTH_FILE="$width_file" HYPRCTL_CALLS="$calls_file" \
    "$ROOT/bin/omarchy-hyprland-window-width" "$@"
}

# Save 900px, grow window to 1100px, then restore (requires negative delta fallback).
run_width save >/dev/null
echo 1100 >"$width_file"
run_width restore

[[ $(<"$width_file") == "900" ]] || fail "restore brings width back to 900 via resizewindowpixel" "got $(<"$width_file")"
grep -q -- '-- dispatch resizewindowpixel -210 0,address:0x1234' "$calls_file" ||
  fail "fallback uses hyprctl -- dispatch resizewindowpixel with target window" "$(<"$calls_file")"
pass "omarchy-hyprland-window-width restores via resizewindowpixel with -- for negative deltas"
