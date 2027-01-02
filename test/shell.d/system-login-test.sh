#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-system-login writes greetd's configuration: the user the login screen
# signs in and whether autologin starts their session.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

tree="$test_tmp/root"
config="$tree/etc/greetd/config.toml"
splash=/usr/share/omarchy/default/splash

new_tree() {
  rm -rf "$tree"
  mkdir -p "$tree/etc/sddm.conf.d" "$tree/var/lib/sddm"
  printf 'root:x:0:0::/root:/bin/bash\nalice:x:1000:1000::/home/alice:/bin/bash\n' >"$tree/etc/passwd"
}

login() {
  "$ROOT/bin/omarchy-system-login" --root "$tree" "$@"
}

# The user the login screen names and the one autologin starts, "-" for none.
greeter_user() {
  sed -n "s|^command = \"$splash/greeter *\\(.*\\)\"\$|\\1|p" "$config"
}
autologin_user() {
  sed -n '/^\[initial_session\]/,$ s/^user = "\(.*\)"$/\1/p' "$config"
}

assert_login() {
  local description=$1 greeter=$2 autologin=$3
  [[ $(greeter_user) == "$greeter" && $(autologin_user) == "$autologin" ]] ||
    fail "$description" "$(cat "$config")"
  pass "$description"
}

new_tree
login alice --autologin
assert_login "a user with autologin gets the login screen and the initial session" alice alice
[[ $(sed -n '/^\[initial_session\]/,$ s/^command = //p' "$config") == "\"$splash/login-session\"" ]] ||
  fail "autologin starts the Omarchy session" "$(cat "$config")"
pass "autologin starts the Omarchy session"
[[ $(sed -n '/^\[terminal\]/,/^\[/ s/^text_mode = //p' "$config") == "false" ]] ||
  fail "greetd leaves the console in the boot splash's graphics mode" "$(cat "$config")"
pass "greetd leaves the console in the boot splash's graphics mode"

mkdir -p "$tree/etc/omarchy"
touch "$tree/etc/omarchy/people"
login alice
[[ $(sed -n '/^\[terminal\]/,/^\[/ s/^switch = //p' "$config") == "false" ]] ||
  fail "with several people, a desktop that ends unseen doesn't bring its console up" "$(cat "$config")"
pass "with several people, a desktop that ends unseen doesn't bring its console up"
rm "$tree/etc/omarchy/people"

# The sessions run under Omarchy's PAM service once omarchy-settings has
# installed it, and under greetd's own until then.
session_service() {
  sed -n '/^\[general\]/,/^\[/ s/^service = //p' "$config"
}
[[ -z $(session_service) ]] || fail "greetd keeps its own PAM service until Omarchy's is installed" "$(cat "$config")"
mkdir -p "$tree/etc/pam.d"
touch "$tree/etc/pam.d/omarchy-login"
login alice --autologin
[[ $(session_service) == '"omarchy-login"' ]] || fail "sessions run under Omarchy's PAM service once it is installed" "$(cat "$config")"
pass "sessions run under Omarchy's PAM service only once it is installed"

login --no-autologin
assert_login "--no-autologin keeps the user and drops the initial session" alice ""

login alice
assert_login "a user alone gets no autologin" alice ""

if login bob 2>/dev/null; then
  fail "an account that does not exist is refused"
fi
assert_login "a refused user leaves the configuration as it was" alice ""

new_tree
printf '[Autologin]\nUser=alice\nSession=omarchy.desktop\n' >"$tree/etc/sddm.conf.d/autologin.conf"
printf '[Last]\nSession=omarchy.desktop\nUser=root\n' >"$tree/var/lib/sddm/state.conf"
login --from-sddm
assert_login "SDDM's autologin user carries over with autologin" alice alice

cleanup=omarchy-provision-autologin-once.service
mkdir -p "$tree/etc/systemd/system/graphical.target.wants"
printf '[Service]\nExecStart=/usr/bin/rm -f /etc/sddm.conf.d/autologin.conf\n' >"$tree/etc/systemd/system/$cleanup"
ln -s "../$cleanup" "$tree/etc/systemd/system/graphical.target.wants/$cleanup"
login --from-sddm
assert_login "SDDM's pending one-boot autologin does not become permanent" alice ""

rm "$tree/etc/systemd/system/graphical.target.wants/$cleanup"
login --from-sddm
assert_login "a disabled one-boot cleanup does not suppress permanent autologin" alice alice

