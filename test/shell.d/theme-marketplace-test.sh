#!/bin/bash

set -euo pipefail

# Installing a listed theme pins it to the commit the marketplace validated, and
# everything downstream -- updating it, listing it, browsing past it -- depends
# on that pin and on the marker left beside it. Exercised against a catalog
# served over file:// and repositories created here, with theme staging and the
# shell stubbed, so the clone, the checkout and the marker are the real ones.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/theme-catalog-helpers.sh"

marketplace_setup

# --- installing a listed theme ---------------------------------------------

omarchy-theme-install alpha >/dev/null
assert_contains "installing a listed theme applies it" "$(marketplace_calls)" "theme-set alpha"
assert_equal "the working tree is the validated commit" \
  "$(git -C "$MARKETPLACE_THEMES/alpha" rev-parse HEAD)" "${MARKETPLACE_COMMITS[alpha]}"
assert_equal "the marker records the commit" \
  "$(jq -r .commit "$MARKETPLACE_THEMES/alpha/.git/omarchy-marketplace")" "${MARKETPLACE_COMMITS[alpha]}"
assert_equal "the marker records the listed name" \
  "$(jq -r .name "$MARKETPLACE_THEMES/alpha/.git/omarchy-marketplace")" "alpha"

# The marker lives in the clone's .git, so it never reads as a change to the
# repository, and no repository can ship one of its own.
assert_equal "the marker does not dirty the clone" \
  "$(git -C "$MARKETPLACE_THEMES/alpha" status --porcelain)" ""

# omarchy-theme-set copies "$source"/* into the staged theme, which never
# matches a dotfile. If that ever changed, the marker would land in the live
# theme directory and from there into every theme's staged contents.
assert_equal "the marker is not something theme staging would copy" \
  "$(compgen -G "$MARKETPLACE_THEMES/alpha/*" | grep -c 'marketplace' || true)" "0"

# A swap that fails and cannot be undone keeps the old copy rather than cleaning
# it away with the staging folder. Every move onto the theme's own path fails
# here, so both the new copy and the rollback are refused.
mkdir -p "$MARKETPLACE_TMP/no-mv"
cat >"$MARKETPLACE_TMP/no-mv/mv" <<STUB
#!/bin/bash
[[ \${!#} == "$MARKETPLACE_THEMES/alpha" ]] && exit 1
exec /usr/bin/mv "\$@"
STUB
chmod +x "$MARKETPLACE_TMP/no-mv/mv"
output=$(PATH="$MARKETPLACE_TMP/no-mv:$PATH" omarchy-theme-install alpha 2>&1 || true)
assert_contains "a failed rollback says where the old copy is" "$output" "is kept at"
kept=$(compgen -G "$MARKETPLACE_THEMES/.alpha.*/previous")
[[ -f $kept/.git/omarchy-marketplace ]] || fail "a failed rollback keeps the old copy"
pass "a failed rollback keeps the old copy"
mv "$kept" "$MARKETPLACE_THEMES/alpha"
rm -rf "${kept%/previous}"

# --- only the files Omarchy reads are cloned --------------------------------

# A theme repo may carry a gallery, notes beside its wallpapers, or a file that
# runs code. None of it has to be downloaded to apply the theme's colors.
assert_equal "the files Omarchy reads are checked out" \
  "$(cd "$MARKETPLACE_THEMES/alpha" && printf '%s ' colors.toml preview.png backgrounds/one.jpg backgrounds/intros/one.mp4 backgrounds/loops/one.mp4 | xargs -n1 test -f && echo present)" "present"

# shell.lock.toml is a color file Omarchy generates from colors.toml, so a
# listed theme's own copy is left in its repo like the rest. So are the unlock
# images and icons.theme, which Omarchy no longer reads.
for unread in docs/screenshot.png backgrounds/notes.txt neovim.lua shell.lock.toml unlock.png preview-unlock.png icons.theme; do
  [[ ! -e $MARKETPLACE_THEMES/alpha/$unread ]] ||
    fail "a theme repo's $unread is not checked out"
done
pass "what Omarchy never reads is left in the repo"

# The patterns are the clone's, so they survive into updates rather than being
# a one-off filter applied at install time.
assert_equal "the checkout stays restricted afterwards" \
  "$(git -C "$MARKETPLACE_THEMES/alpha" config core.sparseCheckout)" "true"

# Every color file Omarchy generates comes from colors.toml, so a listed
# theme's own copy is never checked out: the colors are always the palette's.
# Derived from the templates so a new one upstream is covered without a change
# here.
patterns=$(omarchy-theme-files | sed 's|^/||' | grep -v '^!')

