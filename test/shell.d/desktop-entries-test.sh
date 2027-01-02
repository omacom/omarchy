#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export HOME="$scratch/home" XDG_DATA_DIRS="$scratch/system:$scratch/ven[dor]*" LC_ALL=C
unset XDG_DATA_HOME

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
entry "$scratch/ven[dor]*/applications/override.desktop" 'Name=Second packaged copy'
entry "$HOME/.local/share/applications/user-only.desktop" 'Name=Visible user-only entry'
entry "$HOME/.local/share/applications/user/only.desktop" 'Name=Same ID within the user directory'
entry "$scratch/dotfiles/linked.desktop" 'Name=Visible linked override'
ln -s "$scratch/dotfiles/linked.desktop" "$HOME/.local/share/applications/linked.desktop"
entry "$scratch/system/applications/linked.desktop" 'Name=Packaged linked entry'
entry "$scratch/flatpak-store/org.example.Flatpak.desktop" $'NoDisplay=true\nX-Omarchy-Dock-Click=new'
ln -s "$scratch/flatpak-store/org.example.Flatpak.desktop" "$scratch/system/applications/org.example.Flatpak.desktop"

# A broken export must leave the same ID available in the next applications directory.
ln -s "$scratch/flatpak-store/dangling.desktop" "$scratch/system/applications/dangling.desktop"
entry "$scratch/linked-apps/dangling.desktop" 'Hidden=true'
mkdir -p "$scratch/linked-data"
ln -s "$scratch/linked-apps" "$scratch/linked-data/applications"
ln -s "$HOME/.local/share" "$scratch/user-alias"
XDG_DATA_DIRS="$scratch/user-alias:$XDG_DATA_DIRS:$scratch/linked-data"

actual=$(bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy')
hidden=$(awk -F'\t' '$1 == "hidden" { print $2 }' <<<"$actual")
expected=$'user-hidden\nfiles\nnested-deeper-app\nnested-space name\nnot-hyprland\norg.example.Flatpak\nquote" app\nvendor\ndangling\nnix'
[[ $hidden == "$expected" ]] || fail "hidden entries changed IDs, directory precedence, or desktop visibility: $hidden"
pass "hidden entries preserve nested IDs, unusual filenames, overrides, and desktop filters"

clicks=$(awk -F'\t' '$1 == "dock-click" { print $2 " " $3 }' <<<"$actual")
[[ $clicks == $'new agent\nworkspace files\nnew org.example.Flatpak' ]] || fail "dock click modes ignore X-Omarchy-Dock-Click or its overrides: $clicks"
pass "dock click modes come from X-Omarchy-Dock-Click, with the user's entry winning"

# launcher.hides targets packaged entries; a user entry with the same id
# replaces one and must stay visible, linked in or not, while a user-only
# entry is not reported.
overrides=$(awk -F'\t' '$1 == "override" { print $2 }' <<<"$actual")
[[ $overrides == $'agent\nkde-foo\nlinked\noverride\nuser-hidden' ]] || fail "user entries replacing packaged ones, linked ones included, are not reported once each: $overrides"
pass "user entries that replace packaged ones are reported once, linked ones included, user-only entries are not"

export XDG_DATA_HOME="$scratch/user-data"
entry "$XDG_DATA_HOME/applications/linked.desktop" 'Name=Custom data home override'
actual=$(bash "$ROOT/shell/services/desktop-entries.sh" 'Hyprland:Omarchy')
overrides=$(awk -F'\t' '$1 == "override" { print $2 }' <<<"$actual")
[[ $overrides == "linked" ]] || fail "overrides should come from XDG_DATA_HOME when it is set: $overrides"
pass "overrides follow the active XDG user data directory"
