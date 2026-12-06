#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
system_services="$test_tmp/usr/share/dbus-1/services"
mkdir -p "$mock_bin" "$system_services" "$test_tmp/home"

export OMARCHY_PATH="$ROOT"
export HOME="$test_tmp/home"
export XDG_DATA_HOME="$test_tmp/data"
export OMARCHY_TEST_MIME_FILE="$test_tmp/inode-directory"
export OMARCHY_TEST_LAUNCH_LOG="$test_tmp/launch-log"
export OMARCHY_TEST_NOTIFY_LOG="$test_tmp/notify-log"
export OMARCHY_TEST_SYSTEM_SERVICES="$system_services"
export OMARCHY_TEST_SHOWITEMS_LOG="$test_tmp/showitems-log"
user_service="$XDG_DATA_HOME/dbus-1/services/org.freedesktop.FileManager1.service"

cat >"$mock_bin/xdg-mime" <<'SH'
#!/bin/bash
case $1 in
query) [[ -f $OMARCHY_TEST_MIME_FILE ]] && cat "$OMARCHY_TEST_MIME_FILE" ;;
default) printf '%s\n' "$2" >"$OMARCHY_TEST_MIME_FILE" ;;
esac
SH

cat >"$mock_bin/uwsm-app" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_LAUNCH_LOG"
SH

cat >"$mock_bin/pacman" <<'SH'
#!/bin/bash
case $1 in
-Qql)
  case $2 in
  nautilus) echo "$OMARCHY_TEST_SYSTEM_SERVICES/org.freedesktop.FileManager1.service" ;;
  thunar) echo "$OMARCHY_TEST_SYSTEM_SERVICES/org.xfce.Thunar.FileManager1.service" ;;
  flea) echo "$OMARCHY_TEST_SYSTEM_SERVICES/com.thisisgm.flea.FileManager1.service" ;;
  esac
  ;;
-Sw)
  [[ ${OMARCHY_TEST_DOWNLOAD_FAIL:-false} != "true" ]]
  ;;
*)
  exit 1
  ;;
esac
SH

cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
"$@"
SH

cat >"$mock_bin/omarchy-cmd-terminal-cwd" <<'SH'
#!/bin/bash
echo "/tmp/a dir"
SH

cat >"$mock_bin/omarchy-i18n" <<'SH'
#!/bin/bash
case $1 in
default.filemanagerSet) printf '%s is now the default file manager\n' "$2" ;;
default.filemanagerClosePrevious) printf 'Close the running file manager for Show in folder to switch\n' ;;
*) printf '%s\n' "$1" ;;
esac
SH

cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$OMARCHY_TEST_NOTIFY_LOG"
SH

cat >"$mock_bin/busctl" <<'SH'
#!/bin/bash
if [[ $* == *"GetConnectionUnixProcessID s org.freedesktop.FileManager1"* && -n ${OMARCHY_TEST_OWNER_PID:-} ]]; then
  printf 'u %s\n' "$OMARCHY_TEST_OWNER_PID"
elif [[ $* == *"ShowItems"* ]]; then
  printf '%s\n' "$*" >"$OMARCHY_TEST_SHOWITEMS_LOG"
  [[ ${OMARCHY_TEST_SHOWITEMS_FAIL:-false} != "true" ]]
fi
SH

cat >"$mock_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
if [[ ${OMARCHY_TEST_ADD_FAIL:-false} == "true" && $1 == "${OMARCHY_TEST_FAIL_PKG:-}" ]]; then
  exit 1
fi
dir=$(dirname "$0")
printf '#!/bin/bash\nexit 0\n' >"$dir/$1"
chmod +x "$dir/$1"
SH

cat >"$mock_bin/omarchy-pkg-drop" <<'SH'
#!/bin/bash
dir=$(dirname "$0")
rm -f "$dir/$1"
SH

cat >"$mock_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
dir=$(dirname "$0")
[[ -x $dir/$1 ]]
SH

cat >"$mock_bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
dir=$(dirname "$0")
[[ ! -x $dir/$1 ]]
SH

for command in setsid folio nautilus thunar flea nemo; do
  printf '#!/bin/bash\n[[ ${0##*/} == "setsid" ]] && exec "$@"\nexit 0\n' >"$mock_bin/$command"