shipped=()
for tpl in "$ROOT"/default/themed/*.tpl; do
  generated=$(basename "$tpl" .tpl)

  while IFS= read -r pattern; do
    # shellcheck disable=SC2053
    if [[ $generated == $pattern ]]; then
      shipped+=("$generated")
      break
    fi
  done <<<"$patterns"
done

# alacritty.toml is the one exception: checked out only so a theme without a
# colors.toml has a palette to derive, and never staged.
shipped=("${shipped[@]/alacritty.toml/}")
[[ -z ${shipped[*]// /} ]] ||
  fail "no color file Omarchy generates is taken from a listed theme" \
    "THEME_FILES still checks out: ${shipped[*]}"
pass "no color file Omarchy generates is taken from a listed theme"



# --- a listed name that is not what the repo derives to ------------------

# The catalog lists this one as "delta"; its repo is omarchy-dlt-theme. The
# registry assigns the name and keeps it unique, so that is the directory, and
# the name omarchy-theme-set and every picker after it address it by.
marketplace_reset_calls
omarchy-theme-install delta >/dev/null 2>&1
[[ -d $MARKETPLACE_THEMES/delta ]] || fail "the directory is the listed name"
pass "the directory is the listed name"
[[ ! -e $MARKETPLACE_THEMES/dlt ]] || fail "nothing is installed under the name the repo derives to"
pass "nothing is installed under the name the repo derives to"
assert_contains "the listed name is applied" "$(marketplace_calls)" "theme-set delta"
assert_equal "the marker keeps the listed name" \
  "$(jq -r .name "$MARKETPLACE_THEMES/delta/.git/omarchy-marketplace")" "delta"

# --- refusals ---------------------------------------------------------------

if omarchy-theme-install not-a-theme >/dev/null 2>&1; then
  fail "an unlisted name is refused"
fi
assert_contains "an unlisted name says where to look" \
  "$(omarchy-theme-install not-a-theme 2>&1 || true)" "omarchy theme browse"

# Only a full commit id pins anything: a branch name would install its tip and
# call that validated.
jq '.slug = "beta" | .commit = "master"' "$MARKETPLACE_CDN/v1/themes/beta.json" >"$MARKETPLACE_TMP/beta.json"
cp "$MARKETPLACE_CDN/v1/themes/beta.json" "$MARKETPLACE_TMP/beta.good.json"
mv "$MARKETPLACE_TMP/beta.json" "$MARKETPLACE_CDN/v1/themes/beta.json"
jq '.themes |= map(if .slug == "beta" then .commit = "master" else . end)' \
  "$MARKETPLACE_CDN/v1/catalog.json" >"$MARKETPLACE_TMP/catalog.json" &&
  mv "$MARKETPLACE_TMP/catalog.json" "$MARKETPLACE_CDN/v1/catalog.json"
marketplace_forget_catalog
if omarchy-theme-install beta >/dev/null 2>&1; then
  fail "a listing that names no commit is refused"
fi
[[ ! -e $MARKETPLACE_THEMES/beta ]] || fail "and nothing is installed for it"
pass "a listing that names no commit is refused"
mv "$MARKETPLACE_TMP/beta.good.json" "$MARKETPLACE_CDN/v1/themes/beta.json"
marketplace_write_catalog
marketplace_forget_catalog

# A symlink in the themes directory is someone's own working copy. Installing
# over it would unlink their work without asking.
ln -s "$MARKETPLACE_TMP" "$MARKETPLACE_THEMES/gamma"
if omarchy-theme-install gamma >/dev/null 2>&1; then
  fail "installing over a symlinked theme is refused"
fi
[[ -L $MARKETPLACE_THEMES/gamma ]] || fail "the symlinked theme is left alone"
pass "installing over a symlinked theme is refused"
rm -f "$MARKETPLACE_THEMES/gamma"

# So is a folder the marketplace did not put there: a clone of the author's own
# repo, say, with work in it that a reinstall would throw away.
mkdir -p "$MARKETPLACE_THEMES/gamma"
printf 'mine\n' >"$MARKETPLACE_THEMES/gamma/colors.toml"
if omarchy-theme-install gamma >/dev/null 2>&1; then
  fail "installing over the user's own copy of a theme is refused"
fi
assert_equal "the user's own copy is left as it was" \
  "$(cat "$MARKETPLACE_THEMES/gamma/colors.toml")" "mine"
rm -rf "$MARKETPLACE_THEMES/gamma"

# A repo that no longer carries the validated commit cannot be installed as if
# it did: following its branch instead would install code nobody checked.
missing=$(jq --arg c "0000000000000000000000000000000000000000" \
  '.themes |= map(if .slug == "gamma" then .commit = $c else . end)' \
  "$MARKETPLACE_CDN/v1/catalog.json")
printf '%s' "$missing" >"$MARKETPLACE_CDN/v1/catalog.json"
marketplace_publish_entries
marketplace_forget_catalog
output=$(omarchy-theme-install gamma 2>&1 || true)
assert_contains "a missing validated commit refuses the install" "$output" "no longer has the commit"
[[ ! -e $MARKETPLACE_THEMES/gamma ]] || fail "a refused install leaves nothing behind"
pass "a refused install leaves nothing behind"
marketplace_write_catalog
marketplace_forget_catalog

# --- an install asks the registry for the theme directly --------------------

# The cached catalog can be six hours old. An install asks for the theme's own
# file instead, so it gets the commit validated most recently: here the
# registry has moved beta back to its first commit since the catalog was cached.
omarchy-theme-catalog >/dev/null
older=$(git -C "${MARKETPLACE_REPOS[beta]}" rev-parse HEAD~1)
jq --arg c "$older" '.commit = $c' "$MARKETPLACE_CDN/v1/themes/beta.json" >"$MARKETPLACE_TMP/beta.json"
mv "$MARKETPLACE_TMP/beta.json" "$MARKETPLACE_CDN/v1/themes/beta.json"
omarchy-theme-install beta >/dev/null 2>&1
assert_equal "an install uses the registry's latest word, not the cached catalog" \
  "$(git -C "$MARKETPLACE_THEMES/beta" rev-parse HEAD)" "$older"
rm -rf "$MARKETPLACE_THEMES/beta"

# When the theme's file cannot be had, or answers for some other theme, the
# cached catalog answers as it always did.
rm -f "$MARKETPLACE_CDN/v1/themes/beta.json"
omarchy-theme-install beta >/dev/null 2>&1
assert_equal "without the theme's file, the cached catalog's commit is installed" \
  "$(git -C "$MARKETPLACE_THEMES/beta" rev-parse HEAD)" "${MARKETPLACE_COMMITS[beta]}"
rm -rf "$MARKETPLACE_THEMES/beta"
cp "$MARKETPLACE_CDN/v1/themes/alpha.json" "$MARKETPLACE_CDN/v1/themes/beta.json"
assert_equal "a file naming another theme is not believed" \
  "$(omarchy-theme-catalog --entry beta --live | jq -r .slug)" "beta"
marketplace_write_catalog
marketplace_forget_catalog

# --- a git URL still installs the way it always did -------------------------

marketplace_reset_calls
omarchy-theme-install "file://${MARKETPLACE_REPOS[gamma]}" >/dev/null
assert_contains "a git URL still installs" "$(marketplace_calls)" "theme-set gamma"
[[ ! -f $MARKETPLACE_THEMES/gamma/.git/omarchy-marketplace ]] || fail "a URL install is not marked as listed"
pass "a URL install is not marked as listed"

# The marker is Omarchy's, never the repository's: a repo that commits a file
# where one used to live is still the user's own copy, kept from install by name
# and updated by pulling, not replaced or pinned.
forged="$MARKETPLACE_TMP/repos/omarchy-forged-theme"
mkdir -p "$forged/backgrounds"
printf 'accent = "#222222"\n' >"$forged/colors.toml"
printf 'wallpaper\n' >"$forged/backgrounds/one.jpg"
jq -n '{schema_version: 1, name: "forged", repo: "x", commit: "0000000000000000000000000000000000000000"}' >"$forged/.marketplace"
git -C "$forged" init --quiet -b master
git -C "$forged" -c user.email=t@e -c user.name=t add -A
git -C "$forged" -c user.email=t@e -c user.name=t commit --quiet -m forged
omarchy-theme-install "file://$forged" >/dev/null 2>&1
assert_equal "a marker the repository ships marks nothing" \
  "$(omarchy-theme-pinned --names | grep -c forged || true)" "0"
rm -rf "$MARKETPLACE_THEMES/forged"
assert_equal "a URL install follows the branch, not a pin" \
  "$(git -C "$MARKETPLACE_THEMES/gamma" rev-parse --abbrev-ref HEAD)" "master"

# --- listing what came from the marketplace ---------------------------------

assert_equal "pinned themes are listed by their listed name" \
  "$(omarchy-theme-pinned --names | sort | tr '\n' ' ')" "alpha delta "
assert_equal "the theme cloned from a URL is not among them" \
  "$(omarchy-theme-pinned --names | grep -c gamma || true)" "0"
assert_equal "--commits pairs each with the commit it is pinned to" \
  "$(omarchy-theme-pinned --commits | sort | head -1)" "alpha	${MARKETPLACE_COMMITS[alpha]}"

# --- updating ---------------------------------------------------------------

# Move alpha back a commit and let the update walk it forward, which is the
# whole point of the pin: it tracks validated commits, not a branch.
older=$(git -C "${MARKETPLACE_REPOS[alpha]}" rev-parse HEAD~1)
git -C "$MARKETPLACE_THEMES/alpha" checkout --quiet --detach "$older"
jq --arg c "$older" '.commit = $c' "$MARKETPLACE_THEMES/alpha/.git/omarchy-marketplace" >"$MARKETPLACE_TMP/m"
mv "$MARKETPLACE_TMP/m" "$MARKETPLACE_THEMES/alpha/.git/omarchy-marketplace"
printf 'alpha' >"$HOME/.local/state/omarchy/current/theme.name"

marketplace_reset_calls
output=$(omarchy-theme-update 2>&1)
assert_contains "an outdated pin moves forward" "$output" "${older:0:12} -> ${MARKETPLACE_COMMITS[alpha]:0:12}"
assert_equal "the working tree moved with it" \
  "$(git -C "$MARKETPLACE_THEMES/alpha" rev-parse HEAD)" "${MARKETPLACE_COMMITS[alpha]}"
assert_equal "the marker moved with it" \
  "$(jq -r .commit "$MARKETPLACE_THEMES/alpha/.git/omarchy-marketplace")" "${MARKETPLACE_COMMITS[alpha]}"
assert_contains "the applied theme is staged again" "$(marketplace_calls)" "theme-set alpha"

# A pin that is already current is left alone, and saying so beats silence.
marketplace_reset_calls
output=$(omarchy-theme-update 2>&1)
assert_contains "a current pin reports itself" "$output" "already at the validated commit"
assert_equal "and nothing is staged again" "$(marketplace_calls)" ""

# One theme by the name it is listed under, as the browser's Update button asks.
output=$(omarchy-theme-update delta 2>&1)
assert_contains "a theme can be updated by its listed name" "$output" "Updating: delta"
[[ $output != *"Updating: alpha"* && $output != *"Updating: gamma"* ]] || fail "and only that theme is touched"
pass "and only that theme is touched"
if omarchy-theme-update gamma >/dev/null 2>&1; then
  fail "a theme not from the marketplace cannot be updated by name"
fi
pass "a theme not from the marketplace cannot be updated by name"

# The cached catalog can lag the registry, and an install takes the live entry:
# a cache older than the installed commit must not read as a step back.
# Installs and updates no longer write that cache, so it is fetched here and
# then made stale; a setup that fails stops the test rather than passing it.
stale_cache="$XDG_CACHE_HOME/omarchy/theme-catalog/catalog.json"
omarchy-theme-catalog --full >/dev/null || fail "the full catalog could not be cached"
jq --arg c "$older" '.themes |= map(if .slug == "alpha" then .commit = $c else . end)' \
  "$stale_cache" >"$MARKETPLACE_TMP/stale" || fail "the cached catalog could not be made stale"
mv "$MARKETPLACE_TMP/stale" "$stale_cache"
assert_equal "the cached catalog lists the older commit" \
  "$(jq -r '.themes[] | select(.slug == "alpha") | .commit' "$stale_cache")" "$older"
omarchy-theme-update >/dev/null 2>&1
assert_equal "a stale cached catalog does not move a theme back" \
  "$(git -C "$MARKETPLACE_THEMES/alpha" rev-parse HEAD)" "${MARKETPLACE_COMMITS[alpha]}"

# Without the theme's own file the registry does not answer and update reads
# that same stale cache, as it does offline; the older commit is already in the
# clone's history.
mv "$MARKETPLACE_CDN/v1/themes/alpha.json" "$MARKETPLACE_TMP/alpha.json"
output=$(omarchy-theme-update alpha 2>&1)
assert_equal "nor does it when the registry cannot be asked" \
  "$(git -C "$MARKETPLACE_THEMES/alpha" rev-parse HEAD)" "${MARKETPLACE_COMMITS[alpha]}"
assert_contains "and it says why it stayed" "$output" "left at ${MARKETPLACE_COMMITS[alpha]:0:12}"
assert_equal "the marker still records the newer commit" \
  "$(jq -r .commit "$MARKETPLACE_THEMES/alpha/.git/omarchy-marketplace")" "${MARKETPLACE_COMMITS[alpha]}"
mv "$MARKETPLACE_TMP/alpha.json" "$MARKETPLACE_CDN/v1/themes/alpha.json"
marketplace_forget_catalog

# The registry itself may move a theme back, as when it withdraws a commit that
# turned out broken; only the cache is held to moving forward.
cp "$MARKETPLACE_CDN/v1/themes/alpha.json" "$MARKETPLACE_TMP/alpha.current.json"
jq --arg c "$older" '.commit = $c' "$MARKETPLACE_TMP/alpha.current.json" >"$MARKETPLACE_CDN/v1/themes/alpha.json"
omarchy-theme-update alpha >/dev/null 2>&1
assert_equal "the registry can move a theme back" \
  "$(git -C "$MARKETPLACE_THEMES/alpha" rev-parse HEAD)" "$older"

# A listing whose commit is not a commit id moves nothing. The registry's own
# entry is refused for it and the cached catalog stands in, so both say it.
jq '.commit = "master"' "$MARKETPLACE_TMP/alpha.current.json" >"$MARKETPLACE_CDN/v1/themes/alpha.json"
jq '.themes |= map(if .slug == "alpha" then .commit = "master" else . end)' \
  "$MARKETPLACE_CDN/v1/catalog.json" >"$MARKETPLACE_TMP/catalog.json" &&
  mv "$MARKETPLACE_TMP/catalog.json" "$MARKETPLACE_CDN/v1/catalog.json"
marketplace_forget_catalog
output=$(omarchy-theme-update alpha 2>&1 || true)
assert_contains "an update refuses a listing that names no commit" "$output" "not a commit"
assert_equal "and leaves the theme where it was" \
  "$(git -C "$MARKETPLACE_THEMES/alpha" rev-parse HEAD)" "$older"

# With the registry silent, the cache may still move a theme forward: what it
# lists descends from what is installed. The theme's own file goes after the
# catalog is written, since writing it publishes every theme's file again.
marketplace_write_catalog
rm -f "$MARKETPLACE_CDN/v1/themes/alpha.json"
marketplace_forget_catalog
omarchy-theme-update alpha >/dev/null 2>&1
assert_equal "with the registry silent, the cache still moves a theme forward" \
  "$(git -C "$MARKETPLACE_THEMES/alpha" rev-parse HEAD)" "${MARKETPLACE_COMMITS[alpha]}"
mv "$MARKETPLACE_TMP/alpha.current.json" "$MARKETPLACE_CDN/v1/themes/alpha.json"
marketplace_forget_catalog

# An artist's description is printed to the terminal, so nothing in it may
# drive the terminal or turn a line around.
jq '.themes |= map(if .slug == "alpha" then .description = "Calm\u001b]52;c;ZXZpbA==\u0007 \u202eevil" else . end)' \
  "$MARKETPLACE_CDN/v1/catalog.json" >"$MARKETPLACE_TMP/catalog.json" &&
  mv "$MARKETPLACE_TMP/catalog.json" "$MARKETPLACE_CDN/v1/catalog.json"
marketplace_forget_catalog
info=$(omarchy-theme-info alpha 2>&1 || true)
assert_contains "the description is still printed" "$info" "Calm"
[[ $info != *$'\e]52'* && $info != *$'\xe2\x80\xae'* ]] ||
  fail "control and direction characters in catalog text are not printed"
pass "control and direction characters in catalog text are not printed"
marketplace_write_catalog
marketplace_forget_catalog

# A theme on its validated commit still takes the current file list, so an
# Omarchy upgrade that tightens it reaches themes whose artist has not pushed
# since. Loosening the clone's own list stands in for the older Omarchy.
{ omarchy-theme-files; printf '/docs/\n'; } |
  git -C "$MARKETPLACE_THEMES/alpha" sparse-checkout set --no-cone --stdin
[[ -f $MARKETPLACE_THEMES/alpha/docs/screenshot.png ]] || fail "the looser list checks out docs/"
marketplace_reset_calls
output=$(omarchy-theme-update 2>&1)
[[ ! -e $MARKETPLACE_THEMES/alpha/docs ]] ||
  fail "an unchanged commit takes the current file list"
pass "an unchanged commit takes the current file list"
assert_contains "and the theme in use is staged again" "$(marketplace_calls)" "theme-set alpha"

# A catalog that cannot be read is not a theme that was delisted; saying the one
# when it is the other would send someone looking for a theme that is still
# there.
marketplace_forget_catalog
output=$(OMARCHY_THEME_CATALOG_URL="file://$MARKETPLACE_TMP/gone" omarchy-theme-update 2>&1 || true)
assert_contains "an unreadable catalog is not a delisting" "$output" "could not read the marketplace"
marketplace_forget_catalog

# A theme that is genuinely no longer listed is left where it is, and said so.
delisted=$(jq '.themes |= map(select(.slug != "alpha"))' "$MARKETPLACE_CDN/v1/catalog.json")
printf '%s' "$delisted" >"$MARKETPLACE_CDN/v1/catalog.json"
# The registry takes a delisted theme's own entry down with it.
marketplace_publish_entries
assert_contains "a delisted theme is left alone" "$(omarchy-theme-update 2>&1)" "no longer listed"
marketplace_write_catalog
marketplace_forget_catalog

# A theme the user cloned themselves is still pulled, not pinned.
assert_contains "an unpinned theme still pulls" "$(omarchy-theme-update 2>&1)" "Updating: gamma"

# The browser's Update all moves the marketplace's themes and must not pull the
# user's own; it reads the exit status, so one that could not move has to show.
output=$(omarchy-theme-update --marketplace 2>&1)
assert_contains "--marketplace updates what the marketplace installed" "$output" "Updating: alpha"
[[ $output != *"Updating: gamma"* ]] || fail "--marketplace leaves the user's own clone alone" "$output"
pass "--marketplace leaves the user's own clone alone"
marketplace_forget_catalog
if OMARCHY_THEME_CATALOG_URL="file://$MARKETPLACE_TMP/gone" omarchy-theme-update --marketplace >/dev/null 2>&1; then
  fail "--marketplace fails when a theme could not be checked"
fi
pass "--marketplace fails when a theme could not be checked"
marketplace_forget_catalog

# --- a listed repo built to get past the allowlist --------------------------

# The allowlist is for themes the marketplace listed: a stranger's repository
# the user picked off a wall of previews. Sparse-checkout patterns are gitignore
# patterns, so one naming a file also matches a directory of that name, and a
# symlink wearing an allowed name is checked out like any other entry.
hostile=$(marketplace_make_hostile_repo)

list_hostile() {
  local commit
  local name

  commit=$(git -C "$hostile" rev-parse HEAD)
  for name in catalog.json catalog.min.json; do
    jq --arg repo "file://$hostile" --arg commit "$commit" \
      '.themes |= map(select(.slug != "hostile"))
      | .themes += [{slug: "hostile", name: "Hostile", repo: $repo, commit: $commit,
        mode: "dark", hue: "gray", author: "nobody", featured: false,
        thumb: "unused/480.webp", colors: {}, warnings: [], ignored_on_install: []}]' \
      "$MARKETPLACE_CDN/v1/$name" >"$MARKETPLACE_TMP/listed" &&
      mv "$MARKETPLACE_TMP/listed" "$MARKETPLACE_CDN/v1/$name"
  done
  marketplace_publish_entries
  marketplace_forget_catalog
}

list_hostile
omarchy-theme-install hostile >/dev/null 2>&1

for smuggled in colors.toml/evil.sh colors.toml/run.lua README.md/evil.sh \
  backgrounds/nested/evil.sh backgrounds/intros/evil.sh backgrounds/intros/deeper/real.mp4 install.sh \
  backgrounds/a.jpg/payload.sh backgrounds/intros/x.mp4/payload.sh backgrounds/loops/y.mp4/payload.sh; do
  [[ ! -e $MARKETPLACE_THEMES/hostile/$smuggled ]] ||
    fail "a listed repo cannot smuggle $smuggled past the allowlist"
done
pass "nothing a listed repo smuggles is written to disk"

assert_equal "what the theme legitimately ships is kept" \
  "$(find "$MARKETPLACE_THEMES/hostile" -path '*/.git' -prune -o \
    -type f -print |
    sed "s|$MARKETPLACE_THEMES/hostile/||" | sort | tr '\n' ' ')" "backgrounds/real.jpg "

