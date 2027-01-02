#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

home_dir="$work/home"
stub_bin="$work/bin"
data_home="$work/xdg-home"
real_sys="$work/real-sys"
link_sys="$work/link-sys"
mkdir -p "$home_dir" "$stub_bin" "$data_home/applications" "$real_sys/applications/sub"
ln -s "$real_sys" "$link_sys"

touch "$data_home/applications/foo.desktop"
touch "$real_sys/applications/foo.desktop"
touch "$real_sys/applications/sub/bar.desktop"

cat >"$stub_bin/pacman" <<'EOF'
#!/bin/bash
set -euo pipefail
[[ ${1:-} == "-Qo" ]] || exit 1
shift
for f in "$@"; do
  real=$(realpath -- "$f")
  case "$real" in
  */real-sys/applications/foo.desktop)
    printf '%s is owned by foo-pkg 1:2.4.0-3\n' "$real"
    ;;
  */real-sys/applications/sub/bar.desktop)
    printf '%s is owned by bar-pkg 0.9.1-1\n' "$real"
    ;;
  esac
done
printf '/nonexistent/untracked.desktop is owned by ghost-pkg 9.9.9-1\n'
EOF
chmod +x "$stub_bin/pacman"

# Trailing slashes, empty XDG_DATA_DIRS entries, and symlinked data dirs must still match pacman -Qo output.
output=$(HOME="$home_dir" \
  XDG_DATA_HOME="$data_home/" \
  XDG_DATA_DIRS=":$link_sys/:" \
  PATH="$stub_bin:$PATH" \
  "$ROOT/bin/omarchy-launch-versions")

expected=$'foo\t2.4.0\nsub-bar\t0.9.1'
[[ $output == "$expected" ]] || fail "omarchy-launch-versions matches canonical pacman -Qo paths with trailing slashes and symlinks" "actual:"$'\n'"$output"
pass "omarchy-launch-versions normalizes XDG dirs, symlink paths, and ignores unknown pacman entries"

ln -s "$real_sys/applications/sub" "$data_home/applications/alias"
ln -s "$real_sys/applications/sub" "$data_home/applications/second"
output=$(HOME="$home_dir" XDG_DATA_HOME="$data_home" XDG_DATA_DIRS="$real_sys" PATH="$stub_bin:$PATH" \
  "$ROOT/bin/omarchy-launch-versions")
expected=$'alias-bar\t0.9.1\nsecond-bar\t0.9.1\nfoo\t2.4.0\nsub-bar\t0.9.1'
[[ $output == "$expected" ]] || fail "nested directory links keep distinct launcher IDs alongside the direct entry" "actual:"$'\n'"$output"
pass "nested directory links keep distinct launcher IDs alongside the direct entry"
