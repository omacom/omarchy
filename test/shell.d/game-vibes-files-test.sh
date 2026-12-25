#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

work=$(mktemp -d)
trap '/usr/bin/rm -rf "$work"' EXIT
export HOME="$work/home" PATH="$work/bin:$ROOT/bin:$PATH"
mkdir -p "$work/bin" "$HOME"
ln -s /usr/bin/true "$work/bin/omarchy-games-vibes-launch"
repo="$work/demo"
games="$HOME/Games/vibes"
git init -q "$repo"
echo original >"$repo/index.html"
ln -s index.html "$repo/alias.html"
git -C "$repo" add index.html alias.html
git -C "$repo" -c user.name=Test -c user.email=test@example.org commit -qm initial
omarchy-games-vibes-install "$repo"
omarchy-games-vibes-install "$repo" || fail "a clean game can be reinstalled"
[[ ! -L $games/demo/alias.html ]] || fail "a reinstall kept a repository link"
unlink "$games/demo/index.html"
if omarchy-games-vibes-install "$repo"; then
  fail "a reinstall ignored a deleted regular file"
fi
git -C "$games/demo" restore index.html

echo edited >"$games/demo/index.html"
if omarchy-games-vibes-install "$repo"; then
  fail "a reinstall replaced an edited game"
fi
[[ $(<"$games/demo/index.html") == "edited" ]] || fail "a reinstall lost a local edit"
git -C "$games/demo" restore index.html
touch "$games/demo/notes"
if omarchy-games-vibes-install "$repo"; then
  fail "a reinstall replaced a game with untracked files"
fi
[[ -f $games/demo/notes ]] || fail "a reinstall lost untracked notes"
git -C "$games/demo" add notes
git -C "$games/demo" -c user.name=Test -c user.email=test@example.org commit -qm notes
if omarchy-games-vibes-install "$repo"; then
  fail "a reinstall replaced an unpushed commit"
fi
pass "reinstalling a game preserves local work"

git init -q "$games/mine"
echo mine >"$games/mine/index.html"
ln -s index.html "$games/mine/link"
omarchy-games-vibes-update || fail "a game without an upstream should not be pulled"
[[ -L $games/mine/link ]] || fail "an update changed a local game"
pass "updating games leaves local repositories alone"

git clone -q "$repo" "$work/checkout"
ln -s index.html "$work/checkout/link"
ln -s "$work/checkout" "$games/linked"
omarchy-games-vibes-copy linked copy
[[ ! -L $games/copy && -L $games/copy/link ]] || fail "copy the game directory but preserve links inside it"
omarchy-games-vibes-update
[[ -L $games/copy/link && ! -e $games/copy/.git ]] || fail "an update treated the copy as a clone"
echo changed >"$games/copy/index.html"
[[ $(<"$work/checkout/index.html") == "original" && -d $work/checkout/.git ]] || fail "editing a copy changed its source"
pass "a linked game gets an independent copy"

printf '#!/bin/bash\ntouch "$HOME/notified"\n' >"$work/bin/omarchy-notification-send"
chmod +x "$work/bin/omarchy-notification-send"
ln -s /usr/bin/false "$work/bin/rm"
status=0
omarchy-games-vibes-remove mine >"$work/out" || status=$?
unlink "$work/bin/rm"
(( status != 0 )) || fail "a failed game removal returned success"
[[ ! -e $HOME/notified ]] || fail "a failed game removal sent a notification"
! grep -q '^Removed ' "$work/out" || fail "a failed game removal printed a confirmation"
pass "a failed game removal is not announced"
