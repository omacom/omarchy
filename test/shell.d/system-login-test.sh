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

# Exercise the greeter wrapper with the same root home as the greetd account.
greeter_env=$test_tmp/greeter-env
greeter_bin=$test_tmp/greeter-bin
greeter_runtime=$test_tmp/greeter-runtime
greeter_share=$test_tmp/share/omarchy
mkdir -p "$greeter_bin" "$greeter_runtime" "$greeter_share/default/splash"
cp "$ROOT/default/splash/layouts" "$greeter_share/default/splash/layouts"
printf 'XKBLAYOUT=us\n' >"$test_tmp/vconsole.conf"

sed -e "s|/usr/share/omarchy|$greeter_share|g" \
    -e "s|/etc/vconsole.conf|$test_tmp/vconsole.conf|g" \
    -e "s|/run/omarchy-splash-hold/adopt|$test_tmp/no-adopt|g" \
    "$ROOT/default/splash/greeter" >"$test_tmp/greeter"
chmod +x "$test_tmp/greeter"

cat >"$greeter_bin/systemd-cat" <<'SH'
#!/bin/bash
while (( $# )); do
  case $1 in
    --identifier=*) shift ;;
    --identifier) shift 2 ;;
    *) break ;;
  esac
done
exec "$@"
SH
cat >"$greeter_bin/Hyprland" <<'SH'
#!/bin/bash
env >"$TEST_GREETER_ENV"
SH
chmod +x "$greeter_bin/systemd-cat" "$greeter_bin/Hyprland"

env -i \
  PATH="$greeter_bin:/usr/bin:/bin" \
  HOME=/ \
  XDG_RUNTIME_DIR="$greeter_runtime" \
  QT_QPA_PLATFORMTHEME=qtengine \
  TEST_GREETER_ENV="$greeter_env" \
  "$test_tmp/greeter" root

[[ -d $greeter_runtime/home && $(stat -c '%a' "$greeter_runtime/home") == "700" ]] ||
  fail "greeter creates a private runtime home directory" "$(ls -ld "$greeter_runtime/home" 2>&1 || true)"
for expected in \
  "HOME=$greeter_runtime/home" \
  "XDG_CONFIG_HOME=$greeter_runtime/config" \
  "XDG_CACHE_HOME=$greeter_runtime/cache" \
  "XDG_STATE_HOME=$greeter_runtime/state" \
  "XDG_DATA_HOME=$greeter_runtime/data" \
  "HYPRLAND_NO_SD_VARS=1" \
  "QT_NO_XDG_DESKTOP_PORTAL=1"; do
  grep -qxF "$expected" "$greeter_env" ||
    fail "greeter exports $expected" "$(cat "$greeter_env")"
done
if grep -q '^QT_QPA_PLATFORMTHEME=' "$greeter_env"; then
  fail "greeter unsets QT_QPA_PLATFORMTHEME" "$(cat "$greeter_env")"
fi
pass "greeter isolates HOME, all XDG base dirs, Hyprland systemd integration, and Qt portals"

: >"$greeter_env"
env -i \
  PATH="$greeter_bin:/usr/bin:/bin" \
  HOME=/ \
  QT_QPA_PLATFORMTHEME=qtengine \
  TEST_GREETER_ENV="$greeter_env" \
  "$test_tmp/greeter" root
for forbidden in "HOME=/home" "XDG_CONFIG_HOME=/config" "XDG_CACHE_HOME=/cache" "XDG_STATE_HOME=/state" "XDG_DATA_HOME=/data"; do
  if grep -qxF "$forbidden" "$greeter_env"; then
    fail "greeter does not point $forbidden at / when XDG_RUNTIME_DIR is unset" "$(cat "$greeter_env")"
  fi
done
pass "greeter skips runtime directory paths when XDG_RUNTIME_DIR is unset"