# Nothing was deleted out of the working tree to achieve that -- git was told
# not to write it. A clone left dirty could never be updated again.
assert_equal "the clone is left clean enough to update" \
  "$(git -C "$MARKETPLACE_THEMES/hostile" status --porcelain)" ""

# A symlink cannot be excluded by a gitignore pattern, so one wearing an allowed
# name is checked out. It stops at omarchy-theme-set, which stages no symlink
# from a repo -- see theme-staging-test.sh.
[[ -L $MARKETPLACE_THEMES/hostile/preview.png ]] ||
  fail "the symlink case is still the one theme staging has to catch"
pass "the symlink case is left to theme staging, which refuses it"

# A later commit can carry what the first did not, so the allowlist has to hold
# as a listed theme moves rather than only at install time.
printf 'payload\n' >"$hostile/postinstall.sh"
printf 'payload\n' >"$hostile/colors.toml/later.lua"
git -C "$hostile" -c user.email=t@e -c user.name=t add -A
git -C "$hostile" -c user.email=t@e -c user.name=t commit --quiet -m "smuggle later"
list_hostile

output=$(omarchy-theme-update 2>&1)
assert_contains "a theme with smuggled files can still be updated" "$output" "Updating: hostile"
assert_equal "and it moved to the new commit" \
  "$(git -C "$MARKETPLACE_THEMES/hostile" rev-parse HEAD)" \
  "$(git -C "$hostile" rev-parse HEAD)"

