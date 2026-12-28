#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
installed_dir="$test_tmp/installed"
install_log="$test_tmp/install-log"
terminal_log="$test_tmp/terminal-log"
notification_log="$test_tmp/notification-log"
setup_log="$test_tmp/setup-log"
browser_file="$test_tmp/browser"
mkdir -p "$mock_bin" "$test_home/.config" "$installed_dir"

cat >"$mock_bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
[[ ! -e $OMARCHY_TEST_INSTALLED_DIR/$1 ]]
SH

cat >"$mock_bin/omarchy-launch-floating-terminal-with-presentation" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$OMARCHY_TEST_TERMINAL_LOG"
SH

cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >>"$OMARCHY_TEST_NOTIFICATION_LOG"
SH

cat >"$mock_bin/omarchy-test-setup-call" <<'SH'
#!/bin/bash
printf '%s:%s\n' "${0##*/}" "$*" >>"$OMARCHY_TEST_SETUP_LOG"
[[ ${OMARCHY_TEST_SETUP_FAIL:-} != "${0##*/}" ]]
SH

cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
printf 'sudo:%s\n' "$*" >>"$OMARCHY_TEST_SETUP_LOG"
[[ ${OMARCHY_TEST_SETUP_FAIL:-} != "sudo" ]]
SH

cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
case $1 in
get) [[ -f $OMARCHY_TEST_BROWSER_FILE ]] && cat "$OMARCHY_TEST_BROWSER_FILE" ;;
set)
  printf '%s\n' "$3" >"$OMARCHY_TEST_BROWSER_FILE"
  # xdg-settings only answers an entry that is installed, so leave one behind
  # for omarchy-cmd-default-browser to find.
  mkdir -p "$HOME/.local/share/applications"
  printf '[Desktop Entry]\nExec=true %%U\n' >"$HOME/.local/share/applications/$3"
  ;;
esac
SH

cat >"$mock_bin/omarchy-test-installer" <<'SH'
#!/bin/bash
installer=${0##*/}

if [[ $installer == "omarchy-install-browser" && ${OMARCHY_TEST_REAL_BROWSER_INSTALL:-false} == "true" ]]; then
  exec "$ROOT/bin/omarchy-install-browser" "$@"
fi
if [[ $installer == "omarchy-install-terminal" && ${OMARCHY_TEST_REAL_TERMINAL_INSTALL:-false} == "true" ]]; then
  exec "$ROOT/bin/omarchy-install-terminal" "$@"
fi
if [[ $installer == omarchy-install-editor-* && ${OMARCHY_TEST_REAL_EDITOR_INSTALL:-false} == "true" ]]; then
  exec "$ROOT/bin/$installer" "$@"
fi

case $installer in
omarchy-pkg-add|omarchy-pkg-add-curated|omarchy-pkg-aur-add)
  package=$1
  printf 'pkg:%s\n' "$package" >>"$OMARCHY_TEST_INSTALL_LOG"
  case $package in
  chromium) command=chromium ;;
  firefox) command=firefox ;;
  zen-browser-bin) command=zen-browser ;;
  cursor-bin) command=cursor ;;
  sublime-text-4) command=subl ;;
  vim) command=vim ;;
  neovim) command=nvim ;;
  plain) command=plain ;;
  esac
  ;;
omarchy-install-browser)
  selection=$1
  printf 'browser:%s\n' "$selection" >>"$OMARCHY_TEST_INSTALL_LOG"
  case $selection in
  chromium) command=chromium ;;
  chrome) command=google-chrome-stable ;;
  brave) command=brave ;;
  brave-origin) command=brave-origin ;;
  edge) command=microsoft-edge-stable ;;
  firefox) command=firefox ;;
  zen) command=zen-browser ;;
  ladybird) command=ladybird ;;
  esac
  ;;
omarchy-install-terminal)
  command=$1
  printf 'terminal:%s\n' "$command" >>"$OMARCHY_TEST_INSTALL_LOG"
  ;;
omarchy-install-editor-*)
  editor=${installer#omarchy-install-editor-}
  printf 'editor:%s\n' "$editor" >>"$OMARCHY_TEST_INSTALL_LOG"
  case $editor in
  vscode) command=code ;;
  zed) command=zeditor ;;
  helix) command=helix ;;
  emacs) command=emacs ;;
  esac
  ;;
esac

[[ ${OMARCHY_TEST_INSTALL_FAIL:-false} != "true" ]] || exit 1
touch "$OMARCHY_TEST_INSTALLED_DIR/$command"
SH

for installer in \
  omarchy-pkg-add \
  omarchy-pkg-add-curated \
  omarchy-pkg-aur-add \
  omarchy-install-browser \
  omarchy-install-terminal \
  omarchy-install-editor-vscode \
  omarchy-install-editor-zed \
  omarchy-install-editor-helix \
  omarchy-install-editor-emacs; do
  ln -s omarchy-test-installer "$mock_bin/$installer"
done
# The helper's root half, run as the user so its as_root goes to the sudo above.
# Model a fresh install even when this machine already has Firefox or Zen policies.
sed -e 's|^if (( EUID != 0 )); then|if false; then|' -e '/^export PATH=/d' \
  -e 's|^packaged=.*|packaged=${OMARCHY_TEST_SETUP_PATH:-$0}|' \
  -e 's|^export OMARCHY_PATH=.*|export OMARCHY_PATH=$ROOT|' \
  -e '/source .*browser-policy\.sh/a\  browser_policy_firefox_policy_file_ok() { return 1; }' \
  "$ROOT/bin/omarchy-apply-app-setup" >"$mock_bin/omarchy-apply-app-setup"
chmod +x "$mock_bin/omarchy-apply-app-setup"
# omarchy-install-video-decode and omarchy-install-camera add flags on
# Snapdragon hardware, so the real ones would make the copied flags file
# depend on the machine running the test.
for setup_command in \
  omarchy-install-chromium-copy-url \
  omarchy-install-chromium-ytdlp \
  omarchy-install-video-decode \
  omarchy-install-video-encode \
  omarchy-install-camera \
  omarchy-theme-set-browser; do
  ln -s omarchy-test-setup-call "$mock_bin/$setup_command"
done

cat >"$mock_bin/omarchy-install-browser-extensions" <<'SH'
#!/bin/bash
if [[ ${1:-} == "--check" ]]; then
  [[ ${OMARCHY_TEST_BROWSER_EXTENSIONS_STALE:-false} != "true" ]]
else
  printf 'omarchy-install-browser-extensions:%s\n' "$*" >>"$OMARCHY_TEST_SETUP_LOG"
fi
SH

