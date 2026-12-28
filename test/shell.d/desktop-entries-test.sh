#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Ensure this checkout's Rust core is present (CI builds it beforehand since the
# test VM has no Cargo; local runs with Cargo build it on demand).
rust_core="$ROOT/cmd/omarchy-desktop-entries/build/omarchy-desktop-entries-core"
if command -v cargo >/dev/null; then
  mkdir -p "$ROOT/cmd/omarchy-desktop-entries/build"
  (cd "$ROOT/cmd/omarchy-desktop-entries" && cargo build --release --locked >/dev/null) ||
    fail "desktop-entries Rust core builds"
  tmp_core="$ROOT/cmd/omarchy-desktop-entries/build/.omarchy-desktop-entries-core.$$"
  cp -f "$ROOT/cmd/omarchy-desktop-entries/target/release/omarchy-desktop-entries-core" "$tmp_core"
  chmod 755 "$tmp_core"
  mv -f "$tmp_core" "$rust_core"
elif [[ ! -x $rust_core ]]; then
  fail "desktop-entries Rust core needs Cargo to build: install it, or build cmd/omarchy-desktop-entries/build/omarchy-desktop-entries-core elsewhere"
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

actual=$(bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy')
hidden=$(awk -F'\t' '$1 == "hidden" { print $2 }' <<<"$actual")
expected=$'user-hidden\nfiles\nnested-deeper-app\nnested-space name\nnot-hyprland\nquote" app\nvendor\nnix'
[[ $hidden == "$expected" ]] || fail "hidden entries changed IDs, directory precedence, or desktop visibility: $hidden"
pass "hidden entries preserve nested IDs, unusual filenames, overrides, and desktop filters"

clicks=$(awk -F'\t' '$1 == "dock-click" { print $2 " " $3 }' <<<"$actual")
[[ $clicks == $'new agent\nworkspace files' ]] || fail "dock click modes ignore X-Omarchy-Dock-Click or its overrides: $clicks"
pass "dock click modes come from X-Omarchy-Dock-Click, with the user's entry winning"

rust_direct=$("$rust_core" 'Hyprland:Omarchy')
bash_fallback=$(OMARCHY_DESKTOP_ENTRIES_DISABLE_RUST=1 bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy')
[[ $actual == "$rust_direct" ]] || fail "desktop-entries.sh dispatches to the built Rust core" "$(diff -u <(printf '%s\n' "$rust_direct") <(printf '%s\n' "$actual") || true)"
[[ $rust_direct == "$bash_fallback" ]] || fail "Rust core and Bash fallback output match byte-for-byte on fixtures" "$(diff -u <(printf '%s\n' "$bash_fallback") <(printf '%s\n' "$rust_direct") || true)"
pass "Rust core and Bash fallback output match byte-for-byte on fixtures"

# Compare direct Rust core vs Bash fallback on the live system's desktop entries.
if [[ -n $orig_xdg_set ]]; then
  live_rust=$(HOME="$orig_home" XDG_DATA_DIRS="$orig_xdg" LC_ALL=C "$rust_core" 'Hyprland:Omarchy')
  live_bash=$(HOME="$orig_home" XDG_DATA_DIRS="$orig_xdg" LC_ALL=C OMARCHY_DESKTOP_ENTRIES_DISABLE_RUST=1 bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy')
else
  live_rust=$(HOME="$orig_home" env -u XDG_DATA_DIRS LC_ALL=C "$rust_core" 'Hyprland:Omarchy')
  live_bash=$(HOME="$orig_home" env -u XDG_DATA_DIRS LC_ALL=C OMARCHY_DESKTOP_ENTRIES_DISABLE_RUST=1 bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy')
fi
[[ $live_rust == "$live_bash" ]] || fail "Rust core and Bash fallback output match byte-for-byte on live system" "$(diff -u <(printf '%s\n' "$live_bash") <(printf '%s\n' "$live_rust") || true)"
pass "Rust core and Bash fallback output match byte-for-byte on live system"