for smuggled in postinstall.sh colors.toml/later.lua; do
  [[ ! -e $MARKETPLACE_THEMES/hostile/$smuggled ]] ||
    fail "an update cannot bring in $smuggled"
done
pass "what a later commit adds is held to the same list"

# The same repo installed from a URL is the user naming it themselves, and
# clones whole. omarchy-theme-set is what decides what may be staged out of it.
omarchy-theme-install "file://$hostile" >/dev/null 2>&1
[[ -f $MARKETPLACE_THEMES/hostile/install.sh ]] ||
  fail "a URL install clones the repository whole"
assert_equal "a URL install is not put under the allowlist" \
  "$(git -C "$MARKETPLACE_THEMES/hostile" config core.sparseCheckout)" ""

rm -rf "$MARKETPLACE_THEMES/hostile"
marketplace_write_catalog
marketplace_forget_catalog

# A theme the user cloned into the themes directory by hand is theirs, and an
# update must not start deleting out of it. sparse-checkout is what tells a
# clone omarchy-theme-install made from one the user made.
mkdir -p "$MARKETPLACE_THEMES/mine"
git -C "$MARKETPLACE_THEMES/mine" init --quiet -b master
printf 'accent = "#111111"\n' >"$MARKETPLACE_THEMES/mine/colors.toml"
printf 'notes\n' >"$MARKETPLACE_THEMES/mine/my-notes.txt"
git -C "$MARKETPLACE_THEMES/mine" -c user.email=t@e -c user.name=t add -A
git -C "$MARKETPLACE_THEMES/mine" -c user.email=t@e -c user.name=t commit --quiet -m mine

