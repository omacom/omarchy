#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Start with color enabled; the no-color scenarios opt in below.
unset NO_COLOR

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

# The launcher ends by taking over the process, so source it short of that line
# and its half of the question can be asked here, without a terminal to draw on.
about="$ROOT/bin/omarchy-launch-about"
grep -q '^presize_window ' "$about" || fail "About launcher can be sourced short of its launch"
sed '/^render_args=(--render)$/,$d' "$about" >"$tmp_dir/about.bash"

export HOME="$tmp_dir/home"
export PATH="$ROOT/bin:$PATH"
# The launcher keeps its translated config in the runtime directory, and once
# About has been opened for real, the fastfetch stand-ins below would be asked
# about that file instead of answering for themselves.
export XDG_RUNTIME_DIR="$tmp_dir/runtime"
mkdir -p "$HOME/.config/omarchy/branding"
printf '%s\n' '████████' '████████' >"$HOME/.config/omarchy/branding/about.txt"

source "$tmp_dir/about.bash"

fastfetch() {
  if [[ ${1:-} == --list-config-paths ]]; then
    printf '%s\n' "$HOME/.config/fastfetch/" "$OMARCHY_FASTFETCH_DIR/ (*)"
  else
    printf '%s\0' "$@" >"$tmp_dir/fastfetch-args"
  fi
}
mkdir -p "$HOME/.config/fastfetch"
touch "$HOME/.config/fastfetch/config.jsonc"
about_fastfetch --pipe false
mapfile -d '' -t fetched_args <"$tmp_dir/fastfetch-args"
[[ ${#fetched_args[@]} == 2 && ${fetched_args[0]} == --pipe && ${fetched_args[1]} == false ]] ||
  fail "custom fastfetch configs retain control of their logo"
pass "About preserves custom fastfetch logo configuration"
rm "$HOME/.config/fastfetch/config.jsonc"
about_fastfetch --pipe false
mapfile -d '' -t fetched_args <"$tmp_dir/fastfetch-args"
[[ ${#fetched_args[@]} == 6 && ${fetched_args[0]} == --logo-type && ${fetched_args[1]} == file && ${fetched_args[3]} == "$LOGO_FILE" ]] ||
  fail "the default About config still receives the branding file"
pass "default About configuration still uses its branding file"

mkdir -p "${ABOUT_CONFIG%/*}"
printf '%s\n' '{"modules":["title"]}' > "$ABOUT_CONFIG"
about_fastfetch --pipe false
mapfile -d '' -t fetched_args <"$tmp_dir/fastfetch-args"
[[ "${fetched_args[*]}" == "--logo-type file --logo $LOGO_FILE -c $ABOUT_CONFIG --pipe false" ]] ||
  fail "the translated About configuration retains its branding file"
pass "the translated About configuration retains its branding file"