rm "$tree/etc/sddm.conf.d/autologin.conf"
printf '[Last]\nSession=omarchy.desktop\nUser=alice\n' >"$tree/var/lib/sddm/state.conf"
login --from-sddm
assert_login "SDDM's last user carries over without autologin" alice ""

printf '[Autologin]\nUser=carol\n' >"$tree/etc/sddm.conf.d/autologin.conf"
login --from-sddm
assert_login "an SDDM user whose account is gone leaves the login screen to nobody in particular" "" ""

new_tree
login --from-sddm
assert_login "nothing from SDDM leaves the login screen to nobody in particular" "" ""

login alice --autologin
login --reset
assert_login "--reset forgets the user and the autologin" "" ""

new_tree
printf 'root:x:0:0::/root:/bin/bash\nalice:x:1000:1000::/home/alice:/bin/bash\nbob:x:1001:1001::/home/bob:/bin/bash\n' >"$tree/etc/passwd"
printf '[Autologin]\nUser=alice\nSession=omarchy.desktop\n' >"$tree/etc/sddm.conf.d/10-autologin.conf"
login --from-sddm
assert_login "SDDM autologin in a custom sddm.conf.d drop-in carries over" alice alice

printf '[Autologin]\r\nUser = bob # TV box\r\n' >"$tree/etc/sddm.conf.d/20-override.conf"
login --from-sddm
assert_login "a later sddm.conf.d drop-in overrides an earlier autologin user (CRLF and comments)" bob bob

printf '\357\273\277[Autologin]\nUser=alice\n\n[Users]\nUser=bob\n' >"$tree/etc/sddm.conf"
login --from-sddm
assert_login "/etc/sddm.conf overrides sddm.conf.d, handles UTF-8 BOM, and ignores User= outside [Autologin]" alice alice

printf '[Autologin]\nUser=\n' >"$tree/etc/sddm.conf"
printf '[Last]\nSession=omarchy.desktop\nUser=alice\n' >"$tree/var/lib/sddm/state.conf"
login --from-sddm
assert_login "an empty User= in /etc/sddm.conf clears drop-in autologin" alice ""

new_tree
printf 'root:x:0:0::/root:/bin/bash\nalice:x:1000:1000::/home/alice:/bin/bash\nbob:x:1001:1001::/home/bob:/bin/bash\n' >"$tree/etc/passwd"
printf '[Autologin]\nUser=bob\n' >"$tree/etc/sddm.conf.d/Z-override.conf"
printf '[Autologin]\nUser=alice\n' >"$tree/etc/sddm.conf.d/autologin.conf"
env -u LC_ALL LC_COLLATE=en_US.UTF-8 "$ROOT/bin/omarchy-system-login" --root "$tree" --from-sddm
assert_login "drop-ins follow locale-aware ordering like SDDM (Z-override.conf after autologin.conf)" bob bob

new_tree
printf 'root:x:0:0::/root:/bin/bash\nalice:x:1000:1000::/home/alice:/bin/bash\nbob:x:1001:1001::/home/bob:/bin/bash\n' >"$tree/etc/passwd"
mkdir -p "$tree/usr/lib/sddm/sddm.conf.d"
printf '[Autologin]\nUser=alice\n' >"$tree/usr/lib/sddm/sddm.conf.d/00-vendor.conf"
printf 'User=bob\n' >"$tree/etc/sddm.conf.d/10-headerless.conf"
login --from-sddm
assert_login "vendor sddm.conf.d autologin carries over and section resets per file" alice alice

assert_sddm_configuration() {
  local description=$1 expected=$2 actual
  actual=$(login --sddm-configuration)
  [[ $actual == "$expected" ]] || fail "$description" "Expected $expected, got $actual"
  pass "$description"
}

new_tree
mkdir -p "$tree/usr/share/omarchy/install/login"
cp -a "$ROOT/install/login/sddm-fallback" "$tree/usr/share/omarchy/install/login/"
wayland="$tree/etc/sddm.conf.d/10-wayland.conf"
printf '[General]\nDisplayServer=wayland\n\n[Wayland]\nCompositorCommand=start-hyprland -- --config /usr/share/sddm/hyprland.conf\n' >"$wayland"
printf '[Autologin]\nUser=alice\nSession=omarchy\n\n[Theme]\nCurrent=omarchy\n' >"$tree/etc/sddm.conf.d/autologin.conf"
assert_sddm_configuration "stock Omarchy 3.8.4 login files can migrate" stock
sed -i 's/Current=omarchy/Current=breeze/' "$tree/etc/sddm.conf.d/autologin.conf"
assert_sddm_configuration "a custom theme in the 3.x autologin file keeps SDDM" custom
printf 'EnableHiDPI=true\n' >>"$wayland"
local_conf="$tree/etc/sddm.conf.d/90-local.conf"
legacy="start-hyprland -- --config /usr/share/sddm/hyprland.conf"
printf '[Wayland]\n  CompositorCommand = %s  # local\n[Other]\nCompositorCommand=%s\n' "$legacy" "$legacy" >"$local_conf"
login --restore-sddm
[[ $(<"$local_conf") == "[Wayland]"$'\n'"  CompositorCommand = ${legacy%.conf}.lua  # local"$'\n[Other]\n'"CompositorCommand=$legacy" ]] ||
  fail "a later Wayland override follows the new path without changing other sections"