omarchy-theme-update >/dev/null 2>&1
[[ -f $MARKETPLACE_THEMES/mine/my-notes.txt ]] ||
  fail "a theme the user cloned themselves is left alone by the allowlist"
[[ $(git -C "$MARKETPLACE_THEMES/mine" config core.sparseCheckout) != "true" ]] ||
  fail "a theme the user cloned themselves is not put under the allowlist"
pass "a theme the user cloned themselves is left alone by the allowlist"

# --- browsing ---------------------------------------------------------------

# With a desktop up, browsing is the overlay's job: the command's work is to
# hand it the filters it was given and get out of the way.
export OMARCHY_TEST_SHELL_UP=1
marketplace_reset_calls
omarchy-theme-browse --light --search dune >/dev/null 2>&1
summon=$(marketplace_calls)
assert_contains "browsing summons the overlay" "$summon" "summon omarchy.theme-browser"
assert_contains "and hands it the search" "$summon" '"search":"dune"'
assert_contains "and hands it the mode" "$summon" '"light":true'
assert_contains "and does not invent one" "$summon" '"dark":false'

marketplace_reset_calls
omarchy-theme-browse --featured --new --installed --hue blue --refresh >/dev/null 2>&1
summon=$(marketplace_calls)
assert_contains "every filter reaches the overlay" "$summon" '"featured":true'
assert_contains "including the ones with no chip" "$summon" '"hue":"blue"'
assert_contains "and the refresh" "$summon" '"refresh":true'

