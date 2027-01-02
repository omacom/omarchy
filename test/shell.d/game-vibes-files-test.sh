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
git -C "$games/demo" worktree add -q --detach "$work/other"
if omarchy-games-vibes-install "$repo"; then fail "reinstall replaced a linked worktree's repository"; fi
git -C "$work/other" status --short || fail "reinstall broke a linked worktree"
git -C "$games/demo" worktree remove "$work/other"
omarchy-games-vibes-install "$repo" || fail "reinstall after removing a linked worktree"
pass "reinstall preserves linked worktrees"

git -C "$games/demo" config pull.rebase true
git -C "$games/demo" config remote.origin.fetch "+refs/heads/*:refs/remotes/origin/*"
branch=$(git -C "$repo" branch --show-current)
git -C "$repo" branch -m renamed
if omarchy-games-vibes-update; then fail "retry accepted a missing upstream branch"; fi
git -C "$repo" branch -m "$branch"
pass "updates fail when the tracked branch disappears"
echo save.json >>"$games/demo/.git/info/exclude"
echo local >"$games/demo/save.json"
echo update >"$repo/news"
git -C "$repo" add news
git -C "$repo" -c user.name=Test -c user.email=test@example.org commit -qm update
omarchy-games-vibes-update || fail "a stripped link blocked an update with pull.rebase enabled"
[[ -f $games/demo/news && ! -L $games/demo/alias.html ]] || fail "the update should arrive without links"
[[ $(<"$games/demo/save.json") == "local" ]] || fail "an unrelated update changed an ignored save"
echo shipped >"$repo/save.json"
git -C "$repo" add save.json
git -C "$repo" -c user.name=Test -c user.email=test@example.org commit -qm save
before=$(git -C "$games/demo" rev-parse HEAD)
result=0
omarchy-games-vibes-update || result=$?
[[ $(<"$games/demo/save.json") == "local" ]] || fail "the retry overwrote an ignored save"
(( result != 0 )) || fail "the retry accepted a collision with an ignored save"
[[ $(git -C "$games/demo" rev-parse HEAD) == "$before" ]] || fail "the retry advanced past a save collision"
mv "$games/demo/save.json" "$work/saved"
omarchy-games-vibes-update || fail "the update should succeed after moving the save aside"
[[ $(<"$games/demo/save.json") == "shipped" ]] || fail "the incoming file was not installed"
pass "retrying a game update protects ignored saves"

echo edited >"$games/demo/index.html"
if omarchy-games-vibes-update; then fail "a local edit bypassed the rebase check"; fi
[[ $(<"$games/demo/index.html") == "edited" ]] || fail "an update changed a local edit"
git -C "$games/demo" restore index.html
pass "a game can fast-forward when only stripped links are missing"

# Diverging clones still need the configured pull strategy. Exercise both
# merge and rebase with the installer's missing link, and an ordinary rebase.
export GIT_AUTHOR_NAME=Test GIT_AUTHOR_EMAIL=test@example.org
export GIT_COMMITTER_NAME=Test GIT_COMMITTER_EMAIL=test@example.org
for mode in merge autostash plain; do
  source_game="$work/$mode"
  game="$games/$mode"
  git init -q "$source_game"
  echo original >"$source_game/index.html"
  if [[ $mode != "plain" ]]; then ln -s index.html "$source_game/link"; fi
  git -C "$source_game" add .
  git -C "$source_game" commit -qm initial
  omarchy-games-vibes-install "$source_game"
  if [[ $mode == "merge" ]]; then
    git -C "$game" config pull.rebase false
  else
    git -C "$game" config pull.rebase true
    if [[ $mode == "autostash" ]]; then git -C "$game" config rebase.autoStash true; fi
  fi
  echo save.json >>"$game/.git/info/exclude"
  echo personal >"$game/save.json"
  echo local >"$game/local"
  git -C "$game" add local
  git -C "$game" commit -qm local
  echo upstream >"$source_game/upstream"
  git -C "$source_game" add upstream
  git -C "$source_game" commit -qm upstream
  omarchy-games-vibes-update || fail "update a divergent game with $mode"
  [[ -f $game/local && -f $game/upstream && ! -L $game/link ]] || fail "keep both changes without links with $mode"
