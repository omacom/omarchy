#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

home="$tmpdir/home"
mkdir -p "$home/.local/share/applications"

install_webapp() {
  HOME="$home" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-webapp-install" "$@"
}

desktop_for() {
  printf '%s' "$home/.local/share/applications/$1.desktop"
}

if install_webapp "Example" "https://example.com" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install accepts an https URL" "$(cat "$tmpdir/err")"
fi

desktop=$(desktop_for Example)
[[ -f $desktop ]] || fail "webapp install writes a desktop file"
grep -Fxq 'Name=Example' "$desktop" || fail "webapp install writes the app name"
grep -Fxq 'Exec=omarchy-launch-webapp "https://example.com"' "$desktop" ||
  fail "webapp install launches the https URL" "$(cat "$desktop")"
pass "webapp install writes an https desktop entry"

grep -Fxq 'StartupWMClass=chrome-example.com__-Default' "$desktop" ||
  fail "webapp install names the window Chromium opens" "$(cat "$desktop")"
pass "webapp install names the window Chromium opens, so titlebars can show the app's name"

if install_webapp ".Hidden" "https://example.com" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  fail "webapp install refuses a dot-prefixed name"
fi
grep -Fq "App name cannot start with '.'" "$tmpdir/err" ||
  fail "webapp install explains why it refused a dot-prefixed name" "$(cat "$tmpdir/err")"
[[ ! -e $(desktop_for .Hidden) ]] || fail "webapp install creates no hidden launcher"
pass "webapp install rejects dot-prefixed names"

linked=$(desktop_for Linked)
ln -s "$tmpdir" "$linked"
icon_dir="$home/.local/share/icons/hicolor/256x256/apps"
mkdir -p "$icon_dir"
printf 'previous icon\n' >"$icon_dir/linked.png"
if install_webapp "Linked" "https://example.com" "$ROOT/applications/icons/HEY.png" >"$tmpdir/out" 2>"$tmpdir/err"; then
  fail "webapp install refuses a symlink at the launcher path"
fi
grep -Fq "Refusing to overwrite a symlink" "$tmpdir/err" ||
  fail "webapp install explains why it refused the symlink" "$(cat "$tmpdir/err")"
[[ -L $linked ]] || fail "webapp install preserves an existing symlink"
grep -Fxq 'previous icon' "$icon_dir/linked.png" ||
  fail "webapp install preserves the icon when it refuses the launcher"
pass "webapp install refuses a linked launcher path"

install_webapp "Example" "https://example.org" "webapp" "" "x-scheme-handler/example;"
grep -Fxq 'MimeType=x-scheme-handler/example;' "$desktop" &&
  grep -Fxq 'StartupWMClass=chrome-example.org__-Default' "$desktop" &&
  [[ -x $desktop ]] || fail "webapp reinstall replaces the launcher with a complete executable entry"
pass "webapp reinstall replaces an existing launcher"

for case in \
  "https://web.whatsapp.com/|chrome-web.whatsapp.com__-Default" \
  "https://maps.google.com|chrome-maps.google.com__-Default" \
  "https://discord.com/channels/@me|chrome-discord.com__channels_@me-Default" \
  "https://Example.com:8443/a/b?x=1#y|chrome-example.com__a_b-Default"; do
  [[ $("$ROOT/bin/omarchy-webapp-window-class" "${case%%|*}") == "${case#*|}" ]] ||
    fail "the window class of ${case%%|*} is ${case#*|}" "$("$ROOT/bin/omarchy-webapp-window-class" "${case%%|*}")"
done
pass "web app window classes follow Chromium's host and path naming"

if install_webapp "Plain" "example.org/app" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install prefixes a schemeless URL with https" "$(cat "$tmpdir/err")"
fi
grep -Fxq 'Exec=omarchy-launch-webapp "https://example.org/app"' "$(desktop_for Plain)" ||
  fail "webapp install stores the prefixed https URL" "$(cat "$(desktop_for Plain)")"
pass "webapp install prefixes a schemeless URL with https"