marketplace_reset_calls
omarchy-theme-browse --video --collection winter >/dev/null 2>&1
summon=$(marketplace_calls)
assert_contains "the video filter reaches the overlay" "$summon" '"video":true'
assert_contains "and so does the collection" "$summon" '"collection":"winter"'

marketplace_reset_calls
omarchy-theme-browse --following >/dev/null 2>&1
assert_contains "a release alert's click opens the artists followed" "$(marketplace_calls)" '"following":true'

# Without a shell the same catalog is offered as a list, and --print-name takes
# that path too, which is what lets the filtering be checked here. The list
# shows titles, so that is what these assert on.
list_titles() {
  : >"$OMARCHY_TEST_MENU"
  omarchy-theme-browse "$@" --print-name >/dev/null 2>&1
  sed 's/  (.*//' "$OMARCHY_TEST_MENU" 2>/dev/null | sort | tr '\n' ' '
}

assert_equal "the list offers every theme"  "$(list_titles)" "Alpha Beta Light Delta Gamma "
assert_equal "--dark"                       "$(list_titles --dark)" "Alpha Delta Gamma "
assert_equal "--light"                      "$(list_titles --light)" "Beta Light "
assert_equal "--hue"                        "$(list_titles --hue orange)" "Beta Light Gamma "
assert_equal "--featured"                   "$(list_titles --featured)" "Alpha "
assert_equal "--search matches the artist"  "$(list_titles --search ada)" "Alpha Delta Gamma "
assert_equal "--search ignores case"        "$(list_titles --search ADA)" "Alpha Delta Gamma "
assert_equal "--new reads the listing dates" "$(list_titles --new)" "Alpha "
assert_equal "--video reads the wallpapers"  "$(list_titles --video)" "Beta Light "
assert_equal "--collection reads its themes" "$(list_titles --collection pair)" "Beta Light Delta "
assert_equal "a collection nobody offers narrows nothing" "$(list_titles --collection gone)" "Alpha Beta Light Delta Gamma "