done
pass "game updates honor merge and rebase settings"

# The plain clone has no stripped links, so the first pull can succeed.
before=$(git -C "$games/plain" rev-parse HEAD)
echo shipped >"$work/plain/save.json"
git -C "$work/plain" add save.json
git -C "$work/plain" commit -qm save
result=0
omarchy-games-vibes-update || result=$?
[[ $(<"$games/plain/save.json") == "personal" ]] || fail "the initial pull overwrote an ignored save"
(( result != 0 )) || fail "the initial pull accepted a save collision"
[[ $(git -C "$games/plain" rev-parse HEAD) == "$before" ]] || fail "the initial pull advanced past a collision"
mv "$games/plain/save.json" "$work/personal"
omarchy-games-vibes-update || fail "the initial pull should recover after moving the save"
pass "the initial pull protects ignored saves"

# Git needs the tracking reflog to skip the old upstream commit on rebase.
echo unrelated >>"$games/plain/.git/info/exclude"
echo personal >"$games/plain/unrelated"
echo amended >"$work/plain/save.json"
git -C "$work/plain" commit -qam amended --amend
cat >"$work/bin/count-fetch" <<'SH'
#!/bin/bash
echo fetch >>"$HOME/fetches"
exec git-upload-pack "$@"
SH
chmod +x "$work/bin/count-fetch"
git -C "$games/plain" config remote.origin.uploadpack count-fetch
omarchy-games-vibes-update || fail "rebase replayed a replaced upstream commit"
[[ $(<"$games/plain/save.json") == "amended" && -f $games/plain/local ]] || fail "rebase lost changes"
git -C "$games/plain" config --unset remote.origin.uploadpack
[[ $(<"$HOME/fetches") == "fetch" ]] || fail "pulled an unchecked second upstream revision"
[[ $(git -C "$games/plain" branch --list 'omarchy-vibes-*') == "" ]] || fail "update left a temporary branch"
pass "updates follow an amended upstream without replaying the old tip"

# A rebase can write a path neither tip tracks while replaying local commits.
echo example >"$games/plain/progress"
git -C "$games/plain" add progress
git -C "$games/plain" commit -qm example
git -C "$games/plain" rm -q progress
git -C "$games/plain" commit -qm remove
echo progress >>"$games/plain/.git/info/exclude"
echo player >"$games/plain/progress"
echo next >>"$work/plain/index.html"
git -C "$work/plain" commit -qam next
if omarchy-games-vibes-update; then fail "rebase accepted a local save collision"; fi
[[ $(<"$games/plain/progress") == "player" ]] || fail "rebase lost an ignored save"
mv "$games/plain/progress" "$work/progress"
omarchy-games-vibes-update || fail "rebase after moving the save"
pass "replaying local commits preserves ignored saves"

echo nested/ >>"$games/plain/.git/info/exclude"
git init -q "$games/plain/nested"
echo personal >"$games/plain/nested/save"
mkdir "$work/plain/nested"
echo shipped >"$work/plain/nested/save"
git -C "$work/plain" add nested/save
git -C "$work/plain" commit -qm nested
if omarchy-games-vibes-update; then fail "update accepted a collision in an ignored repository"; fi
[[ $(<"$games/plain/nested/save") == "personal" ]] || fail "update overwrote an ignored repository"
mv "$games/plain/nested" "$work/nested"
pass "updates preserve ignored nested repositories"

mkdir "$games/plain/scores"
echo scores/ >>"$games/plain/.git/info/exclude"
echo player >"$games/plain/scores/best"
echo shipped >"$work/plain/scores"
git -C "$work/plain" add scores
git -C "$work/plain" commit -qm scores
if omarchy-games-vibes-update; then fail "update replaced an ignored directory"; fi
[[ $(<"$games/plain/scores/best") == "player" ]] || fail "update lost a nested save"
mv "$games/plain/scores" "$work/scores"
pass "an incoming file cannot replace a directory of saves"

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
