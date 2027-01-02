#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Themes from themes.omarchy.org, with the site as local files and its themes
# as repos made here.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

site="$tmp/site"
repo="$tmp/repo"
theme="$tmp/home/.config/omarchy/themes/dune"
mkdir -p "$site/themes" "$repo" "$tmp/bin" "$tmp/home"

# Only https repos are taken, so git is told where this one really is.
export HOME="$tmp/home" XDG_CACHE_HOME="$tmp/cache" OMARCHY_PATH="$ROOT" PATH="$tmp/bin:$ROOT/bin:$PATH"
export OMARCHY_THEME_CATALOG_URL="file://$site" OMARCHY_THEME_METRICS_URL="file://$site/metrics.json"
export GIT_CONFIG_GLOBAL="$tmp/gitconfig"
git config --global url."file://$repo".insteadOf "https://example.com/dune"
# As on GitHub, where the listed themes are.
git config --global uploadpack.allowFilter true
git config --global user.name Test
git config --global user.email test@example.com

printf '#!/bin/bash\necho "$1" >>"%s"\n' "$tmp/set" >"$tmp/bin/omarchy-theme-set"
chmod +x "$tmp/bin/omarchy-theme-set"

git -C "$repo" init -q

commit() {
  echo "$1" >"$repo/colors.toml"
  git -C "$repo" add -A
  git -C "$repo" commit -qm "$1"
  git -C "$repo" rev-parse HEAD
}

list() {
  jq -n --arg commit "$1" '{slug: "dune", repo: "https://example.com/dune", $commit}' >"$site/themes/dune.json"
}

# A theme is taken without what isn't part of one, folders with a picture's name included.
mkdir -p "$repo"/{backgrounds,evil.png,bin}
echo run >"$repo/run.sh"
touch "$repo"/{light.mode,LICENSE,btop.theme,chromium.theme,keyboard.rgb,alacritty.toml,hyprland.lua,evil.png/run,bin/tool} "$repo/backgrounds/"{"1 dune.jpg",run}

first=$(commit first)
second=$(commit second)
list "$first"

omarchy-theme-install dune >/dev/null
[[ $(<"$theme/colors.toml") == "first" ]] || fail "a listed theme is installed at the version the site checked"
[[ $(<"$tmp/set") == "dune" ]] || fail "a listed theme is switched to once it is installed"
pass "a listed theme is installed at the version the site checked"

files=$(cd "$theme" && find . -path ./.git -prune -o -type f -print | LC_ALL=C sort)
[[ $files == $'./LICENSE\n./backgrounds/1 dune.jpg\n./btop.theme\n./chromium.theme\n./colors.toml\n./keyboard.rgb\n./light.mode' ]] ||
  fail "a listed theme brings only the files a theme is made of" "$files"
! GIT_NO_LAZY_FETCH=1 git -C "$theme" cat-file -e "$first:run.sh" 2>/dev/null || fail "what isn't part of a theme is never downloaded"
pass "a listed theme brings only the files a theme is made of"

list "$second"
omarchy-theme-update >/dev/null
[[ $(wc -l <"$tmp/set") == 1 ]] || fail "an update leaves the desktop alone when another theme is in use"
mkdir -p "$HOME/.local/state/omarchy/current"
echo dune >"$HOME/.local/state/omarchy/current/theme.name"
git -C "$theme" branch local
omarchy-theme-update >/dev/null
git -C "$theme" branch -d local >/dev/null
[[ $(<"$theme/colors.toml") == "second" ]] || fail "an update moves to the version the site lists now"
[[ $(<"$tmp/set") == $'dune\ndune' ]] || fail "an update applies the theme in use again"
pass "an update moves to the version the site lists now"

list "$(printf '0%.0s' {1..40})"
! omarchy-theme-update >/dev/null 2>&1 || fail "an update that fails says so"
[[ $(<"$theme/colors.toml") == "second" ]] || fail "a failed update keeps the theme that was there"
[[ $(find "${theme%/*}" -mindepth 1 -maxdepth 1 | wc -l) == 1 ]] || fail "a failed update leaves nothing behind"
pass "a failed update keeps the theme that was there"