[[ $(<"$wayland") == *$'hyprland.lua\nEnableHiDPI=true' && -s $tree/usr/share/sddm/hyprland.lua &&
  $(<"$tree/etc/sddm.conf.d/autologin.conf") == *"Current=breeze" ]] ||
  fail "a retained 3.x greeter needs the Lua compositor config and its local changes"
printf '[Wayland]\nCompositorCommand = %s\n' "$legacy" >"$wayland"
printf '[Wayland]\nCompositorCommand=%s --custom\n' "$legacy" >"$tree/etc/sddm.conf"
login --restore-sddm
[[ $(<"$wayland") == *"CompositorCommand = ${legacy%.conf}.lua" && $(<"$tree/etc/sddm.conf") == *"$legacy --custom" ]] ||
  fail "spaces around the assignment are allowed, custom arguments stay untouched"
sed -i 's|/usr/share/sddm/hyprland.lua|/etc/local-greeter.conf|' "$wayland"
login --restore-sddm
[[ $(<"$wayland") == *"/etc/local-greeter.conf"* ]] || fail "a custom compositor command must survive restoration"
pass "retained 3.x SDDM uses Lua without overwriting local changes"

new_tree
printf '[Theme]\nCurrent=omarchy\n' >"$tree/etc/sddm.conf.d/10-theme.conf"
printf '[General]\nDisplayServer=wayland\n\n[Wayland]\nCompositorCommand=start-hyprland -- --config /usr/share/sddm/hyprland.lua\n' >"$tree/etc/sddm.conf.d/10-wayland.conf"
printf '[Users]\nRememberLastUser=true\nRememberLastSession=true\n' >"$tree/etc/sddm.conf.d/99-omarchy-login.conf"
printf '[Autologin]\nUser=alice\nSession=omarchy.desktop\n' >"$tree/etc/sddm.conf.d/autologin.conf"
printf '[Last]\nSession=/usr/share/wayland-sessions/omarchy.desktop\nUser=alice\n' >"$tree/var/lib/sddm/state.conf"
assert_sddm_configuration "Omarchy's shipped SDDM configuration can migrate" stock

printf '[Theme]\nCurrent=omarchy\n\n[Users]\nRememberLastUser=true\nRememberLastSession=true\n' >"$tree/etc/sddm.conf.d/99-omarchy-login.conf"
assert_sddm_configuration "the older stock SDDM configuration with the Omarchy theme can migrate" stock

printf '[Theme]\nCurrent=breeze\n\n[Users]\nRememberLastUser=true\nRememberLastSession=true\n' >"$tree/etc/sddm.conf.d/99-omarchy-login.conf"
assert_sddm_configuration "a changed theme in the older stock drop-in opts out of the migration" custom

printf '[Users]\nRememberLastUser=true\nRememberLastSession=true\n' >"$tree/etc/sddm.conf.d/99-omarchy-login.conf"

printf '[Theme]\nCurrent=breeze\n[Autologin]\nUser=\n' >"$tree/etc/sddm.conf.d/kde_settings.conf"
assert_sddm_configuration "a custom SDDM drop-in opts out of the migration" custom

new_tree
printf '[Autologin]\nUser=alice\nSession=plasma.desktop\n' >"$tree/etc/sddm.conf.d/autologin.conf"
assert_sddm_configuration "an alternate session in the installer autologin file opts out" custom

new_tree
printf '[Last]\nSession=/usr/share/wayland-sessions/plasma.desktop\nUser=alice\n' >"$tree/var/lib/sddm/state.conf"
assert_sddm_configuration "SDDM's last session can reveal a different desktop even without overrides" custom

new_tree
printf '[Theme]\nCurrent=breeze\n' >"$tree/etc/sddm.conf"
assert_sddm_configuration "an administrator's main SDDM configuration opts out" custom