# The real browser installer below calls the platform's post-install hook; on a
# Mac with the platform package installed that would run, so answer it here.
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/omarchy-lifecycle-dispatch"
chmod +x "$mock_bin"/*

export HOME="$test_home"
# The user's and system's XDG dirs would win over HOME; keep every read and write in the test sandbox.
export XDG_CONFIG_HOME="$test_home/.config" XDG_CONFIG_DIRS="$test_tmp/etc"
export XDG_DATA_HOME="$test_home/.local/share" XDG_DATA_DIRS="$test_tmp/system"
export PATH="$mock_bin:$ROOT/bin:$PATH"
export OMARCHY_PATH="$ROOT"
export OMARCHY_TEST_INSTALLED_DIR="$installed_dir"
export OMARCHY_TEST_INSTALL_LOG="$install_log"
export OMARCHY_TEST_TERMINAL_LOG="$terminal_log"
export OMARCHY_TEST_NOTIFICATION_LOG="$notification_log"
export OMARCHY_TEST_SETUP_LOG="$setup_log"
export OMARCHY_TEST_BROWSER_FILE="$browser_file"

assert_missing_opens_installer() {
  local type=$1
  local selection=$2

  : >"$terminal_log"
  "omarchy-default-$type" "$selection"
  mapfile -d '' -t terminal_args <"$terminal_log"
  [[ ${terminal_args[*]} == "omarchy-default-$type --install $selection" ]] ||
    fail "missing $selection opens its default installer in a terminal"
}

browser_cases=(
  'chromium chromium browser:chromium'
  'chrome google-chrome-stable browser:chrome'
  'brave brave browser:brave'
  'brave-origin brave-origin browser:brave-origin'
  'edge microsoft-edge-stable browser:edge'
  'firefox firefox browser:firefox'
  'zen zen-browser browser:zen'
  'ladybird ladybird browser:ladybird'
)

terminal_cases=(
  'alacritty Alacritty.desktop'
  'foot foot.desktop'
  'ghostty com.mitchellh.ghostty.desktop'
  'kitty kitty.desktop'
)

editor_cases=(
  'plain plain pkg:plain'
  'code code editor:vscode'
  'cursor cursor pkg:cursor-bin'
  'zed zeditor editor:zed'
  'sublime_text subl pkg:sublime-text-4'
  'helix helix editor:helix'
  'vim vim pkg:vim'
  'emacs emacs editor:emacs'
  'nvim nvim pkg:neovim'
)

for entry in "${browser_cases[@]}"; do
  read -r selection command installer <<<"$entry"
  assert_missing_opens_installer browser "$selection"
done
for entry in "${terminal_cases[@]}"; do
  read -r selection desktop_id <<<"$entry"
  assert_missing_opens_installer terminal "$selection"
done
for entry in "${editor_cases[@]}"; do
  read -r selection command installer <<<"$entry"
  assert_missing_opens_installer editor "$selection"
done
pass "missing defaults open visible installers for every supported app"

for entry in "${browser_cases[@]}"; do
  read -r selection command installer <<<"$entry"
  rm -f "$installed_dir/$command"
  : >"$install_log"
  omarchy-default-browser --install "$selection"
  [[ $(<"$install_log") == "$installer" ]] || fail "$selection uses its browser installer"
  [[ $(omarchy-default-browser) == "$selection" ]] || fail "$selection becomes the default browser after installation"
done
pass "browser defaults install every missing browser before selection"

: >"$install_log"
: >"$setup_log"
rm -f "$installed_dir/chromium"
OMARCHY_TEST_REAL_BROWSER_INSTALL=true omarchy-default-browser --install chromium >/dev/null
[[ $(<"$install_log") == "pkg:chromium" ]] || fail "Chromium browser installer installs the package"
[[ $(omarchy-default-browser) == "chromium" ]] || fail "Chromium becomes the default after its full installer succeeds"
cmp -s "$ROOT/config/chromium-flags.conf" "$test_home/.config/chromium-flags.conf" ||
  fail "Chromium browser installer copies the default flags"
# Chrome's installer copies these same flags, and /etc/skel seeds new installs
# with Chrome's own copy from config/, so the two must not drift apart.
cmp -s "$ROOT/config/chromium-flags.conf" "$ROOT/config/chrome-flags.conf" ||
  fail "new installs seed Chrome with the flags Chromium ships"
grep -Fxq 'sudo:install -d -m 0755 -o root -g root /etc/chromium' "$setup_log" ||
  fail "Chromium browser installer creates a root-owned Chromium policy parent"
grep -Fxq 'sudo:install -d -m 0755 -o root -g root /etc/chromium/policies' "$setup_log" ||
  fail "Chromium browser installer creates a root-owned Chromium policies parent"
grep -Fxq 'sudo:install -d -m 0755 -o root -g root /etc/chromium/policies/managed' "$setup_log" ||
  fail "Chromium browser installer creates a root-owned managed policy directory"
grep -Fxq 'sudo:find /etc/chromium/policies/managed -mindepth 1 -maxdepth 1 ! -user root -exec rm -rf -- {} +' "$setup_log" ||
  fail "Chromium browser installer drops non-root files from its policy directory"
if grep -E 'groupadd|usermod|omarchy-browser-policy' "$setup_log" >/dev/null; then
  fail "Chromium browser installer does not create a browser-policy group" "$(cat "$setup_log")"
fi
grep -Fxq 'omarchy-install-chromium-copy-url:' "$setup_log" ||
  fail "Chromium browser installer registers the Copy URL host"
grep -Fxq 'omarchy-install-chromium-ytdlp:' "$setup_log" ||
  fail "Chromium browser installer registers the yt-dlp host"
grep -Fxq 'omarchy-theme-set-browser:' "$setup_log" ||
  fail "Chromium browser installer applies the current theme"
pass "Chromium browser installer restores the complete Omarchy setup"

: >"$install_log"
: >"$setup_log"
rm -f "$installed_dir/firefox"
if OMARCHY_TEST_SETUP_PATH="$test_tmp/missing" OMARCHY_TEST_REAL_BROWSER_INSTALL=true omarchy-default-browser --install firefox >/dev/null 2>&1; then
  fail "Firefox needs the installed app setup helper"
fi
[[ ! -s $install_log ]] || fail "Firefox stops before installing if setup is unavailable"
pass "Firefox stops before installing if setup is unavailable"
OMARCHY_TEST_REAL_BROWSER_INSTALL=true omarchy-default-browser --install firefox >/dev/null
[[ $(<"$install_log") == "pkg:firefox" ]] || fail "Firefox browser installer installs the package"
[[ $(omarchy-default-browser) == "firefox" ]] || fail "Firefox becomes the default after its full installer succeeds"
grep -Fxq 'sudo:install -d -m 0755 -o root -g root /usr/lib/firefox/distribution' "$setup_log" ||
  fail "Firefox browser installer creates its distribution directory"
grep -Fxq 'sudo:find /usr/lib/firefox/distribution -mindepth 1 -maxdepth 1 ! -user root -exec rm -rf -- {} +' "$setup_log" ||
  fail "Firefox browser installer drops non-root files from its distribution directory"
grep -Fxq "sudo:install -m 644 -o root -g root -T $ROOT/default/firefox/policies.json /usr/lib/firefox/distribution/policies.json" "$setup_log" ||
  fail "Firefox browser installer copies policies.json without following a destination symlink"
[[ -e $installed_dir/firefox ]] || fail "Firefox browser installer marks firefox installed"
pass "Firefox browser installer restores the complete Omarchy setup"

: >"$install_log"
: >"$setup_log"
rm -f "$installed_dir/zen-browser"
OMARCHY_TEST_REAL_BROWSER_INSTALL=true omarchy-default-browser --install zen >/dev/null
[[ $(<"$install_log") == "pkg:zen-browser-bin" ]] || fail "Zen browser installer installs the package"
[[ $(omarchy-default-browser) == "zen" ]] || fail "Zen becomes the default after its full installer succeeds"
grep -Fxq 'sudo:install -d -m 0755 -o root -g root /opt/zen-browser-bin/distribution' "$setup_log" ||
  fail "Zen browser installer creates its distribution directory"
grep -Fxq 'sudo:find /opt/zen-browser-bin/distribution -mindepth 1 -maxdepth 1 ! -user root -exec rm -rf -- {} +' "$setup_log" ||
  fail "Zen browser installer drops non-root files from its distribution directory"
grep -Fxq "sudo:install -m 644 -o root -g root -T $ROOT/default/firefox/policies.json /opt/zen-browser-bin/distribution/policies.json" "$setup_log" ||
  fail "Zen browser installer copies policies.json without following a destination symlink"
[[ -e $installed_dir/zen-browser ]] || fail "Zen browser installer marks zen-browser installed"
pass "Zen browser installer restores the complete Omarchy setup"

omarchy-default-browser zen
rm -f "$installed_dir/chromium"
if OMARCHY_TEST_REAL_BROWSER_INSTALL=true OMARCHY_TEST_INSTALL_FAIL=true \
  omarchy-default-browser --install chromium >"$test_tmp/browser-package-failure" 2>&1; then
  fail "failed Chromium package installation returns an error"
fi
[[ $(omarchy-default-browser) == "zen" ]] || fail "failed Chromium package installation preserves the default browser"
[[ ! -e $installed_dir/chromium ]] || fail "failed Chromium package installation does not mark it installed"
pass "failed Chromium package installation preserves the current default"

if OMARCHY_TEST_REAL_BROWSER_INSTALL=true OMARCHY_TEST_SETUP_FAIL=sudo \
  omarchy-default-browser --install chromium >"$test_tmp/browser-install-failure" 2>&1; then
  fail "failed Chromium setup returns an error"
fi
[[ $(omarchy-default-browser) == "zen" ]] || fail "failed Chromium setup preserves the default browser"
grep -Fq 'Installing Chromium' "$test_tmp/browser-install-failure" ||
  fail "failed Chromium setup keeps progress visible in the terminal"
pass "failed Chromium setup preserves the current default"

for entry in "${terminal_cases[@]}"; do
  read -r selection desktop_id <<<"$entry"
  rm -f "$installed_dir/$selection"
  : >"$install_log"
  omarchy-default-terminal --install "$selection"
  [[ $(<"$install_log") == "terminal:$selection" ]] || fail "$selection uses the terminal installer"
  [[ $(tail -n 1 "$test_home/.config/xdg-terminals.list") == "$desktop_id" ]] ||
    fail "$selection becomes the default terminal after installation"
done
pass "terminal defaults install every missing terminal before selection"

rm -f "$installed_dir/ghostty"
if OMARCHY_TEST_REAL_TERMINAL_INSTALL=true OMARCHY_TEST_INSTALL_FAIL=true \
  omarchy-default-terminal --install ghostty >"$test_tmp/terminal-install-failure" 2>&1; then
  fail "failed terminal installation returns an error"
fi
[[ $(tail -n 1 "$test_home/.config/xdg-terminals.list") == "kitty.desktop" ]] ||
  fail "failed terminal installation preserves the default terminal"
pass "failed terminal installation preserves the current default"

for entry in "${editor_cases[@]}"; do
  read -r selection command installer <<<"$entry"
  rm -f "$installed_dir/$command"
  : >"$install_log"
  omarchy-default-editor --install "$selection"
  [[ $(<"$install_log") == "$installer" ]] || fail "$selection uses its editor installer"
  [[ $(omarchy-default-editor) == "$command" ]] || fail "$selection becomes the default editor after installation"
done
pass "editor defaults install every missing editor before selection"

previous_editor=$(omarchy-default-editor)
rm -f "$installed_dir/helix"
if OMARCHY_TEST_REAL_EDITOR_INSTALL=true OMARCHY_TEST_INSTALL_FAIL=true \
  omarchy-default-editor --install helix >"$test_tmp/editor-install-failure" 2>&1; then
  fail "failed editor installation returns an error"
fi
[[ $(omarchy-default-editor) == "$previous_editor" ]] || fail "failed editor installation preserves the default editor"
pass "failed editor installation preserves the current default"

: >"$install_log"
: >"$terminal_log"
omarchy-default-browser zen
omarchy-default-terminal kitty
omarchy-default-editor nvim
[[ ! -s $install_log && ! -s $terminal_log ]] || fail "installed defaults skip installation"
pass "installed defaults are selected immediately"

# The bundled extensions reach each browser through copies taken at setup that
# go stale when an extension or its id changes. Picking an installed Chrome
# repairs its root-owned policy in a terminal where sudo can prompt; the other
# browsers repair their own files on the spot; current ones are left alone.
touch "$installed_dir/google-chrome-stable" "$installed_dir/chromium"
: >"$terminal_log"
: >"$setup_log"
OMARCHY_TEST_BROWSER_EXTENSIONS_STALE=true omarchy-default-browser chrome
mapfile -d '' -t terminal_args <"$terminal_log"
[[ ${terminal_args[*]} == "omarchy-default-browser --install chrome" ]] ||
  fail "an installed Chrome with stale extensions opens its repair in a terminal"
OMARCHY_TEST_BROWSER_EXTENSIONS_STALE=true omarchy-default-browser --install chrome
grep -Fxq 'omarchy-install-browser-extensions:chrome' "$setup_log" ||
  fail "an installed Chrome with stale extensions reinstalls them"
[[ $(omarchy-default-browser) == "chrome" ]] || fail "Chrome becomes the default after its extensions are repaired"
: >"$terminal_log"
: >"$setup_log"
OMARCHY_TEST_BROWSER_EXTENSIONS_STALE=true omarchy-default-browser chromium
[[ ! -s $terminal_log ]] || fail "an installed Chromium with stale extensions repairs them without a terminal"
grep -Fxq 'omarchy-install-browser-extensions:chromium' "$setup_log" ||
  fail "an installed Chromium with stale extensions reinstalls them"
[[ $(omarchy-default-browser) == "chromium" ]] || fail "Chromium becomes the default after its extensions are repaired"
: >"$setup_log"
omarchy-default-browser chrome
[[ ! -s $terminal_log && ! -s $setup_log ]] || fail "an installed browser with current extensions is selected immediately"
pass "picking a Chromium-based browser repairs its bundled extensions when they are stale"

# Picking an editor points every text type at the editor handler in the
# user's mimeapps.list, replacing what was there and keeping everything else.
mimeapps="$test_home/.config/mimeapps.list"
dotfiles_list="$test_tmp/dotfiles-mimeapps.list"
printf '[Added Associations]\ntext/plain=nvim.desktop;\n\n[Default Applications]\nimage/png=omaview.desktop\ntext/plain=nvim.desktop\ntext/x-tex=code.desktop\n' >"$dotfiles_list"
ln -sf "$dotfiles_list" "$mimeapps"
omarchy-default-editor vim
handler_types=$(sed -n 's/^MimeType=//p' "$ROOT/applications/omarchy-launch-editor.desktop" | tr ';' '\n' | sed '/^$/d')
while read -r type; do
  [[ $(grep -cxF "$type=omarchy-launch-editor.desktop" "$mimeapps") == 1 ]] || fail "picking an editor points $type at the editor handler once"
done <<<"$handler_types"
! grep -qxF "text/plain=nvim.desktop" "$mimeapps" || fail "picking an editor replaces the old text/plain default"
! grep -qxF "text/x-tex=code.desktop" "$mimeapps" || fail "picking an editor replaces an app chosen for a text type"
grep -qxF "image/png=omaview.desktop" "$mimeapps" || fail "picking an editor keeps other types' defaults"
grep -qxF "text/plain=nvim.desktop;" "$mimeapps" || fail "picking an editor leaves added associations alone"
[[ -L $mimeapps ]] || fail "picking an editor keeps a symlinked mimeapps.list a symlink"
[[ -f $test_home/.local/share/applications/omarchy-launch-editor.desktop ]] || fail "picking an editor installs the editor handler"
pass "picking an editor opens text files in it from every app"

# The migration keeps a type the user pointed elsewhere themselves, and
# replaces Omarchy's own past defaults.
rm -f "$mimeapps"
printf '[Default Applications]\ntext/plain=nvim.desktop\ntext/xml=plain.desktop\ntext/x-tex=code.desktop\n' >"$mimeapps"
omarchy-cmd-editor-mimetypes --unless-chosen
grep -qxF "text/plain=omarchy-launch-editor.desktop" "$mimeapps" || fail "the migration replaces Neovim, the old default"
grep -qxF "text/xml=omarchy-launch-editor.desktop" "$mimeapps" || fail "the migration replaces Plain, the newer default"
grep -qxF "text/x-tex=code.desktop" "$mimeapps" || fail "the migration keeps a type the user chose"
! grep -qxF "text/x-tex=omarchy-launch-editor.desktop" "$mimeapps" || fail "the migration doesn't add a second default for a chosen type"
mkdir -p "$test_home/.local/share/applications"
printf '[Default Applications]\ntext/x-java=code.desktop\ntext/x-tcl=nvim.desktop\n' >"$test_home/.local/share/applications/mimeapps.list"
printf '[Default Applications]\n' >"$mimeapps"
omarchy-cmd-editor-mimetypes --unless-chosen
! grep -q "^text/x-java=" "$mimeapps" || fail "the migration keeps a choice saved in the older list"
grep -qxF "text/x-tcl=omarchy-launch-editor.desktop" "$mimeapps" || fail "the migration replaces Neovim saved in the older list"
rm -f "$test_home/.local/share/applications/mimeapps.list"
pass "the migration keeps the user's own choices"

# Values are ;-separated lists and keys may have spaces around "=", as GLib
# writes and reads them; a choice in ~/.config outranks the older list's.
printf '[Default Applications]\ntext/x-java=code.desktop\n' >"$test_home/.local/share/applications/mimeapps.list"
printf '[Default Applications]\ntext/plain=nvim.desktop;\ntext/xml = code.desktop;\ntext/x-java=omarchy-launch-editor.desktop\n' >"$mimeapps"
omarchy-cmd-editor-mimetypes --unless-chosen
grep -qxF "text/plain=omarchy-launch-editor.desktop" "$mimeapps" || fail "the migration reads a ;-ended old default as Omarchy's"
! grep -qxF "text/plain=nvim.desktop;" "$mimeapps" || fail "the migration replaces a ;-ended old default"
grep -qxF "text/xml = code.desktop;" "$mimeapps" || fail "the migration keeps a spaced choice"
! grep -qxF "text/xml=omarchy-launch-editor.desktop" "$mimeapps" || fail "the migration adds nothing above a spaced choice"
grep -qxF "text/x-java=omarchy-launch-editor.desktop" "$mimeapps" || fail "a choice in ~/.config outranks the older list's"
omarchy-default-editor vim
grep -qxF "text/xml=omarchy-launch-editor.desktop" "$mimeapps" || fail "picking an editor replaces a spaced line"
[[ $(grep -c "^text/xml *=" "$mimeapps") == 1 ]] || fail "picking an editor leaves one text/xml line"
rm -f "$test_home/.local/share/applications/mimeapps.list"
pass "the migration reads mimeapps.list the way GLib does"

# A CRLF list with a spaced header: one defaults section, and the user's
# choice in it kept.
printf ' [Default Applications] \r\ntext/plain=code.desktop;\r\ntext/xml=nvim.desktop\r\n' >"$mimeapps"
omarchy-cmd-editor-mimetypes --unless-chosen
[[ $(grep -c "Default Applications" "$mimeapps") == 1 ]] || fail "a CRLF list keeps one defaults section"
grep -q "^text/plain=code.desktop;" "$mimeapps" || fail "a CRLF list keeps the user's choice"
! grep -qx "text/plain=omarchy-launch-editor.desktop" "$mimeapps" || fail "a CRLF list gets no handler line over a choice"
grep -qx "text/xml=omarchy-launch-editor.desktop" "$mimeapps" || fail "a CRLF list's old default moves to the handler"
! grep -q "^text/xml=nvim.desktop" "$mimeapps" || fail "a CRLF list's old default line is replaced"
pass "the migration reads CRLF lists and spaced headers"

# A type set twice is whatever its last line says, as GLib reads it.
printf '[Default Applications]\ntext/plain=code.desktop\ntext/plain=nvim.desktop\ntext/css=nvim.desktop\ntext/css=code.desktop\n' >"$mimeapps"
omarchy-cmd-editor-mimetypes --unless-chosen
grep -qxF "text/plain=omarchy-launch-editor.desktop" "$mimeapps" || fail "a type whose last line is the old default moves to the handler"
! grep -q "^text/plain=code.desktop" "$mimeapps" || fail "an earlier line of a type doesn't count as a choice"
grep -qxF "text/css=code.desktop" "$mimeapps" || fail "a type whose last line is a choice keeps it"
! grep -qxF "text/css=omarchy-launch-editor.desktop" "$mimeapps" || fail "a chosen type gets no handler line"
pass "the migration reads a repeated type by its last line"

# A type and its alias are one type: a choice under either name holds both.
printf '[Default Applications]\napplication/xml=code.desktop\napplication/yaml=nvim.desktop\n' >"$mimeapps"
omarchy-cmd-editor-mimetypes --unless-chosen
grep -qxF "application/xml=code.desktop" "$mimeapps" || fail "a choice for a type is kept"
! grep -qxF "text/xml=omarchy-launch-editor.desktop" "$mimeapps" || fail "its alias gets no handler line over the choice"
grep -qxF "application/x-yaml=omarchy-launch-editor.desktop" "$mimeapps" || fail "an old default under an alias moves to the handler"
! grep -q "^application/yaml=nvim.desktop" "$mimeapps" || fail "the old default's alias line is replaced"
pass "the migration treats a type and its aliases as one"

# Among a type's names, the one listed first decides, as GLib reads it.
printf '[Default Applications]\napplication/xml=code.desktop\ntext/xml=plain.desktop\n' >"$mimeapps"
omarchy-cmd-editor-mimetypes --unless-chosen
grep -qxF "application/xml=code.desktop" "$mimeapps" || fail "the first-listed name's choice is kept"
! grep -qxF "text/xml=omarchy-launch-editor.desktop" "$mimeapps" || fail "no handler line over the first-listed choice"
pass "the migration reads a type's names in the order GLib does"

# The desktop's own list is read first: picking an editor clears its text
# types and keeps the rest, while the migration leaves it alone.
desktop_list="$test_home/.config/hyprland-mimeapps.list"
printf '[Default Applications]\nx-scheme-handler/https=omarchy-browser.desktop\ntext/plain=code.desktop\n' >"$desktop_list"
omarchy-cmd-editor-mimetypes --unless-chosen
grep -qxF "text/plain=code.desktop" "$desktop_list" || fail "the migration leaves the desktop's own list alone"
omarchy-default-editor vim
! grep -q "^text/plain" "$desktop_list" || fail "picking an editor clears a text type from the desktop's own list"
grep -qxF "x-scheme-handler/https=omarchy-browser.desktop" "$desktop_list" || fail "picking an editor keeps the desktop list's other lines"
rm -f "$desktop_list"
ln -s "$mimeapps" "$desktop_list"
omarchy-default-editor vim
grep -qxF "text/plain=omarchy-launch-editor.desktop" "$mimeapps" || fail "a desktop list linked to mimeapps.list keeps the handler"
rm -f "$desktop_list"
printf '[Default Applications]\ntext/x-sh=code.desktop\n' >"$desktop_list"
omarchy-default-editor vim
! grep -q "^text/x-sh" "$desktop_list" || fail "picking an editor clears an alias from the desktop's own list"
rm -f "$desktop_list"
pass "picking an editor wins over the desktop's own list"

# New installs ship the same types pointed at the handler.
shipped=$(sed -n 's/=omarchy-launch-editor\.desktop$//p' "$ROOT/default/applications/mimeapps.list" | sort)
[[ $shipped == $(sort <<<"$handler_types") ]] || fail "the shipped mimeapps.list points the handler's types at it"
pass "new installs open text files in the default editor"

previous_editor=$(omarchy-default-editor)
rm -f "$installed_dir/vim"
if OMARCHY_TEST_INSTALL_FAIL=true omarchy-default-editor --install vim >"$test_tmp/install-failure" 2>&1; then
  fail "failed default installation returns an error"
fi
[[ $(omarchy-default-editor) == "$previous_editor" ]] || fail "failed installation preserves the default"
pass "failed installation preserves the current default"

# Fast-path default terminal query answers directly from xdg-terminals.list
# without invoking xdg-terminal-exec, and falls back when a desktop-specific
# list is present.
cat >"$mock_bin/xdg-terminal-exec" <<SH
#!/bin/bash
printf 'called\n' >>"$test_tmp/xdg-term-calls"
printf 'Alacritty.desktop\n'
SH
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/kitty"
chmod +x "$mock_bin/xdg-terminal-exec" "$mock_bin/kitty"
printf '# comment\nkitty.desktop\n' >"$test_home/.config/xdg-terminals.list"
: >"$test_tmp/xdg-term-calls"
[[ $(XDG_CURRENT_DESKTOP=Hyprland omarchy-default-terminal) == "kitty" ]] ||
  fail "default terminal fast path reads kitty from xdg-terminals.list"
[[ ! -s $test_tmp/xdg-term-calls ]] ||
  fail "default terminal fast path avoids spawning xdg-terminal-exec"
printf 'custom.desktop\n' >"$test_home/.config/hyprland-xdg-terminals.list"
[[ $(XDG_CURRENT_DESKTOP=Hyprland omarchy-default-terminal) == "alacritty" ]] ||
  fail "default terminal falls back to xdg-terminal-exec for desktop-specific lists"
[[ -s $test_tmp/xdg-term-calls ]] ||
  fail "default terminal invokes xdg-terminal-exec when a desktop-specific list exists"
rm -f "$test_home/.config/hyprland-xdg-terminals.list"
pass "default terminal fast path answers standard configs and falls back cleanly"

# Snapdragon video-decode setup configures ANGLE GLES-EGL plus AcceleratedVideoDecoder
# and PreferV4L2VideoAcceleration, preserves user --use-angle choices, is idempotent,
# and is a no-op on non-Qualcomm hosts.
vdec_bin="$test_tmp/vdec-bin"
vdec_home="$test_tmp/vdec-home"
mkdir -p "$vdec_bin" "$vdec_home/.config"
cat >"$vdec_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${MOCK_QUALCOMM:-0} == 1 ]]
SH
chmod +x "$vdec_bin/omarchy-hw-aarch64-qualcomm"

vdec_chromium_conf="$vdec_home/.config/chromium-flags.conf"
vdec_chrome_conf="$vdec_home/.config/chrome-flags.conf"
printf '# comment\n--enable-features=TouchpadOverscrollHistoryNavigation\n' >"$vdec_chromium_conf"
printf -- '--use-angle=vulkan\n' >"$vdec_chrome_conf"

HOME="$vdec_home" PATH="$vdec_bin:$ROOT/bin:$PATH" MOCK_QUALCOMM=0 "$ROOT/bin/omarchy-install-video-decode"
! grep -Fq 'PreferV4L2VideoAcceleration' "$vdec_chromium_conf" ||
  fail "non-Qualcomm host must not add V4L2 feature flags"
! grep -Fq -- '--use-angle=gles-egl' "$vdec_chromium_conf" ||
  fail "non-Qualcomm host must not add ANGLE flag"

HOME="$vdec_home" PATH="$vdec_bin:$ROOT/bin:$PATH" MOCK_QUALCOMM=1 "$ROOT/bin/omarchy-install-video-decode"
grep -Fqx -- '--use-angle=gles-egl' "$vdec_chromium_conf" ||
  fail "Qualcomm host adds --use-angle=gles-egl when unset" "$(cat "$vdec_chromium_conf")"
grep -Fqx -- '--ignore-gpu-blocklist' "$vdec_chromium_conf" ||
  fail "Qualcomm host adds --ignore-gpu-blocklist when unset" "$(cat "$vdec_chromium_conf")"
grep -Fqx -- '--enable-features=TouchpadOverscrollHistoryNavigation,AcceleratedVideoDecoder,PreferV4L2VideoAcceleration,VaapiIgnoreDriverChecks' "$vdec_chromium_conf" ||
  fail "Qualcomm host appends AcceleratedVideoDecoder, PreferV4L2VideoAcceleration, and VaapiIgnoreDriverChecks" "$(cat "$vdec_chromium_conf")"
grep -Fqx -- '--use-angle=vulkan' "$vdec_chrome_conf" ||
  fail "existing --use-angle choice is preserved" "$(cat "$vdec_chrome_conf")"
! grep -Fq -- '--use-angle=gles-egl' "$vdec_chrome_conf" ||
  fail "existing --use-angle choice must not get a second --use-angle flag" "$(cat "$vdec_chrome_conf")"
grep -Fqx -- '--ignore-gpu-blocklist' "$vdec_chrome_conf" ||
  fail "chrome-flags.conf gets --ignore-gpu-blocklist" "$(cat "$vdec_chrome_conf")"
grep -Fqx -- '--enable-features=AcceleratedVideoDecoder,PreferV4L2VideoAcceleration,VaapiIgnoreDriverChecks' "$vdec_chrome_conf" ||
  fail "chrome-flags.conf gets video-decode and VA-API driver check features" "$(cat "$vdec_chrome_conf")"

vdec_before=$(cat "$vdec_chromium_conf")
HOME="$vdec_home" PATH="$vdec_bin:$ROOT/bin:$PATH" MOCK_QUALCOMM=1 "$ROOT/bin/omarchy-install-video-decode"
[[ $(cat "$vdec_chromium_conf") == "$vdec_before" ]] ||
  fail "omarchy-install-video-decode must be idempotent" "$(cat "$vdec_chromium_conf")"
pass "Snapdragon video-decode setup configures V4L2 features idempotently"

# Chromium's VA-API H.264 encoder writes key frames that receivers drop on Mesa
# radeonsi, so the shipped flags leave it off and the encoder is only turned on
# where the GPU driver writes SPS/PPS before the IDR.
enc_root="$test_tmp/enc"
mkdir -p "$enc_root"
for gpu in amd intel; do
  mkdir -p "$enc_root/$gpu/pci/0000:01:00.0"
  printf '0x030000\n' >"$enc_root/$gpu/pci/0000:01:00.0/class"
done
printf '0x1002\n' >"$enc_root/amd/pci/0000:01:00.0/vendor"
printf '0x73df\n' >"$enc_root/amd/pci/0000:01:00.0/device"
printf '0x8086\n' >"$enc_root/intel/pci/0000:01:00.0/vendor"
printf '0x46a6\n' >"$enc_root/intel/pci/0000:01:00.0/device"

enc_home="$enc_root/home"
enc_chromium="$enc_home/.config/chromium-flags.conf"
enc_chrome="$enc_home/.config/chrome-flags.conf"
reset_encoder_flags() {
  mkdir -p "$enc_home/.config"
  printf -- '--ozone-platform=wayland\n--enable-features=OverlayScrollbar,AcceleratedVideoEncoder # keep\n' >"$enc_chromium"
  printf -- '--force-dark-mode\n' >"$enc_chrome"
}
run_encoder_setup() {
  HOME="$enc_home" XDG_CONFIG_HOME="$enc_home/.config" PATH="$ROOT/bin:$PATH" \
    OMARCHY_PCI_DEVICES_PATH="$enc_root/$1/pci" "$ROOT/bin/omarchy-install-video-encode"
}

reset_encoder_flags
run_encoder_setup amd || fail "AMD: the video encoder setup succeeds"
grep -Fxq -- '--enable-features=OverlayScrollbar # keep' "$enc_chromium" ||
  fail "AMD: the hardware encoder is removed and the rest of the line kept" "$(<"$enc_chromium")"
if grep -Fq 'AcceleratedVideoEncoder' "$enc_chrome"; then
  fail "AMD: the hardware encoder is not added where it was absent" "$(<"$enc_chrome")"
fi
pass "AMD GPUs drop Chromium's hardware video encoder"

# Chromium passes every --enable-features= switch it finds, so a switch the
# migration leaves behind still turns the encoder back on.
printf -- '--enable-features=OverlayScrollbar,AcceleratedVideoEncoder --enable-features=TouchpadOverscrollHistoryNavigation,AcceleratedVideoEncoder\n' >"$enc_chromium"
run_encoder_setup amd || fail "AMD: the video encoder setup succeeds with repeated switches"
if grep -Fq 'AcceleratedVideoEncoder' "$enc_chromium"; then
  fail "AMD: every --enable-features switch is rewritten" "$(<"$enc_chromium")"
fi
pass "AMD GPUs drop the hardware encoder from repeated --enable-features switches"

# Dropping a switch must not join the arguments on either side of it.
printf -- '--ozone-platform=wayland --enable-features=AcceleratedVideoEncoder --disable-gpu\n' >"$enc_chromium"
run_encoder_setup amd || fail "AMD: the video encoder setup succeeds with a sandwiched switch"
grep -Fxq -- '--ozone-platform=wayland --disable-gpu' "$enc_chromium" ||
  fail "AMD: removing a switch keeps its neighbouring arguments separate" "$(<"$enc_chromium")"

# The browser launchers read XDG_CONFIG_HOME, so that is the directory to edit.
xdg_dir="$enc_root/xdg"
mkdir -p "$xdg_dir"
printf -- '--enable-features=AcceleratedVideoEncoder\n' >"$xdg_dir/chromium-flags.conf"
HOME="$enc_home" XDG_CONFIG_HOME="$xdg_dir" PATH="$ROOT/bin:$PATH" \
  OMARCHY_PCI_DEVICES_PATH="$enc_root/amd/pci" "$ROOT/bin/omarchy-install-video-encode"
if grep -Fq 'AcceleratedVideoEncoder' "$xdg_dir/chromium-flags.conf"; then
  fail "AMD: the flags file under a custom XDG_CONFIG_HOME is edited" "$(<"$xdg_dir/chromium-flags.conf")"
fi
pass "AMD GPUs drop the hardware encoder from the XDG_CONFIG_HOME the browser reads"

reset_encoder_flags
run_encoder_setup intel || fail "Intel: the video encoder setup succeeds"
grep -Fxq -- '--enable-features=OverlayScrollbar,AcceleratedVideoEncoder # keep' "$enc_chromium" ||
  fail "Intel: the hardware encoder stays on" "$(<"$enc_chromium")"
grep -Fxq -- '--enable-features=AcceleratedVideoEncoder' "$enc_chrome" ||
  fail "Intel: the hardware encoder is added when missing" "$(<"$enc_chrome")"

enc_before=$(<"$enc_chromium")
run_encoder_setup intel || fail "Intel: the video encoder setup succeeds twice"
[[ $(<"$enc_chromium") == "$enc_before" ]] ||
  fail "the video encoder setup is idempotent" "$(<"$enc_chromium")"
pass "other GPUs keep Chromium's hardware video encoder on, idempotently"

# Use Chromium's xargs split to compare the arguments after rewriting.
assert_chromium_flag_words() {
  local input=$1 expected=$2 actual
  printf '%s\n' "$input" >"$enc_chromium"
  run_encoder_setup amd >/dev/null || fail "AMD: the video encoder setup succeeds for $input"
  actual=$(grep -vE '^[[:space:]]*(#|$)' "$enc_chromium" | xargs -r printf '%s\n') ||
    fail "AMD: the rewritten Chromium flags parse" "$(<"$enc_chromium")"
  [[ $actual == "$expected" ]] ||
    fail "AMD: keeps Chromium's other arguments when rewriting $input" "got: $actual"
}

assert_chromium_flag_words '--enable-features=OverlayScrollbar,\ AcceleratedVideoEncoder' \
  '--enable-features=OverlayScrollbar'
assert_chromium_flag_words '"--enable-features=Example:param/with space,AcceleratedVideoEncoder"' \
  '--enable-features=Example:param/with space'
assert_chromium_flag_words $'--enable-features=Example:param/a\\"b,AcceleratedVideoEncoder\n--no-first-run' \
  $'--enable-features=Example:param/a"b\n--no-first-run'
assert_chromium_flag_words '--enable-features=Example:param/a\\b,AcceleratedVideoEncoder' \
  '--enable-features=Example:param/a\b'
assert_chromium_flag_words "--enable-features=Example:param/a\\'b,AcceleratedVideoEncoder" \
  "--enable-features=Example:param/a'b"
assert_chromium_flag_words '--enable-features=OverlayScrollbar # note --enable-features=AcceleratedVideoEncoder' \
  $'--enable-features=OverlayScrollbar\n#\nnote\n--enable-features='
pass "AMD GPUs remove the encoder while preserving Chromium launcher arguments"

# An unreadable flags file must not stop the setup or the next migration.
printf -- '--enable-features=AcceleratedVideoEncoder\n' >"$enc_chromium"
chmod 000 "$enc_chromium"
if [[ ! -r $enc_chromium ]]; then
  run_encoder_setup amd >"$enc_root/skipped.log" 2>&1 ||
    fail "AMD: an unreadable flags file only warns" "$(<"$enc_root/skipped.log")"
  grep -Fq 'the file is not readable' "$enc_root/skipped.log" ||
    fail "AMD: logs why the flags file was skipped" "$(<"$enc_root/skipped.log")"
fi
chmod 644 "$enc_chromium"

# The Chromium launcher drops whole-line comments and parses quotes with xargs.
enc_cases=(
  '--enable-features="OverlayScrollbar,AcceleratedVideoEncoder"|--enable-features=OverlayScrollbar'
  '--enable-features=OverlayScrollbar,"AcceleratedVideoEncoder"|--enable-features=OverlayScrollbar'
  '--enable-features=OverlayScrollbar,Accel"erated"VideoEncoder|--enable-features=OverlayScrollbar'
  "--enable-features=\"A B\",AcceleratedVideoEncoder|--enable-features='A B'"
  '--enable-features=AcceleratedVideoEncoder<Trial,OverlayScrollbar|--enable-features=OverlayScrollbar'
  '--enable-features=Other:X,AcceleratedVideoEncoder|--enable-features=Other:X'
  '--enable-features=OverlayScrollbar # keep AcceleratedVideoEncoder note|--enable-features=OverlayScrollbar # keep AcceleratedVideoEncoder note'
  '--load-extension="/a #b" --enable-features=AcceleratedVideoEncoder|--load-extension="/a #b"'
  '--ozone-platform=wayland --enable-features=AcceleratedVideoEncoder --disable-gpu|--ozone-platform=wayland --disable-gpu'
  '--enable-features=AcceleratedVideoEncoder # note|\# note'
  '--enable-features=X,AcceleratedVideoEncoder --enable-features=Y,AcceleratedVideoEncoder|--enable-features=X --enable-features=Y'
  '"--enable-features=AcceleratedVideoEncoder"|'
  "'--enable-features=AcceleratedVideoEncoder'|"
  '"--enable-features=OverlayScrollbar,AcceleratedVideoEncoder" --ozone-platform=wayland|--enable-features=OverlayScrollbar --ozone-platform=wayland'
  '"--enable-features=AcceleratedVideoEncoder" --disable-gpu|--disable-gpu'
)
for entry in "${enc_cases[@]}"; do
  printf '%s\n' "${entry%%|*}" >"$enc_chromium"
  run_encoder_setup amd >/dev/null || fail "AMD: the video encoder setup succeeds for ${entry%%|*}"
  [[ $(<"$enc_chromium") == "${entry#*|}" ]] ||
    fail "AMD: rewrites '${entry%%|*}' as the launcher reads it" "got: $(<"$enc_chromium")"
done
pass "AMD GPUs read flag values the way the launchers do, quotes and comments included"

# A read-only flags file the user chose must not fail the update, and one that
# already holds the wanted value is never written to and keeps its mtime.
printf -- '--enable-features=OverlayScrollbar\n' >"$enc_chromium"
chmod 444 "$enc_chromium"
run_encoder_setup amd >/dev/null || fail "AMD: a read-only flags file that needs no change succeeds"
[[ $(stat -c %a "$enc_chromium") == 444 ]] || fail "AMD: the read-only flags file keeps its mode"

chmod 644 "$enc_chromium"
printf -- '--enable-features=AcceleratedVideoEncoder\n' >"$enc_chromium"
chmod 444 "$enc_chromium"
run_encoder_setup amd >/dev/null || fail "AMD: a read-only flags file that needs a change only warns"
grep -Fq 'AcceleratedVideoEncoder' "$enc_chromium" ||
  fail "AMD: the unwritable flags file is left as the user had it" "$(<"$enc_chromium")"
chmod 644 "$enc_chromium"

printf -- '--enable-features=OverlayScrollbar\n--load-extension=/a\n' >"$enc_chromium"
touch -d '2020-01-01' "$enc_chromium"
enc_mtime=$(stat -c %Y "$enc_chromium")
run_encoder_setup amd >/dev/null || fail "AMD: an unchanged flags file succeeds"
[[ $(stat -c %Y "$enc_chromium") == "$enc_mtime" ]] ||
  fail "AMD: an unchanged flags file is not rewritten"
pass "AMD GPUs leave read-only and already-correct flags files alone"

# Each launcher reads its file its own way: Brave passes one whole line as one
# argument, so a comma-space list is valid there and must not be split. A later
# --enable-features switch replaces an earlier one, so an emptied last switch
# keeps an empty override instead of letting the earlier list take effect.
brave_flags="$enc_home/.config/brave-flags.conf"
printf -- '--enable-features=OverlayScrollbar, TouchpadOverscrollHistoryNavigation,AcceleratedVideoEncoder\n' >"$brave_flags"
run_encoder_setup amd >/dev/null || fail "AMD: a Brave flags file is rewritable"
[[ $(<"$brave_flags") == '--enable-features=OverlayScrollbar,TouchpadOverscrollHistoryNavigation' ]] ||
  fail "AMD: a Brave comma-space list keeps its other features" "$(<"$brave_flags")"

printf -- '--enable-features=OverlayScrollbar, TouchpadOverscrollHistoryNavigation\n' >"$brave_flags"
run_encoder_setup intel >/dev/null || fail "Intel: a Brave flags file is rewritable"
[[ $(<"$brave_flags") == '--enable-features=OverlayScrollbar,TouchpadOverscrollHistoryNavigation,AcceleratedVideoEncoder' ]] ||
  fail "Intel: the encoder is added to a Brave comma-space list" "$(<"$brave_flags")"

printf -- '--enable-features=Vulkan\n--enable-features=AcceleratedVideoEncoder\n' >"$enc_chromium"
run_encoder_setup amd >/dev/null || fail "AMD: the switch-precedence case is rewritable"
[[ $(<"$enc_chromium") == $'--enable-features=Vulkan\n--enable-features=' ]] ||
  fail "AMD: emptying the last switch keeps an empty override" "$(<"$enc_chromium")"

printf -- '--enable-features=Vulkan\n--enable-features=\n' >"$enc_chromium"
run_encoder_setup amd >/dev/null || fail "AMD: an already-empty override is left alone"
[[ $(<"$enc_chromium") == $'--enable-features=Vulkan\n--enable-features=' ]] ||
  fail "AMD: an already-empty final switch is not deleted" "$(<"$enc_chromium")"
pass "AMD GPUs read each launcher's file its own way and keep switch precedence"

# Quotes the non-shell launchers pass through literally bind to the first and
# last name only, so a quoted list still enables a name in the middle. The word
# parser must also split on tabs, as the launchers' unquoted expansion does.
printf -- '--enable-features="OverlayScrollbar,AcceleratedVideoEncoder,Vulkan"\n' >"$brave_flags"
run_encoder_setup amd >/dev/null || fail "AMD: a quoted Brave list is rewritable"
[[ $(<"$brave_flags") == '--enable-features="OverlayScrollbar,Vulkan"' ]] ||
  fail "AMD: the encoder in the middle of a quoted Brave list is dropped" "$(<"$brave_flags")"

printf -- '--enable-features="OverlayScrollbar,Vulkan"\n' >"$brave_flags"
run_encoder_setup intel >/dev/null || fail "Intel: a quoted Brave list is rewritable"
[[ $(<"$brave_flags") == '--enable-features="OverlayScrollbar,Vulkan",AcceleratedVideoEncoder' ]] ||
  fail "Intel: the encoder is added to a quoted Brave list" "$(<"$brave_flags")"

printf -- '--enable-features=OverlayScrollbar,AcceleratedVideoEncoder\n--enable-features=AcceleratedVideoEncoder\t--disable-gpu\n' >"$enc_chrome"
run_encoder_setup amd >/dev/null || fail "AMD: a tab-separated Chrome line is rewritable"
[[ $(<"$enc_chrome") == $'--enable-features=OverlayScrollbar\n--enable-features= --disable-gpu' ]] ||
  fail "AMD: a tab still separates two switches" "$(<"$enc_chrome")"

printf -- '--enable-features="OverlayScrollbar,AcceleratedVideoEncoder,Vulkan"\n' >"$enc_chrome"
run_encoder_setup amd >/dev/null || fail "AMD: a quoted Chrome list is rewritable"
[[ $(<"$enc_chrome") == '--enable-features="OverlayScrollbar,Vulkan"' ]] ||
  fail "AMD: the encoder in the middle of a quoted Chrome list is dropped" "$(<"$enc_chrome")"
pass "AMD GPUs follow literal quotes and tab-separated switches"
