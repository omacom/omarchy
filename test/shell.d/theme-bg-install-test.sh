#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export HOME="$work/home" PATH="$work/bin:$ROOT/bin:$PATH"
mkdir -p "$HOME" "$work/bin"

cat >"$work/bin/folio" <<'SH'
#!/bin/bash
echo "$1" >"$HOME/opened"
SH
chmod +x "$work/bin/folio"
mkdir -p "$HOME/.local/state/omarchy/current"
name="$HOME/.local/state/omarchy/current/theme.name"
for theme in missing "" . tokyo/night; do
  if [[ $theme != "missing" ]]; then printf '%s' "$theme" >"$name"; fi
  if omarchy-theme-bg-install 2>"$work/error"; then fail "accepted theme name '$theme'"; fi
  [[ ! -e $HOME/opened && ! -e $HOME/.config/omarchy/backgrounds ]] || fail "created or opened a folder for '$theme'"
done
echo tokyo-night >"$name"
omarchy-theme-bg-install
folder="$HOME/.config/omarchy/backgrounds/tokyo-night"
[[ -d $folder && $(<"$HOME/opened") == "$folder" ]] || fail "open the current theme's folder"
pass "background installation requires a current theme"
