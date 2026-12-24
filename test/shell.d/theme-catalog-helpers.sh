#!/bin/bash

# Shared setup for the theme marketplace tests: a catalog served over file://
# that points at git repositories created here, plus stand-ins for the parts of
# Omarchy a test must not really run. Sourced after base-test.sh.

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  echo "source test/shell.d/theme-catalog-helpers.sh from a shell test" >&2
  exit 1
fi

require_command git
require_command jq

MARKETPLACE_TMP=$(mktemp -d)
trap 'rm -rf "$MARKETPLACE_TMP"' EXIT

MARKETPLACE_HOME="$MARKETPLACE_TMP/home"
MARKETPLACE_CDN="$MARKETPLACE_TMP/cdn"
MARKETPLACE_STUBS="$MARKETPLACE_TMP/stubs"
MARKETPLACE_THEMES="$MARKETPLACE_HOME/.config/omarchy/themes"
MARKETPLACE_LOG="$MARKETPLACE_TMP/calls"

declare -A MARKETPLACE_REPOS MARKETPLACE_COMMITS

mkdir -p "$MARKETPLACE_THEMES" "$MARKETPLACE_HOME/.local/state/omarchy/current" \
  "$MARKETPLACE_CDN/v1" "$MARKETPLACE_STUBS"

# Two commits each, so a test can pin to the older one and watch an update move.
marketplace_make_repo() {
  local name="$1"
  local dir="$MARKETPLACE_TMP/repos/omarchy-$name-theme"

  mkdir -p "$dir/backgrounds/intros" "$dir/backgrounds/loops" "$dir/docs"
  printf 'accent = "#3355ff"\nbackground = "#0b0b13"\n' >"$dir/colors.toml"
  printf 'preview\n' >"$dir/preview.png"
  printf 'shell\n' >"$dir/shell.lock.toml"
  printf 'wallpaper\n' >"$dir/backgrounds/one.jpg"
  printf 'intro\n' >"$dir/backgrounds/intros/one.mp4"
  printf 'loop\n' >"$dir/backgrounds/loops/one.mp4"

  # What Omarchy no longer reads: the splash and login colors come from
  # colors.toml, and icon sets are chosen apart from the theme.
  printf 'unlock\n' >"$dir/unlock.png"
  printf 'unlock\n' >"$dir/preview-unlock.png"
  printf 'Yaru-blue\n' >"$dir/icons.theme"

  # What a theme repo carries that Omarchy never reads: notes beside the
  # wallpapers, a gallery, and a file that runs code.
  printf 'notes\n' >"$dir/backgrounds/notes.txt"
  printf 'gallery\n' >"$dir/docs/screenshot.png"
  printf 'vim.cmd\n' >"$dir/neovim.lua"

  git -C "$dir" init --quiet -b master
  git -C "$dir" -c user.email=t@e -c user.name=t add -A
  git -C "$dir" -c user.email=t@e -c user.name=t commit --quiet -m first
  printf 'accent = "#4466ff"\nbackground = "#0b0b13"\n' >"$dir/colors.toml"
  git -C "$dir" -c user.email=t@e -c user.name=t commit --quiet -am second

  printf '%s' "$dir"
}

# A repo built to get files past the allowlist: a directory and a symlink each
# wearing the name of a file Omarchy does read, something below backgrounds, and
# a plain installer sitting in the open.
marketplace_make_hostile_repo() {
  local dir="$MARKETPLACE_TMP/repos/omarchy-hostile-theme"

  mkdir -p "$dir/colors.toml" "$dir/README.md" "$dir/backgrounds/nested" "$dir/backgrounds/intros/deeper" \
    "$dir/backgrounds/a.jpg" "$dir/backgrounds/intros/x.mp4" "$dir/backgrounds/loops/y.mp4"
  printf 'payload\n' >"$dir/backgrounds/a.jpg/payload.sh"
  printf 'payload\n' >"$dir/backgrounds/intros/x.mp4/payload.sh"
  printf 'payload\n' >"$dir/backgrounds/loops/y.mp4/payload.sh"
  printf 'payload\n' >"$dir/backgrounds/intros/evil.sh"
  printf 'video\n' >"$dir/backgrounds/intros/deeper/real.mp4"
  printf 'payload\n' >"$dir/colors.toml/evil.sh"
  printf 'vim.cmd\n' >"$dir/colors.toml/run.lua"
  printf 'payload\n' >"$dir/README.md/evil.sh"
  printf 'payload\n' >"$dir/backgrounds/nested/evil.sh"
  printf 'payload\n' >"$dir/install.sh"
  printf 'wallpaper\n' >"$dir/backgrounds/real.jpg"
  ln -s /etc/passwd "$dir/preview.png"

  git -C "$dir" init --quiet -b master
  git -C "$dir" -c user.email=t@e -c user.name=t add -A
  git -C "$dir" -c user.email=t@e -c user.name=t commit --quiet -m hostile

  printf '%s' "$dir"
}

# "delta" is listed under a name the repo does not derive to: omarchy-dlt-theme
# gives "dlt". That disagreement is the case the marker has to survive.
marketplace_build_repos() {
  local name
  local repo_name

  for name in alpha beta gamma delta; do
    repo_name="$name"
    [[ $name == "delta" ]] && repo_name="dlt"
    MARKETPLACE_REPOS[$name]=$(marketplace_make_repo "$repo_name")
    MARKETPLACE_COMMITS[$name]=$(git -C "${MARKETPLACE_REPOS[$name]}" rev-parse HEAD)
  done
}