list "$first"
echo mine >"$theme/colors.toml"
git -C "$theme" commit -qam mine
! omarchy-theme-fetch dune >/dev/null || fail "a theme with commits of the user's own is refused"
[[ $(<"$theme/colors.toml") == "mine" ]] || fail "a theme with commits of the user's own is kept"
git -C "$theme" reset -q --hard "$second"
git -C "$theme" config status.showUntrackedFiles no
echo mine >"$theme/palette.toml"
! omarchy-theme-update >/dev/null || fail "an update refuses untracked files hidden by git status"
[[ $(<"$theme/palette.toml") == "mine" ]] || fail "an update keeps hidden untracked files"
rm "$theme/palette.toml"
git -C "$theme" config --unset status.showUntrackedFiles
echo mine >"$theme/colors.toml"
git -C "$theme" stash push -q
! omarchy-theme-update >/dev/null || fail "an update refuses a theme with stashed changes"
[[ $(git -C "$theme" show stash:colors.toml) == "mine" ]] || fail "an update keeps stashed changes"
git -C "$theme" stash drop -q
git -C "$theme" branch custom
! omarchy-theme-update >/dev/null || fail "an update refuses a theme with a local branch"
git -C "$theme" branch -d custom >/dev/null
echo '*.jpg' >"$theme/.git/info/exclude"
touch "$theme/mine.jpg"
! omarchy-theme-fetch dune >/dev/null || fail "a theme with files of the user's own is refused"
[[ -f $theme/mine.jpg ]] || fail "a theme with files of the user's own is kept"
rm "$theme/mine.jpg"
echo mine >"$theme/colors.toml"
! omarchy-theme-fetch dune >/dev/null || fail "a theme with changes is refused"
[[ $(<"$theme/colors.toml") == "mine" ]] || fail "a theme with changes is kept"
rm -rf "$theme"
mkdir -p "$theme"
! omarchy-theme-fetch dune >/dev/null || fail "a theme of the user's own is refused"
[[ -z $(ls -A "$theme") ]] || fail "a theme of the user's own is kept"
pass "a theme of the user's own is never replaced"

jq -n --arg commit "$first" '{themes: [
  {slug: "dune", name: "Dune", author: {login: "paul"}, mode: "dark", hue: "orange", stars: 1, added_at: "2026-01-01", tags: ["sand"], $commit},
  {slug: "../up", name: "Up", author: {login: "x"}, mode: "dark", hue: "red", stars: 1, added_at: "2026-01-01", tags: [], $commit}
]}' >"$site/catalog.json"
echo '{"themes": {"dune": {"total": 9, "week": 7}}}' >"$site/metrics.json"
[[ $(omarchy-theme-catalog | jq -c 'map([.name, .installs, .recent, .words])') == '[["dune",9,7,"dune dune paul orange sand"]]' ]] ||
  fail "the catalog lists the themes that can be installed" "$(omarchy-theme-catalog)"

echo '<html>Sign in to the Wi-Fi</html>' >"$site/catalog.json"
touch -d '2 hours ago' "$XDG_CACHE_HOME/omarchy/theme-catalog/themes.json"
[[ $(omarchy-theme-catalog 2>/dev/null | jq length) == 1 ]] || fail "the last catalog answers when the site can't"
pass "the last catalog answers when the site can't"

run_node_test <<'JS'
const { visible } = requireFromRoot('shell/plugins/theme-browser/ThemeBrowserModel.js')
const themes = [
  { title: 'Old', mode: 'dark', added: '2026-01-01', stars: 9, recent: 1, words: 'old amber sand' },
  { title: 'New', mode: 'light', added: '2026-03-01', stars: 1, recent: 1, words: 'new teal' },
  { title: 'Hot', mode: 'dark', added: '2026-02-01', stars: 0, recent: 5, words: 'hot amber' }
]
const titles = (...args) => visible(themes, ...args).map(theme => theme.title).join(' ')

assertEqual(titles('', 'all', 'trending'), 'Hot Old New', 'trending is by recent installs, then stars')
assertEqual(titles('', 'all', 'newest'), 'New Hot Old', 'newest is by the day listed')
assertEqual(titles('', 'all', 'stars'), 'Old New Hot', 'stars is by stars')
assertEqual(titles('AMBER sand', 'all', 'trending'), 'Old', 'a search finds every word')
assertEqual(titles('', 'light', 'trending'), 'New', 'a mode leaves out the other')
JS
