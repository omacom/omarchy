#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
stubs="$test_tmp/bin"
launchers="$test_tmp/home/.local/share/applications"
offer="$launchers/Google Services.desktop"
mkdir -p "$stubs" "$launchers"

cat >"$stubs/omarchy-webapp-install" <<'STUB'
#!/bin/bash
[[ $1 != "${FAIL_APP:-}" ]] || exit 1
touch "$HOME/.local/share/applications/$1.desktop"
STUB
chmod +x "$stubs"/*

install_google() {
  HOME="$test_tmp/home" PATH="$stubs:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-install-service-google" >/dev/null 2>&1
}

cp "$ROOT/default/applications/Google Services.desktop" "$offer"
FAIL_APP="Google Meet" install_google && fail "a failed app fails the install"
[[ -f $offer ]] || fail "a failed install keeps the launcher to try again"
pass "a failed install keeps the launcher to try again"

install_google || fail "the bundle installs"
[[ ! -e $offer ]] || fail "the launcher removes itself once the apps are in"
[[ -f "$launchers/Gmail.desktop" && -f "$launchers/Google Slides.desktop" ]] || fail "the bundle installs"
pass "the launcher gives way to the apps it installs"
grep -qx 'Keywords=Google;' "$launchers/Gmail.desktop" || fail "searching for Google finds Gmail"
pass "searching for Google finds Gmail"

# Remove > Preinstalls, down to the web apps it takes out.
for command in gum omarchy-tui-remove-all omarchy-restart-hyprctl omarchy-pkg-drop update-desktop-database omarchy-notification-send; do
  printf '#!/bin/bash\nexit 0\n' >"$stubs/$command"
done
chmod +x "$stubs"/*

run_in() {
  HOME="$test_tmp/$1" PATH="$stubs:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" "$ROOT/bin/$2" >/dev/null
}

add_webapps() {
  local dir="$test_tmp/$1/.local/share/applications" app
  shift
  mkdir -p "$dir"
  for app in "$@"; do
    printf '[Desktop Entry]\nExec=omarchy-launch-webapp https://example.com\n' >"$dir/$app.desktop"
  done
}

add_webapps home "Gmail" "Google Photos" "Google Maps" "ChatGPT"
run_in home omarchy-remove-preinstalls
[[ -f "$launchers/Gmail.desktop" && -f "$launchers/Google Photos.desktop" ]] || fail "removing preinstalls keeps the Google apps the user installed"
[[ ! -e "$launchers/Google Maps.desktop" && ! -e "$launchers/ChatGPT.desktop" ]] || fail "removing preinstalls takes out the preinstalled web apps"
pass "removing preinstalls keeps the Google apps the user installed"

add_webapps existing "Google Photos" "Google Maps"
run_in existing omarchy-remove-preinstalls
[[ -z $(ls "$test_tmp/existing/.local/share/applications") ]] || fail "removing preinstalls still takes out Google apps that came preinstalled"
pass "removing preinstalls still takes out Google apps that came preinstalled"

# A native launcher can share a bundle name and offer a web app as a secondary action.
printf '[Desktop Entry]\nExec=calendar\n\n[Desktop Action Online]\nExec=omarchy-launch-webapp https://calendar.google.com/\n' >"$launchers/Google Calendar.desktop"
HOME="$test_tmp/home" "$ROOT/bin/omarchy-remove-service-google" --check || fail "offer removal while Google web apps remain"
[[ -f "$launchers/Gmail.desktop" ]] || fail "checking the menu leaves Google apps alone"
run_in home omarchy-remove-service-google
if HOME="$test_tmp/home" "$ROOT/bin/omarchy-remove-service-google" --check; then
  fail "a native Calendar launcher alone does not offer Google removal"
fi
[[ -f "$launchers/Google Calendar.desktop" && ! -e "$launchers/Google Photos.desktop" ]] || fail "removing the bundle skips a native launcher and continues to later web apps"
[[ ! -e "$launchers/Gmail.desktop" && ! -e "$test_tmp/home/.local/state/omarchy/google-service-apps" ]] || fail "removing the bundle forgets it"
pass "removing the bundle forgets it"