new_tree
mkdir -p "$tree/etc/systemd/system/sddm.service.d"
printf '[Service]\nEnvironment=QT_SCALE_FACTOR=2\n' >"$tree/etc/systemd/system/sddm.service.d/local.conf"
assert_sddm_configuration "an SDDM systemd override opts out" custom

new_tree
mkdir -p "$tree/usr/lib/sddm/sddm.conf.d"
printf '[Autologin]\nUser=alice\nSession=plasma.desktop\n' >"$tree/usr/lib/sddm/sddm.conf.d/plasma.conf"
assert_sddm_configuration "a vendor drop-in for another desktop opts out" custom

new_tree
mkdir -p "$tree/usr/share/omarchy/install/login" "$tree/usr/share/sddm/themes/omarchy"
cp -a "$ROOT/install/login/sddm-fallback" "$tree/usr/share/omarchy/install/login/"
printf '[Theme]\nCurrent=breeze\n' >"$tree/etc/sddm.conf.d/10-theme.conf.pacsave"
printf '[General]\nDisplayServer=x11\n' >"$tree/etc/sddm.conf"
printf 'local theme edit\n' >"$tree/usr/share/sddm/themes/omarchy/Main.qml"
login --restore-sddm --temporary
[[ $(<"$tree/etc/sddm.conf.d/10-theme.conf") == $'[Theme]\nCurrent=breeze' &&
  ! -e $tree/etc/sddm.conf.d/10-theme.conf.pacsave && ! -e $tree/etc/sddm.conf.d/10-wayland.conf ]] ||
  fail "restoring SDDM reactivates saved settings and respects an explicit backend"
pass "restoring SDDM reactivates saved settings and respects an explicit backend"
[[ $(<"$tree/usr/share/sddm/themes/omarchy/Main.qml") == "local theme edit" &&
  -s $tree/usr/share/sddm/themes/omarchy/metadata.desktop && -s $tree/usr/share/sddm/hyprland.lua ]] ||
  fail "restoring SDDM fills in missing assets while preserving local edits"
pass "restoring SDDM fills in missing assets while preserving local edits"

rm "$tree/etc/sddm.conf"
login --restore-sddm --temporary
[[ $(<"$tree/etc/sddm.conf.d/10-wayland.conf") == *"DisplayServer=wayland"* ]] ||
  fail "restoring SDDM supplies the former Wayland default without another backend choice"
pass "restoring SDDM supplies the former Wayland default without another backend choice"

theme=$tree/etc/sddm.conf.d/10-theme.conf
rm "$theme"
for choice in breeze ""; do
  printf '[Theme]\nCurrent=%s\n' "$choice" >"$tree/etc/sddm.conf.d/05-local.conf"
  login --restore-sddm --temporary
  [[ ! -e $theme ]] || fail "restoring SDDM respects an explicit theme choice, including an empty one"
done
rm "$tree/etc/sddm.conf.d/05-local.conf"
login --restore-sddm --temporary
[[ -f $theme && $(<"$theme") == $'[Theme]\nCurrent=omarchy' ]] ||
  fail "temporary SDDM restores the stock theme when pacman leaves no saved configuration"
pass "restoring SDDM supplies the Omarchy theme only when no theme is configured"
assert_sddm_configuration "temporary compatibility files still allow a stock login to migrate" stock
rm "$theme"
printf '[Wayland]\nEnableHiDPI=true\n' >"$tree/etc/sddm.conf.d/hidpi.conf"
login --restore-sddm
[[ -f $theme && $(<"$theme") == $'[Theme]\nCurrent=omarchy' ]] || fail "keeping SDDM restores the missing theme"
rm "$tree/etc/sddm.conf.d/hidpi.conf"
assert_sddm_configuration "the choice to keep SDDM survives a later user's stock login" custom

source "$SHELL_TEST_DIR/fixtures/turkish-test-locale.sh"
if prepare_turkish_test_locale "$test_tmp/locales"; then
  new_tree
  LC_ALL=tr_TR.UTF-8 login alice --autologin
  assert_login "user with i in username logs in under Turkish locale" alice alice

  new_tree
  printf '[Autologin]\nUser=alice\nSession=omarchy.desktop\n' >"$tree/etc/sddm.conf.d/autologin.conf"
  LC_ALL=tr_TR.UTF-8 assert_sddm_configuration "stock SDDM with an i in the username migrates under Turkish locale" stock
  LC_ALL=tr_TR.UTF-8 login --from-sddm
  assert_login "SDDM autologin user with i carries over under Turkish locale" alice alice
else
  skip "Turkish locale not available for system-login test"
fi
