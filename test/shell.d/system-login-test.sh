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
login --from-sddm 2>/dev/null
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

# Accounts from a directory (Entra, LDAP) have names Omarchy's own installer
# never makes, and are signed in like any other.
new_tree
printf 'first.last@example.com:x:600000001:600000001::/home/first.last@example.com:/bin/bash\n' >>"$tree/etc/passwd"
login first.last@example.com
assert_login "a directory account's name (a UPN) is accepted" first.last@example.com ""

login --no-autologin
assert_login "--no-autologin keeps a directory account" first.last@example.com ""

for name in 'a b' 'a"b' '$(id)' 'a;b' '-x' '.hidden'; do
  if login "$name" 2>/dev/null; then
    fail "a name greetd's command line can't carry is refused: $name" "$(cat "$config")"
  fi
done
assert_login "names greetd's command line can't carry are refused" first.last@example.com ""

# An all-digit name is a name, never a number or a UID.
printf '123:x:1001:1001::/home/123:/bin/bash\n' >>"$tree/etc/passwd"
if login 00123 2>/dev/null; then
  fail "a numeric name matches only itself" "$(cat "$config")"
fi
login 123
assert_login "a numeric name matches only itself" 123 ""

# Without --root the names come from NSS: getent takes digits for a UID, and
# answers a directory's UPN with its short name.
known_to_nss() (
  getent() {
    case $2 in
      1000) echo "alice:x:1000:1000::/home/alice:/bin/bash" ;;
      2000) echo "2000:x:2000:2000::/home/2000:/bin/bash" ;;
      first.last@example.com) echo "first.last:x:600000001:600000001::/home/first.last:/bin/bash" ;;
      *) return 2 ;;
    esac
  }
  root=""
  eval "$(sed -n '/^user_exists() {/,/^}/p' "$ROOT/bin/omarchy-system-login")"
  user_exists "$1"
)
! known_to_nss 1000 || fail "a UID is not taken for a name"
! known_to_nss nobody.here || fail "a name NSS doesn't know is refused"
known_to_nss 2000 || fail "an account named by digits is found"
known_to_nss first.last@example.com || fail "a UPN NSS answers with a short name is found"
pass "NSS names are matched as names, not UIDs"

# Asking for the user at the login screen, for machines several people (or
# directory accounts) sign in to.
ask_mode() {
  grep -qx "command = \"$splash/greeter --ask-user\"" "$config"
}
login alice --autologin
login --ask-user
ask_mode && [[ -z $(autologin_user) ]] || fail "--ask-user asks for the user, without autologin" "$(cat "$config")"
pass "--ask-user asks for the user, without autologin"

login --no-autologin
ask_mode || fail "--no-autologin keeps asking for the user" "$(cat "$config")"
pass "--no-autologin keeps asking for the user"

if login --ask-user --autologin 2>/dev/null; then
  fail "--ask-user takes no autologin"
fi
pass "--ask-user takes no autologin"

login --reset
assert_login "--reset stops asking for the user" "" ""

printf '[Autologin]\nUser=carol\n' >"$tree/etc/sddm.conf.d/autologin.conf"
warning=$(login --from-sddm 2>&1 >/dev/null)
[[ $warning == *"no such user: carol"* ]] || fail "dropping a carried user that is gone says so" "$warning"
pass "dropping a carried user that is gone says so"

source "$SHELL_TEST_DIR/fixtures/turkish-test-locale.sh"
if prepare_turkish_test_locale "$test_tmp/locales"; then
  new_tree
  LC_ALL=tr_TR.UTF-8 login alice --autologin
  assert_login "user with i in username logs in under Turkish locale" alice alice

  new_tree
  printf '[Autologin]\nUser=alice\nSession=omarchy.desktop\n' >"$tree/etc/sddm.conf.d/autologin.conf"
  LC_ALL=tr_TR.UTF-8 login --from-sddm
  assert_login "SDDM autologin user with i carries over under Turkish locale" alice alice
else
  skip "Turkish locale not available for system-login test"
fi
