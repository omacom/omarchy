#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/bin"

# Direct docker-dbs invocations handle help and reject unknown names before calling app setup.
printf '#!/bin/bash\necho "omarchy-apply-app-setup $*" >>"%s/calls"\n' "$tmp" >"$tmp/bin/omarchy-apply-app-setup"
chmod +x "$tmp/bin/omarchy-apply-app-setup"
: >"$tmp/calls"
for flag in -h --help; do
  output=$(PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-install-docker-dbs" "$flag" 2>"$tmp/err") || fail "docker-dbs $flag exits 0" "$(<"$tmp/err")"
  [[ $output == Usage:*MySQL*PostgreSQL*Redis*MongoDB*MariaDB*MSSQL* && ! -s $tmp/err && ! -s $tmp/calls ]] ||
    fail "docker-dbs $flag prints usage to stdout without invoking app setup" "$output$(<"$tmp/err")"
done
for bad in bogus --check "MySQL bogus"; do
  read -ra list <<<"$bad"
  if output=$(PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-install-docker-dbs" "${list[@]}" 2>"$tmp/err"); then
    fail "docker-dbs rejects $bad" "$output"
  fi
  [[ -z $output && $(<"$tmp/err") == Usage:* && ! -s $tmp/calls ]] ||
    fail "docker-dbs refuses $bad on stderr before invoking app setup" "$output$(<"$tmp/err")"
done
pass "docker-dbs handles help and rejects unknown names before invoking app setup"

# The active session runs this as root without a password, so the names it takes
# are the boundary. A user namespace gives it EUID 0 without the powers.
if ! unshare -r true 2>/dev/null; then
  skip "the root half needs a user namespace"
  exit 0
fi

setup() { unshare -r bash "$ROOT/bin/omarchy-apply-app-setup" "$@" 2>&1; }

setup --check || fail "a browser install as root passes the setup check"
pass "a browser install as root passes the setup check"

for args in "" "nope" "../chromium" "/etc/passwd" "chromium /etc" "mysql --privileged" "nordvpn docker"; do
  read -ra list <<<"$args"
  if output=$(setup "${list[@]}"); then
    fail "app setup takes one known name" "$args: $output"
  fi
  [[ $output == Usage:* || $output == *"has no system setup" ]] || fail "app setup refuses before doing anything" "$args: $output"
done
pass "app setup takes one known name and refuses the rest before doing anything"

# Every name an installer passes exists.
while read -r name; do
  grep -Eq "^(.* \\| )?$name( \\| .*)?\\)" "$ROOT/bin/omarchy-apply-app-setup" || fail "every installer names a known setup" "$name"
done < <(grep -hoP '^\s*omarchy-apply-app-setup \K[a-z0-9-]+' "$ROOT"/bin/omarchy-install-*
  sed -n 's/^options=(\(.*\))/\1/p' "$ROOT/bin/omarchy-install-docker-dbs" | tr -d '"' | tr ' A-Z' '\na-z')
pass "every installer names a known setup"

# An administrator's Firefox policies survive a setup nobody typed a password for.
printf '{"policies":{"BlockAboutConfig":true,"DontCheckDefaultBrowser":false}}\n' >"$tmp/policies.json"
unshare -r bash -c '
  source "$1/install/helpers/browser-policy.sh"
  source <(sed -n "/^setup_firefox_policies()/,/^}/p" "$1/bin/omarchy-apply-app-setup")
  OMARCHY_PATH=$1 setup_firefox_policies "$2"
' _ "$ROOT" "$tmp"
[[ $(jq -c '.policies | [.BlockAboutConfig, .DontCheckDefaultBrowser, .DisableAppUpdate]' "$tmp/policies.json") == "[true,false,true]" ]] ||
  fail "Omarchy's Firefox policies go in beside an administrator's" "$(cat "$tmp/policies.json")"
pass "Omarchy's Firefox policies go in beside an administrator's"

# What the two riskiest setups do to the system, recorded rather than performed.
for command in usermod modprobe install pacman omarchy-apply-bluetooth-privacy; do
  printf '#!/bin/bash\necho "%s $*" >>"%s/calls"\n[[ $* != *"/dev/stdin"* ]] || cat >>"%s/calls"\n' "$command" "$tmp" "$tmp" >"$tmp/bin/$command"
done
printf '#!/bin/bash\n[[ $1 == -nu ]] && echo sam || cat "%s/groups"\n' "$tmp" >"$tmp/bin/id"
chmod +x "$tmp/bin"/*

run_function() {
  : >"$tmp/calls"
  env -u SUDO_UID PKEXEC_UID=1000 OMARCHY_PATH="$tmp" PATH="$tmp/bin:$PATH" bash -euo pipefail -c '
    source <(sed -n "/^$2()/,/^}/p" "$1/bin/omarchy-apply-app-setup")
    "${@:2}"
  ' _ "$ROOT" "$@" 2>&1
}

run_function setup_xbox_controllers >/dev/null
grep -A1 'xpadneo.conf' "$tmp/calls" | grep -Fxq hid_xpadneo && grep -Fxq 'modprobe hid_xpadneo' "$tmp/calls" ||
  fail "Xbox setup loads its module, now and at boot" "$(<"$tmp/calls")"
# Membership of `input` would let the account read every keyboard.
grep -q usermod "$tmp/calls" && fail "Xbox setup adds nobody to a group" "$(<"$tmp/calls")"
pass "Xbox setup loads its module and adds nobody to a group"

# The prebuilt signed module covers only linux-omarchy; the rules it needs claim controllers system-wide.
cat >"$tmp/bin/pacman" <<'EOF'
#!/bin/bash
case "$*" in
  -Qqo\ *) if [[ $XPADNEO_TEST_KERNELS == "single" ]]; then printf '%s\n' linux-omarchy; else printf '%s\n' linux linux-omarchy; fi ;;
  "-Q linux-omarchy") echo 'linux-omarchy 1:7.3.11-1' ;;
  "-Si linux-omarchy-xpadneo") echo 'Depends On      : linux-omarchy=1:7.3.11-1' ;;
  "-Q linux-omarchy-xpadneo xpadneo") exit 1 ;;
  "-Q linux-omarchy-xpadneo") [[ $XPADNEO_TEST_STATE != "none" ]] ;;
  -S\ *) echo "pacman $*" >>"${0%/*}/../calls" ;;
esac
EOF
chmod +x "$tmp/bin/pacman"

XPADNEO_TEST_STATE=module XPADNEO_TEST_KERNELS=single run_function setup_xbox_controllers >/dev/null
grep -Fxq 'pacman -S --noconfirm --needed xpadneo' "$tmp/calls" && ! grep -q xpadneo-dkms "$tmp/calls" ||
  fail "prebuilt xpadneo installs only the missing rules when linux-omarchy is the only kernel" "$(<"$tmp/calls")"

XPADNEO_TEST_STATE=module XPADNEO_TEST_KERNELS=dual run_function setup_xbox_controllers >/dev/null
grep -Fxq 'pacman -S --noconfirm --needed --ask 4 xpadneo-dkms' "$tmp/calls" && ! grep -q 'pacman -S.* xpadneo$' "$tmp/calls" ||
  fail "a second kernel swaps the signed module for DKMS instead of installing system-wide rules" "$(<"$tmp/calls")"

XPADNEO_TEST_STATE=none XPADNEO_TEST_KERNELS=dual run_function setup_xbox_controllers >/dev/null
grep -Fxq 'pacman -S --noconfirm --needed xpadneo-dkms' "$tmp/calls" ||
  fail "installs without the prebuilt module still use DKMS" "$(<"$tmp/calls")"
pass "Xbox setup keeps the signed module and installs rules only on a single kernel"

echo "sam wheel" >"$tmp/groups"
run_function add_caller_to_group nordvpn
[[ $(<"$tmp/calls") == "usermod -aG nordvpn sam" ]] || fail "an administrator joins the VPN's group" "$(<"$tmp/calls")"
echo "sam users" >"$tmp/groups"
if run_function add_caller_to_group nordvpn >/dev/null || [[ -s $tmp/calls ]]; then
  fail "another account can't join the VPN's group by itself" "$(<"$tmp/calls")"
fi
pass "only an administrator joins the VPN's group without a password"