# The list reads what the overlay saved, and nothing saved narrows to nothing.
assert_equal "--bookmarks with none saved" "$(list_titles --bookmarks)" ""
mkdir -p "$HOME/.config/theme-marketplace"
printf '{"bookmarks":["beta","gone"],"following":["ada"]}\n' >"$HOME/.config/theme-marketplace/theme-marketplace.json"
assert_equal "--bookmarks reads the saved names" "$(list_titles --bookmarks)" "Beta Light "
assert_equal "--following ignores the login's case" "$(list_titles --following)" "Alpha Delta Gamma "

# The filter matches on the catalog's name, which is what the marker remembers.
assert_equal "--installed matches the markers" "$(list_titles --installed)" "Alpha Delta "

output=$(omarchy-theme-browse --dark --light --hue purple --print-name 2>&1 || true)
assert_contains "an empty result says so" "$output" "no themes match"

# Opened from the menu there is no terminal to print into, and a failure that
# only reaches stderr reads to the user as the menu doing nothing at all.
marketplace_reset_calls
marketplace_forget_catalog
OMARCHY_THEME_CATALOG_URL="file://$MARKETPLACE_TMP/gone" OMARCHY_TEST_SHELL_UP=0 \
  omarchy-theme-browse --print-name >/dev/null 2>&1 || true