if install_webapp "Local" "https://localhost:47990" "webapp" "omarchy-launch-webapp https://localhost:47990 --ignore-certificate-errors" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install keeps a custom https exec" "$(cat "$tmpdir/err")"
fi
grep -Fxq 'Exec=omarchy-launch-webapp https://localhost:47990 --ignore-certificate-errors' "$(desktop_for Local)" ||
  fail "webapp install writes the custom exec" "$(cat "$(desktop_for Local)")"
grep -Fxq 'StartupWMClass=chrome-localhost__-Default' "$(desktop_for Local)" ||
  fail "a custom exec still names its window after the URL it opens" "$(cat "$(desktop_for Local)")"
pass "webapp install keeps a custom https exec"

for url in "javascript:alert(1)" "file:///etc/passwd" "data:text/html,hi" "ftp://example.com" "ext://x"; do
  if install_webapp "Bad" "$url" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
    fail "webapp install refuses '$url'"
  fi
  grep -Fq 'must be http or https' "$tmpdir/err" ||
    fail "webapp install names the scheme refusal for '$url'" "$(cat "$tmpdir/err")"
  [[ ! -e $(desktop_for Bad) ]] || fail "webapp install does not write a desktop file for '$url'"
done
pass "webapp install refuses non-http(s) URLs"

# Raw whitespace is not valid URL data, and before Exec argument quoting it
# split browser flags or additional URLs into separate arguments.
for url in \
  " javascript:alert(1)" \
  " file:///etc/passwd" \
  "https://example.com data:text/html,hi" \
  "https://example.com/ --user-agent=INJECTION_PROOF_MARKER_12345"; do
  if install_webapp "Sneak" "$url" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
    fail "webapp install refuses whitespace in '$url'" "$(cat "$(desktop_for Sneak)")"
  fi
  grep -Fq 'must not contain whitespace' "$tmpdir/err" ||
    fail "webapp install names the whitespace refusal for '$url'" "$(cat "$tmpdir/err")"
  [[ ! -e $(desktop_for Sneak) ]] || fail "webapp install writes no desktop file for '$url'"
done
pass "webapp install refuses a URL carrying whitespace"

# Schemes are case-insensitive, and HTTPS://example.com installed before the
# scheme test existed.
if install_webapp "Upper" "HTTPS://example.com" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install accepts an uppercase scheme" "$(cat "$tmpdir/err")"
fi
grep -Fxq 'Exec=omarchy-launch-webapp "HTTPS://example.com"' "$(desktop_for Upper)" ||
  fail "webapp install keeps the uppercase scheme" "$(cat "$(desktop_for Upper)")"
pass "webapp install accepts an uppercase http scheme"

# The interactive prompt fetches the site's icon, so a refused URL must be
# refused before anything dereferences it.
stubs="$tmpdir/stubs"
mkdir -p "$stubs"

cat >"$stubs/gum" <<'GUM'
#!/bin/bash
count=$(cat "$GUM_COUNT" 2>/dev/null || echo 0)
count=$((count + 1))
printf '%s\n' "$count" >"$GUM_COUNT"
sed -n "${count}p" "$GUM_ANSWERS"
GUM

cat >"$stubs/curl" <<'CURL'
#!/bin/bash
printf '%s\n' "$*" >>"$CURL_LOG"
exit 1
CURL

chmod +x "$stubs/gum" "$stubs/curl"

printf 'Evil\nfile:///etc/passwd\n' >"$tmpdir/answers"
: >"$tmpdir/gum-count"
: >"$tmpdir/curl-log"

if GUM_ANSWERS="$tmpdir/answers" GUM_COUNT="$tmpdir/gum-count" CURL_LOG="$tmpdir/curl-log" \
  PATH="$stubs:$PATH" HOME="$home" "$ROOT/bin/omarchy-webapp-install" \
  >"$tmpdir/out" 2>"$tmpdir/err"; then
  fail "interactive webapp install refuses a file: URL" "$(cat "$tmpdir/out")"
fi
grep -Fq 'must be http or https' "$tmpdir/err" ||
  fail "interactive webapp install names the scheme refusal" "$(cat "$tmpdir/err")"
[[ ! -s $tmpdir/curl-log ]] ||
  fail "interactive webapp install refuses before fetching the URL" "$(cat "$tmpdir/curl-log")"