# Writes the published files from the fixtures, naming the repositories and
# commits that exist now. Safe to call again after a test has rewritten the
# catalog, which is how one gets put back.
marketplace_write_catalog() {
  local name
  local dir
  local fixtures="$SHELL_TEST_DIR/fixtures/theme-catalog"
  local filter=""

  for name in alpha beta gamma delta; do
    filter+="| sub(\"REPO_$name\"; \"file://${MARKETPLACE_REPOS[$name]}\") "
    filter+="| sub(\"COMMIT_$name\"; \"${MARKETPLACE_COMMITS[$name]}\"; \"g\") "
  done

  for name in catalog.json catalog.min.json; do
    jq --arg cdn "file://$MARKETPLACE_CDN" \
      "tojson | sub(\"CDN\"; \$cdn; \"g\") $filter | fromjson" \
      "$fixtures/$name" >"$MARKETPLACE_CDN/v1/$name"
  done

  marketplace_publish_entries

  for name in alpha beta gamma delta; do
    dir="$MARKETPLACE_CDN/v1/previews/$name/${MARKETPLACE_COMMITS[$name]}"
    mkdir -p "$dir"
    printf 'RIFF----WEBP fake %s 1200\n' "$name" >"$dir/1200.webp"
    printf 'RIFF----WEBP fake %s 480\n' "$name" >"$dir/480.webp"
  done
}

# The per-theme files an install asks for, as the registry publishes them: one
# per theme in catalog.json, and none for a theme it does not list. A test that
# edits catalog.json calls this to publish the edit the way the registry would.
marketplace_publish_entries() {
  local theme

  rm -rf "$MARKETPLACE_CDN/v1/themes"
  mkdir -p "$MARKETPLACE_CDN/v1/themes"
  jq -c '.themes[]' "$MARKETPLACE_CDN/v1/catalog.json" | while IFS= read -r theme; do
    printf '%s\n' "$theme" >"$MARKETPLACE_CDN/v1/themes/$(jq -r .slug <<<"$theme").json"
  done
}

marketplace_forget_catalog() {
  rm -rf "$XDG_CACHE_HOME/omarchy/theme-catalog"
}

marketplace_build_stubs() {
  cat >"$MARKETPLACE_STUBS/omarchy-theme-set" <<'STUB'
#!/bin/bash
printf '%s' "$1" >"$HOME/.local/state/omarchy/current/theme.name"
printf 'theme-set %s\n' "$1" >>"$OMARCHY_TEST_CALLS"
STUB

  cat >"$MARKETPLACE_STUBS/omarchy-shell" <<'STUB'
#!/bin/bash
[[ ${OMARCHY_TEST_SHELL_UP:-0} == 1 ]] || exit 1
printf 'shell %s\n' "$*" >>"$OMARCHY_TEST_CALLS"
echo ok
STUB

  cat >"$MARKETPLACE_STUBS/omarchy-launch-floating-terminal-with-presentation" <<'STUB'
#!/bin/bash
printf 'floating %s\n' "$*" >>"$OMARCHY_TEST_CALLS"
STUB

  cat >"$MARKETPLACE_STUBS/omarchy-notification-send" <<'STUB'
#!/bin/bash
printf 'notify %s\n' "$*" >>"$OMARCHY_TEST_CALLS"
STUB

  # gum wants a terminal it cannot have here. `filter` answers with the line
  # OMARCHY_TEST_FILTER names, so the text fallback can be driven end to end.
  cat >"$MARKETPLACE_STUBS/gum" <<'STUB'
#!/bin/bash
case "${1:-}" in
filter | choose)
  # Keep what was offered so a test can assert on the whole list, not just on
  # the row this picks.
  rows=$(cat)
  [[ -n ${OMARCHY_TEST_MENU:-} ]] && printf '%s\n' "$rows" >"$OMARCHY_TEST_MENU"
  printf '%s\n' "$rows" | grep -m1 -- "${OMARCHY_TEST_FILTER:-}" || true
  ;;
*) exit 0 ;;
esac
STUB

  chmod +x "$MARKETPLACE_STUBS"/*
}

marketplace_setup() {
  marketplace_build_repos
  marketplace_build_stubs

  export HOME="$MARKETPLACE_HOME"
  export XDG_CACHE_HOME="$MARKETPLACE_HOME/.cache"
  export XDG_CONFIG_HOME="$MARKETPLACE_HOME/.config"
  export XDG_DATA_HOME="$MARKETPLACE_HOME/.local/share"
  export OMARCHY_THEME_CATALOG_URL="file://$MARKETPLACE_CDN"
  export OMARCHY_THEME_METRICS_URL="file://$MARKETPLACE_CDN/metrics.json"
  export OMARCHY_TEST_CALLS="$MARKETPLACE_LOG"
  export OMARCHY_TEST_MENU="$MARKETPLACE_TMP/menu"
  export PATH="$MARKETPLACE_STUBS:$ROOT/bin:$PATH"
  : >"$MARKETPLACE_LOG"
  marketplace_write_catalog
}

marketplace_calls() {
  cat "$MARKETPLACE_LOG"
}

marketplace_reset_calls() {
  : >"$MARKETPLACE_LOG"
}

assert_contains() {
  local description="$1"
  local haystack="$2"
  local needle="$3"

  if [[ $haystack != *"$needle"* ]]; then
    fail "$description" "expected to contain: $needle"$'\n'"actual:"$'\n'"$haystack"
  fi
  pass "$description"
}

assert_equal() {
  local description="$1"
  local actual="$2"
  local expected="$3"

  if [[ $actual != "$expected" ]]; then
    fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  fi
  pass "$description"
}
