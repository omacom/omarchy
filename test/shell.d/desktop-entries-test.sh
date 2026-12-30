#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Ensure this checkout's Rust core is present when Cargo is available (CI builds
# it beforehand since the test VM has no Cargo; local runs with Cargo build it
# on demand, while local runs without Cargo or a prebuilt core test the Bash
# fallback and skip the Rust checks).
rust_core="$ROOT/cmd/omarchy-desktop-entries/build/omarchy-desktop-entries-core"
has_rust_core=0
if command -v cargo >/dev/null; then
  mkdir -p "$ROOT/cmd/omarchy-desktop-entries/build"
  (cd "$ROOT/cmd/omarchy-desktop-entries" && cargo build --release --locked --target-dir "$ROOT/cmd/omarchy-desktop-entries/target" >/dev/null) ||
    fail "desktop-entries Rust core builds"
  tmp_core="$ROOT/cmd/omarchy-desktop-entries/build/.omarchy-desktop-entries-core.$$"
  cp -f "$ROOT/cmd/omarchy-desktop-entries/target/release/omarchy-desktop-entries-core" "$tmp_core"
  chmod 755 "$tmp_core"
  mv -f "$tmp_core" "$rust_core"
  has_rust_core=1
else
  for candidate in \
    "$ROOT/bin/omarchy-desktop-entries-core" \
    "$ROOT/cmd/omarchy-desktop-entries/build/omarchy-desktop-entries-core" \
    "$ROOT/cmd/omarchy-desktop-entries/target/release/omarchy-desktop-entries-core"; do
    if [[ -x $candidate ]]; then
      rust_core="$candidate"
      has_rust_core=1
      break
    fi
  done
  if (( ! has_rust_core )) && found=$(command -v omarchy-desktop-entries-core 2>/dev/null) && [[ -x $found ]]; then
    rust_core="$found"
    has_rust_core=1
  fi
fi

orig_home=$HOME
orig_xdg_set=${XDG_DATA_DIRS+set}
orig_xdg=${XDG_DATA_DIRS:-}

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export HOME="$scratch/home" XDG_DATA_DIRS="$scratch/system:$scratch/ven[dor]*" LC_ALL=C

entry() {
  local path=$1
  mkdir -p "${path%/*}"
  printf '[Desktop Entry]\n%s\n' "$2" > "$path"
}

entry "$HOME/.local/share/applications/override.desktop" 'Name=Visible override'
entry "$HOME/.local/share/applications/kde-foo.desktop" 'Name=Visible nested override'
entry "$scratch/system/applications/kde/foo.desktop" 'Hidden=true'
entry "$scratch/system/applications/override.desktop" 'Hidden=true'
entry "$HOME/.local/share/applications/user-hidden.desktop" 'Hidden=true'
entry "$scratch/system/applications/user-hidden.desktop" 'Name=Visible system entry'
entry "$scratch/system/applications/nested/space name.desktop" 'NoDisplay=true'
entry "$scratch/system/applications/nested/deeper/app.desktop" 'OnlyShowIn=GNOME;'
entry "$scratch/system/applications/visible.desktop" 'OnlyShowIn=Hyprland;GNOME;'
entry "$scratch/system/applications/not-hyprland.desktop" 'NotShowIn=Hyprland;'
entry "$scratch/system/applications/other-section.desktop" $'Name=Visible\n[Desktop Action Hidden]\nHidden=true'
entry "$scratch/system/applications/quote\" app.desktop" 'NoDisplay=true'
entry "$scratch/ven[dor]*/applications/vendor.desktop" 'Hidden=true'
entry "$HOME/.nix-profile/share/applications/nix.desktop" 'NoDisplay=true'
entry "$HOME/.local/share/applications/agent.desktop" 'X-Omarchy-Dock-Click=new'
entry "$scratch/system/applications/agent.desktop" 'X-Omarchy-Dock-Click=workspace'
entry "$scratch/system/applications/files.desktop" $'NoDisplay=true\nX-Omarchy-Dock-Click=workspace'