assert_contains "a failure with no terminal is notified" "$(marketplace_calls)" "notify $(omarchy-i18n theme.browseFailed)"
marketplace_forget_catalog

assert_equal "the list resolves a name back to its theme" \
  "$(OMARCHY_TEST_SHELL_UP=0 OMARCHY_TEST_FILTER="Beta Light" omarchy-theme-browse --light --print-name)" "beta"

marketplace_reset_calls
OMARCHY_TEST_SHELL_UP=0 OMARCHY_TEST_FILTER="Gamma" omarchy-theme-browse --dark >/dev/null 2>&1
assert_contains "choosing from the list with no terminal hands the install a floating one" \
  "$(marketplace_calls)" "floating omarchy-theme-install gamma"

# --- info -------------------------------------------------------------------

output=$(omarchy-theme-info beta 2>&1)
assert_contains "info names the artist" "$output" "Bo"
assert_contains "info shows the palette" "$output" "#cc6622"
assert_contains "info spells out a validator code" "$output" "ships files Omarchy will not install"
assert_contains "info warns what will not be installed" "$output" "kitty.conf"

# The marker, not the directory, says a theme is installed.
assert_contains "info finds an installed theme by its listed name" \
  "$(omarchy-theme-info delta 2>&1)" "Installed"

if omarchy-theme-info not-a-theme >/dev/null 2>&1; then
  fail "info refuses an unlisted name"
fi
pass "info refuses an unlisted name"