[[ ! -e $(desktop_for Evil) ]] || fail "interactive webapp install writes no desktop file"
pass "interactive webapp install refuses a bad URL before fetching it"

check_help() {
  local cmd=$1 flag=$2
  shift 2
  OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" HOME="$home" "$ROOT/bin/omarchy-$cmd" "$flag" "$@" </dev/null >"$tmpdir/out" 2>&1 ||
    fail "omarchy-$cmd $flag exits 0" "$(cat "$tmpdir/out")"
  grep -Fxq 'Usage:' "$tmpdir/out" && grep -Fxq "  omarchy-$cmd" "$tmpdir/out" ||
    fail "omarchy-$cmd $flag prints its own usage" "$(cat "$tmpdir/out")"
}

for flag in -h --help; do
  for cmd in webapp-install webapp-remove webapp-remove-all tui-install tui-remove tui-remove-all; do
    check_help "$cmd" "$flag"
  done
  check_help webapp-install "$flag" https://example.com webapp
  check_help tui-install "$flag" bash tile webapp
  [[ ! -e $(desktop_for "$flag") ]] || fail "$flag does not create a launcher"
done
pass "webapp and tui install/remove commands print usage for -h and --help"

(
  source <(sed -n '/^download_icon() {$/,/^}$/p' "$ROOT/bin/omarchy-webapp-install")
  scratch=$(mktemp -d)
  trap 'rm -rf "$scratch"' EXIT
  mkdir -p "$scratch/bin" "$scratch/icons"
  export ICON_DOWNLOAD_SOURCE="$scratch/download"
  cat >"$scratch/bin/curl" <<'SH'
#!/bin/bash
while (($#)); do
  if [[ $1 == "-o" ]]; then cp "$ICON_DOWNLOAD_SOURCE" "$2"; break; fi
  shift
done
exit "${ICON_DOWNLOAD_STATUS:-0}"
SH
  chmod +x "$scratch/bin/curl"
  export PATH="$scratch/bin:$PATH"
  icon="$scratch/icons/example.png"
  printf 'existing icon' >"$icon"
  for status in 0 18; do
    if (( status == 18 )); then
      printf 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/l9sAAAAASUVORK5CYII=' | base64 -d >"$ICON_DOWNLOAD_SOURCE"
    else
      printf '<html>failed download</html>' >"$ICON_DOWNLOAD_SOURCE"
    fi
    if ICON_DOWNLOAD_STATUS=$status download_icon https://example.test/icon "$icon"; then fail "an invalid icon download fails"; fi
    [[ $(cat "$icon") == 'existing icon' ]] || fail "failed or non-image downloads preserve an existing icon"
    [[ $(find "$scratch/icons" -type f | wc -l) == 1 ]] || fail "failed downloads leave no staging files"
  done
  pass "partial and non-image responses cannot replace an installed icon"
  printf 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/l9sAAAAASUVORK5CYII=' | base64 -d >"$ICON_DOWNLOAD_SOURCE"
  download_icon https://example.test/icon "$icon" || fail "a complete image installs"
  cmp -s "$ICON_DOWNLOAD_SOURCE" "$icon" || fail "the installed icon matches the validated image"
  [[ $(find "$scratch/icons" -type f | wc -l) == 1 ]] || fail "a successful download leaves no staging files"
  pass "a validated image replaces the old icon and leaves no staging file"
  printf 'keep private target' >"$scratch/victim"
  rm "$icon"
  ln -s "$scratch/victim" "$icon"
  download_icon https://example.test/icon "$icon" || fail "a validated image replaces an icon symlink"
  [[ ! -L $icon && $(cat "$scratch/victim") == 'keep private target' ]] || fail "publishing an icon never writes through its old symlink"
  pass "an icon symlink is replaced without changing its target"

  long_icon="$scratch/icons/$(printf 'a%.0s' {1..245}).png"
  download_icon https://example.test/icon "$long_icon" || fail "a long app name still gets its icon"
  pass "a long app name still gets its icon"

  mkdir "$scratch/icons/folder.png"
  if download_icon https://example.test/icon "$scratch/icons/folder.png" 2>/dev/null; then
    fail "an icon download refuses a directory at its destination"
  fi
  pass "an icon download refuses a directory at its destination"
)