no_fallback_bin="$scratch/no-fallback-bin"
mkdir -p "$no_fallback_bin"
for cmd in find awk; do
  cat > "$no_fallback_bin/$cmd" <<EOF
#!/bin/bash
touch "$scratch/fallback-invoked"
printf 'unexpected bash fallback: %s\n' "\$0" >&2
exit 99
EOF
  chmod +x "$no_fallback_bin/$cmd"
done

actual_out="$scratch/actual.out"
rust_out="$scratch/rust.out"
bash_out="$scratch/bash.out"
live_rust_out="$scratch/live-rust.out"
live_bash_out="$scratch/live-bash.out"

OMARCHY_DESKTOP_ENTRIES_DISABLE_RUST=1 bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy' > "$bash_out"

hidden=$(awk -F'\t' '$1 == "hidden" { print $2 }' "$bash_out")
expected=$'user-hidden\nfiles\nnested-deeper-app\nnested-space name\nnot-hyprland\nquote" app\nvendor\nnix'
[[ $hidden == "$expected" ]] || fail "hidden entries changed IDs, directory precedence, or desktop visibility: $hidden"
pass "hidden entries preserve nested IDs, unusual filenames, overrides, and desktop filters"

clicks=$(awk -F'\t' '$1 == "dock-click" { print $2 " " $3 }' "$bash_out")
[[ $clicks == $'new agent\nworkspace files' ]] || fail "dock click modes ignore X-Omarchy-Dock-Click or its overrides: $clicks"
pass "dock click modes come from X-Omarchy-Dock-Click, with the user's entry winning"

if (( ! has_rust_core )); then
  skip "no cargo or prebuilt omarchy-desktop-entries-core; skipping Rust core dispatch and parity checks"
  exit 0
fi

OMARCHY_DESKTOP_ENTRIES_DISABLE_RUST=0 PATH="$no_fallback_bin:$PATH" bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy' > "$actual_out"
[[ ! -e $scratch/fallback-invoked ]] || fail "desktop-entries.sh dispatches to the built Rust core without running Bash fallback"

"$rust_core" 'Hyprland:Omarchy' > "$rust_out"
cmp -s "$actual_out" "$rust_out" || fail "desktop-entries.sh dispatches to the built Rust core" "$(diff -u "$rust_out" "$actual_out" || true)"
pass "desktop-entries.sh dispatches to the built Rust core"
cmp -s "$rust_out" "$bash_out" || fail "Rust core and Bash fallback output match byte-for-byte on fixtures" "$(diff -u "$bash_out" "$rust_out" || true)"
pass "Rust core and Bash fallback output match byte-for-byte on fixtures"

# Compare direct Rust core vs Bash fallback on the live system's desktop entries.
if [[ -n $orig_xdg_set ]]; then
  HOME="$orig_home" XDG_DATA_DIRS="$orig_xdg" LC_ALL=C "$rust_core" 'Hyprland:Omarchy' > "$live_rust_out"
  HOME="$orig_home" XDG_DATA_DIRS="$orig_xdg" LC_ALL=C OMARCHY_DESKTOP_ENTRIES_DISABLE_RUST=1 bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy' > "$live_bash_out"
else
  HOME="$orig_home" env -u XDG_DATA_DIRS LC_ALL=C "$rust_core" 'Hyprland:Omarchy' > "$live_rust_out"
  HOME="$orig_home" env -u XDG_DATA_DIRS LC_ALL=C OMARCHY_DESKTOP_ENTRIES_DISABLE_RUST=1 bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy' > "$live_bash_out"
fi
cmp -s "$live_rust_out" "$live_bash_out" || fail "Rust core and Bash fallback output match byte-for-byte on live system" "$(diff -u "$live_bash_out" "$live_rust_out" || true)"
pass "Rust core and Bash fallback output match byte-for-byte on live system"