done
chmod +x "$mock_bin"/*

export PATH="$mock_bin:$ROOT/bin:$PATH"

printf '[D-BUS Service]\nName=org.freedesktop.FileManager1\nExec=/usr/bin/nautilus --gapplication-service\n' \
  >"$system_services/org.freedesktop.FileManager1.service"
printf '[D-BUS Service]\nName=org.freedesktop.FileManager1\nExec=/usr/bin/Thunar --daemon\n' \
  >"$system_services/org.xfce.Thunar.FileManager1.service"
printf '[D-BUS Service]\nName=org.freedesktop.FileManager1\nExec=/usr/lib/flea/flea-filemanager1\n' \
  >"$system_services/com.thisisgm.flea.FileManager1.service"

launched() {
  local expected
  printf -v expected '%s\n' -- "$@"
  [[ "$(<"$OMARCHY_TEST_LAUNCH_LOG")"$'\n' == "$expected" ]]
}

notified() {
  local expected
  printf -v expected '%s\n' "$*"
  [[ "$(<"$OMARCHY_TEST_NOTIFY_LOG")"$'\n' == "$expected" ]]
}

omarchy-launch-filemanager
launched folio.desktop "$HOME" || fail "an unset default launches Folio in the home directory" "$(<"$OMARCHY_TEST_LAUNCH_LOG")"
pass "an unset default launches Folio"

[[ $(omarchy-default-filemanager) == "folio" ]] || fail "an unset default reads as Folio"
omarchy-default-filemanager thunar
[[ $(omarchy-default-filemanager) == "thunar" ]] || fail "choosing Thunar makes it the inode/directory default"
notified "-g  Thunar is now the default file manager" || fail "choosing Thunar sends notification with glyph"

omarchy-launch-filemanager "/tmp/a dir"
launched thunar.desktop "/tmp/a dir" || fail "the launcher opens the chosen desktop entry at the directory" "$(<"$OMARCHY_TEST_LAUNCH_LOG")"
omarchy-launch-filemanager-cwd
launched thunar.desktop "/tmp/a dir" || fail "the cwd launcher passes the terminal's directory"
omarchy-launch-files
launched thunar.desktop "$HOME" || fail "the Files launcher follows the default"
omarchy-launch-files-cwd
launched thunar.desktop "/tmp/a dir" || fail "the Files cwd launcher follows the default"
omarchy-launch-nautilus
launched thunar.desktop "$HOME" || fail "the Nautilus launcher follows the default for bindings that still name it"
omarchy-launch-nautilus-cwd
launched thunar.desktop "/tmp/a dir" || fail "the Nautilus cwd launcher follows the default"
pass "every file manager launcher follows the chosen default"

grep -qx "# Written by omarchy-default-filemanager" "$user_service" ||
  fail "choosing Thunar writes a marked FileManager1 registration"
grep -qx "Exec=/usr/bin/Thunar --daemon" "$user_service" ||
  fail "the registration runs Thunar's own FileManager1 service"
pass "choosing Thunar claims FileManager1 for Thunar"

omarchy-default-filemanager nautilus
notified "-g  Nautilus is now the default file manager" || fail "choosing Nautilus sends notification with glyph"
grep -qx "# Written by omarchy-default-filemanager" "$user_service" ||
  fail "choosing Nautilus writes a marked FileManager1 registration"
grep -qx "Exec=/usr/bin/nautilus --gapplication-service" "$user_service" ||
  fail "the registration runs Nautilus's own FileManager1 service"
pass "choosing Nautilus claims FileManager1 for Nautilus"

omarchy-default-filemanager flea
[[ $(omarchy-default-filemanager) == "flea" ]] || fail "choosing Flea makes it the inode/directory default"
notified "-g  Flea is now the default file manager" || fail "choosing Flea sends notification with glyph"
omarchy-launch-filemanager "/tmp/a dir"
launched com.thisisgm.flea.desktop "/tmp/a dir" || fail "the launcher opens Flea at the directory" "$(<"$OMARCHY_TEST_LAUNCH_LOG")"
grep -qx "Exec=/usr/lib/flea/flea-filemanager1" "$user_service" || fail "choosing Flea runs Flea's own FileManager1 service"
omarchy-default-filemanager nautilus
grep -qx "Exec=/usr/bin/nautilus --gapplication-service" "$user_service" ||
  fail "choosing Nautilus after Flea takes FileManager1 back to Nautilus"
pass "Flea is a selectable file manager that takes over bindings and FileManager1 without touching Hyprland config"

omarchy-default-filemanager nemo
[[ $(omarchy-default-filemanager) == "nemo" ]] || fail "choosing Nemo makes it the inode/directory default"
[[ ! -e $user_service ]] || fail "choosing a file manager without a D-Bus service removes the registration Omarchy wrote"
pass "choosing a file manager with no D-Bus registration removes Omarchy's user service"

printf '# Written by another tool\n[D-BUS Service]\nName=org.freedesktop.FileManager1\nExec=/usr/lib/other\n' >"$user_service"
omarchy-default-filemanager thunar 2>/dev/null
grep -qx "Exec=/usr/lib/other" "$user_service" || fail "choosing Thunar leaves another tool's registration in place"
omarchy-default-filemanager nautilus 2>/dev/null
grep -qx "Exec=/usr/lib/other" "$user_service" || fail "choosing Nautilus leaves another tool's registration in place"
pass "a FileManager1 registration Omarchy did not write is never touched"

rm -f "$user_service"
omarchy-default-filemanager folio
[[ $(omarchy-default-filemanager) == "folio" ]] || fail "choosing Folio restores it as the inode/directory default"
notified "-g  Folio is now the default file manager" || fail "choosing Folio sends notification with glyph"
pass "choosing Folio restores Folio as the default file manager"

owner_pid=$(bash -c 'sleep 30 </dev/null >/dev/null 2>&1 & echo $!')
OMARCHY_TEST_OWNER_PID="$owner_pid" omarchy-default-filemanager thunar
kill -0 "$owner_pid" 2>/dev/null || fail "switching file managers leaves a running FileManager1 owner alive"
kill "$owner_pid" 2>/dev/null || true
notified "-g  Thunar is now the default file manager Close the running file manager for Show in folder to switch" ||
  fail "switching file managers while a previous owner is running explains when Show in folder will switch" "$(<"$OMARCHY_TEST_NOTIFY_LOG")"
pass "switching file managers leaves a running FileManager1 owner alive and explains the handoff"

# Installing a missing manager installs its package and sets it as default
rm -f "$mock_bin/dolphin"
omarchy-default-filemanager --install dolphin
[[ $(omarchy-default-filemanager) == "dolphin" ]] || fail "installing Dolphin makes it the default"
pass "omarchy-default-filemanager --install installs and selects a missing file manager"

# When installing Folio or Nautilus while the other is installed, the conflict is avoided by swapping
[[ -x $mock_bin/nautilus ]] || { printf '#!/bin/bash\nexit 0\n' >"$mock_bin/nautilus"; chmod +x "$mock_bin/nautilus"; }
rm -f "$mock_bin/folio"
omarchy-default-filemanager --install folio
[[ -x $mock_bin/folio && ! -x $mock_bin/nautilus ]] || fail "installing Folio drops conflicting Nautilus before adding Folio"
rm -f "$mock_bin/nautilus"
omarchy-default-filemanager --install nautilus
[[ -x $mock_bin/nautilus && ! -x $mock_bin/folio ]] || fail "installing Nautilus drops conflicting Folio before adding Nautilus"
pass "installing Folio or Nautilus swaps the conflicting package"

# Failed swap must not leave the user without a working file manager
if OMARCHY_TEST_DOWNLOAD_FAIL=true omarchy-default-filemanager --install folio >/dev/null 2>&1; then
  fail "download failure during Folio swap returns an error"
fi
[[ -x $mock_bin/nautilus && ! -x $mock_bin/folio ]] || fail "download failure leaves Nautilus installed before dropping it"

if OMARCHY_TEST_ADD_FAIL=true OMARCHY_TEST_FAIL_PKG=folio omarchy-default-filemanager --install folio >/dev/null 2>&1; then
  fail "install failure during Folio swap returns an error"
fi
[[ -x $mock_bin/nautilus && ! -x $mock_bin/folio ]] || fail "install failure after dropping Nautilus restores Nautilus"
pass "failed Folio/Nautilus swap preserves a working file manager"

# --select routes file selection through the configured default file manager
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/folio"
chmod +x "$mock_bin/folio"
sample_file="/tmp/Dropbox/my file.txt"
omarchy-default-filemanager folio
omarchy-launch-filemanager --select "$sample_file"
launched folio "$sample_file" || fail "--select passes path to folio when Folio is default" "$(<"$OMARCHY_TEST_LAUNCH_LOG")"

omarchy-default-filemanager nautilus
omarchy-launch-filemanager --select "$sample_file"
launched nautilus --select "file:///tmp/Dropbox/my%20file.txt" || fail "--select passes file URI to nautilus --select" "$(<"$OMARCHY_TEST_LAUNCH_LOG")"

omarchy-default-filemanager dolphin
omarchy-launch-filemanager --select "$sample_file"
launched dolphin --select "$sample_file" || fail "--select passes path to dolphin --select" "$(<"$OMARCHY_TEST_LAUNCH_LOG")"

: >"$OMARCHY_TEST_SHOWITEMS_LOG"
omarchy-default-filemanager flea
omarchy-launch-filemanager --select "$sample_file"
grep -Fq "ShowItems ass 1 file:///tmp/Dropbox/my%20file.txt " "$OMARCHY_TEST_SHOWITEMS_LOG" ||
  fail "--select uses FileManager1.ShowItems for managers without a select flag" "$(<"$OMARCHY_TEST_SHOWITEMS_LOG")"

omarchy-default-filemanager nemo
OMARCHY_TEST_SHOWITEMS_FAIL=true omarchy-launch-filemanager --select "$sample_file"
launched nemo.desktop "/tmp/Dropbox" ||
  fail "--select falls back to opening the parent directory when FileManager1 is unavailable" "$(<"$OMARCHY_TEST_LAUNCH_LOG")"
pass "omarchy-launch-filemanager --select routes file selection through the active default"
