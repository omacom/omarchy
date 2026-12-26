#!/bin/bash

# The initramfs is readable by whoever has the drive, so what
# omarchy-bluetooth-keyboard copies into it matters: the pairings of trusted
# keyboards that were agreed to and nothing else. Also: the boot hook leaves
# nothing running, and the command never loses track of a key it put there.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "the install hook reads its fixture only as a user"
  exit 0
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

adapter=/var/lib/bluetooth/00:00:00:00:00:01
state=$tmp/root$adapter
approved=$tmp/root/var/lib/omarchy/bluetooth-keyboards
mkdir -p "$state/cache" "$tmp/build" "${approved%/*}"
touch "$state/identity" "$state/settings"

device() {
  mkdir -p "$state/$1"
  printf '[General]\nName=%s\n%s\n' "$1" "$2" >"$state/$1/info"
  touch "$state/cache/$1"
}

# mkinitcpio's build functions, reduced to recording the pairing data added.
warning() { warned=1; }
plain() { :; }
map() { :; }
add_binary() { :; }
add_runscript() { runscript=1; }
add_file() {
  local dest=${2:-$1}
  [[ $dest != /var/lib/bluetooth/* ]] || printf "%s %s\n" "$dest" "$3" >>"$tmp/added"
}
BUILDROOT=$tmp/build
OMARCHY_BLUETOOTH_KEYBOARD_TEST_ROOT=$tmp/root

source "$ROOT/etc/initcpio/install/omarchy-bluetooth-keyboard"
omarchy_bluetooth_intel_firmware() { :; }

device mouse $'Appearance=0x03c2\nTrusted=true'
device headphones $'Class=0x240404\nTrusted=true'
device untrusted-keyboard $'Appearance=0x03c1\nTrusted=false'

warned=0 runscript=0
build
[[ ! -e $tmp/added ]] && (( warned && ! runscript )) ||
  fail "no trusted keyboard leaves Bluetooth out of the image" "$(cat "$tmp/added" 2>/dev/null)"
pass "no trusted keyboard leaves Bluetooth out of the image"

device le-keyboard $'Appearance=0x03c1\nTrusted=true'
device classic-keyboard $'Class=0x002540\nTrusted=true'

warned=0 runscript=0
build
[[ ! -e $tmp/added ]] && (( warned && ! runscript )) ||
  fail "a keyboard nobody agreed to stays out of the image" "$(cat "$tmp/added" 2>/dev/null)"
pass "a keyboard nobody agreed to stays out of the image"

printf '%s\n' "${adapter##*/}"/{le-keyboard,classic-keyboard,untrusted-keyboard,mouse} >"$approved"
device later-keyboard $'Appearance=0x03c1\nTrusted=true'

build
expected=$(printf "$adapter/%s 600\n" cache/classic-keyboard cache/le-keyboard classic-keyboard/info identity le-keyboard/info settings)
actual=$(LC_ALL=C sort "$tmp/added")
[[ $actual == "$expected" ]] ||
  fail "only agreed and trusted keyboards' pairings are carried, readable by root alone" "$(diff <(echo "$expected") <(echo "$actual"))"
pass "only agreed and trusted keyboards' pairings are carried, readable by root alone"

# The boot hook, with its programs replaced by ones that only wait. Each case
# runs in a folder of its own, all at once, as they mostly sleep.
#
# Runs the hook, then $3 once $2 seconds have passed, and waits for the worker to
# finish. Leaves what is still running in $tmp/$1/leftovers, once that is $4
# programs or 10 seconds have passed: a busy machine can take a while.
boot_case() {
  local boot=$tmp/$1 program pid try
  mkdir -p "$boot"
  for program in dbus-daemon bluetoothd; do
    printf '#!/bin/bash\necho $$ >>"%s/started"\n[[ $0 != *dbus-daemon ]] || python3 -c "import socket; socket.socket(socket.AF_UNIX).bind(\\"%s/run/bus\\")"\nexec sleep 30\n' "$boot" "$boot" >"$boot/$program"
    chmod +x "$boot/$program"
  done
  sed -e "s#/run/omarchy-bluetooth-keyboard#$boot/run#g" -e "s#/usr/bin/dbus-daemon#$boot/dbus-daemon#" \
    -e "s#/usr/lib/bluetooth/bluetoothd#$boot/bluetoothd#g" "$ROOT/etc/initcpio/hooks/omarchy-bluetooth-keyboard" >"$boot/hook"

  sh -c '
    modprobe() { sleep 0.5; }
    . "$1/hook"
    run_hook
    worker=$!
    sleep "$2"
    eval "$3"
    wait "$worker"
    sleep 1
  ' _ "$boot" "$2" "$3"
  for (( try = 0; try < 100; try++ )); do
    while read -r pid; do
      ! kill -0 "$pid" 2>/dev/null || echo "$pid"
    done < <(cat "$boot/started" 2>/dev/null) >"$boot/leftovers"
    [[ $(wc -l <"$boot/leftovers") != "$4" ]] || break
    sleep 0.1
  done
  while read -r pid; do
    kill "$pid" 2>/dev/null || true
  done <"$boot/leftovers"
}

delays=(0 0.5 0.55 0.6 0.7 1.5)
boot_case started 0 : 2 &
boot_case moved 0.1 'run_cleanuphook; rm -rf "$1/run"' 0 &
for delay in "${delays[@]}"; do
  boot_case "cleanup-$delay" "$delay" run_cleanuphook 0 &
done
wait

[[ $(wc -l <"$tmp/started/leftovers") == 2 ]] || fail "the boot hook starts D-Bus and bluetoothd" "$(cat "$tmp/started/run/log")"
pass "the boot hook starts D-Bus and bluetoothd"

for delay in "${delays[@]}"; do
  [[ ! -s $tmp/cleanup-$delay/leftovers ]] || fail "cleanup after ${delay}s leaves nothing running" "$(cat "$tmp/cleanup-$delay/leftovers")"
done
pass "cleanup leaves nothing running, however early it comes"

[[ ! -s $tmp/moved/leftovers ]] || fail "nothing starts once the run folder has moved to the real root" "$(cat "$tmp/moved/leftovers")"
pass "nothing starts once the run folder has moved to the real root"

# The command, with its system paths in the fixture.
sys=$tmp/root
mkdir -p "$tmp/bin" "$sys/etc/mkinitcpio.conf.d" "$sys/proc"
rm -f "$approved"
echo "cryptdevice=UUID=1:root rd.luks.name=1=root" >"$sys/proc/cmdline"
sed -e "s#/etc/mkinitcpio#$sys/etc/mkinitcpio#g" -e "s#=/etc/pacman.d#=$sys/etc/pacman.d#" -e "s#=/var/lib/omarchy#=$sys/var/lib/omarchy#" \
  -e "s# /var/lib/bluetooth# $sys/var/lib/bluetooth#" -e "s#/proc/cmdline#$sys/proc/cmdline#" \
  -e "s#=/etc/initcpio#=$ROOT/etc/initcpio#" "$ROOT/bin/omarchy-security-bluetooth-keyboard" >"$tmp/bin/command"
printf '#!/bin/bash\nexec "$@"\n' >"$tmp/bin/sudo"
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/gum"
printf '#!/bin/bash\necho "$1"\n' >"$tmp/bin/omarchy-i18n"
printf '#!/bin/bash\ncat "%s/backend"\n' "$tmp" >"$tmp/bin/omarchy-boot-backend"
# Runs the real install hook if HOOKS has it, as mkinitcpio would, so $tmp/added
# is there when the image carries a pairing.
cat >"$tmp/bin/omarchy-boot-rebuild" <<'REBUILD'
#!/bin/bash
echo rebuilt >>"$tmp/rebuilds"
rm -f "$tmp/added"
source <(cat "$sys"/etc/mkinitcpio.conf "$sys"/etc/mkinitcpio.conf.d/*.conf 2>/dev/null)
if [[ " ${HOOKS[*]} " == *" omarchy-bluetooth-keyboard "* ]]; then
  source "$ROOT/etc/initcpio/install/omarchy-bluetooth-keyboard"
  omarchy_bluetooth_intel_firmware() { :; }
  build
fi
exit "$(<"$tmp/rebuild-status")"
REBUILD
export tmp sys ROOT BUILDROOT OMARCHY_BLUETOOTH_KEYBOARD_TEST_ROOT
export -f warning plain map add_binary add_runscript add_file
chmod +x "$tmp/bin"/*

dropin=$sys/etc/mkinitcpio.conf.d/99-omarchy-bluetooth-keyboard.conf
pacman_hook=$sys/etc/pacman.d/hooks/91-omarchy-bluetooth-keyboard.hook
command_status() {
  rm -f "$tmp/rebuilds"
  local status=0
  PATH="$tmp/bin:$PATH" "$tmp/bin/command" "$@" >"$tmp/output" 2>&1 || status=$?
  echo "$status"
}
assert() {
  local description=$1
  shift
  "$@" || fail "$description" "$(cat "$tmp/output"; find "$sys/etc" "$sys/var/lib/omarchy" -type f)"
  pass "$description"
}

echo 'HOOKS=(base udev block encrypt filesystems)' >"$sys/etc/mkinitcpio.conf"
echo systemd-boot >"$tmp/backend"
echo 0 >"$tmp/rebuild-status"

refused() { [[ $(command_status) == 1 && ! -e $dropin && ! -e $approved && ! -e $tmp/rebuilds ]]; }

echo none >"$tmp/backend"
assert "it refuses where Omarchy builds no boot image" refused
echo systemd-boot >"$tmp/backend"

echo 'HOOKS=(base systemd block sd-encrypt filesystems)' >"$sys/etc/mkinitcpio.conf.d/50-local.conf"
assert "it refuses an sd-encrypt initramfs, cryptdevice= or not" refused
rm "$sys/etc/mkinitcpio.conf.d/50-local.conf"

echo 'HOOKS=(base udev block encrypt filesystems)' >"$sys/etc/mkinitcpio.conf.d/zz-local.conf"
assert "it refuses where a later drop-in replaces HOOKS" refused
echo 'HOOKS=(base udev block encrypt omarchy-bluetooth-keyboard filesystems)' >"$sys/etc/mkinitcpio.conf.d/zz-local.conf"
assert "it refuses where a later drop-in puts the hook after encrypt" refused
rm "$sys/etc/mkinitcpio.conf.d/zz-local.conf"

# A sudo that is cut off before anything is renamed into place.
printf '#!/bin/bash\n[[ $1 != "mv" ]] || exit 1\nexec "$@"\n' >"$tmp/bin/sudo"
staged() { [[ $(command_status) != 0 && -s $dropin.new && ! -e $dropin && ! -e $tmp/rebuilds ]]; }
assert "an interrupted write leaves no partial file where it is read" staged
printf '#!/bin/bash\nexec "$@"\n' >"$tmp/bin/sudo"
rm "$dropin.new"

# Another run, waiting at its question or rebuilding, holds the lock.
exec 8<"$tmp/bin/command"
flock 8
assert "a second run at the same time changes nothing" refused
exec 8<&-

turned_on() {
  [[ $(command_status) == 0 && -f $dropin && ! -e $dropin.disabled && -f $pacman_hook && -e $tmp/rebuilds && -e $tmp/added ]] &&
    [[ $(sort "$approved") == "$(printf '%s\n' "${adapter##*/}"/{classic-keyboard,later-keyboard,le-keyboard})" ]] &&
    [[ $(stat -c %a "$approved") == 600 && $(command_status --active) == 0 ]]
}
assert "turning it on records the keyboards that were agreed to" turned_on

pending() { [[ ! -e $dropin && -e $dropin.disabled && $(command_status --active) == 0 ]]; }
turned_off() {
  [[ $(command_status --disable) == 0 && -e $tmp/rebuilds && ! -e $tmp/added ]] && [[ ! -e $dropin && ! -e $dropin.disabled && ! -e $approved && ! -e $pacman_hook ]] &&
    [[ $(command_status --active) == 1 ]]
}

echo 1 >"$tmp/rebuild-status"
failed_off() { [[ $(command_status --disable) == 1 ]] && pending; }
assert "a failed rebuild while turning it off can be retried" failed_off
echo 0 >"$tmp/rebuild-status"
assert "turning it off again finishes the job" turned_off

echo 1 >"$tmp/rebuild-status"
failed_on() { [[ $(command_status) == 1 ]] && pending; }
assert "a failed rebuild while turning it on can be undone" failed_on
echo 0 >"$tmp/rebuild-status"
assert "undoing it rebuilds the boot images" turned_off

echo '_hooks=" ${HOOKS[*]} "; HOOKS=(${_hooks/ encrypt / other-hook encrypt })' >"$sys/etc/mkinitcpio.conf.d/zz-local.conf"
on_and_off() { turned_on && turned_off; }
assert "another hook between this one and encrypt is fine" on_and_off
echo 'HOOKS=(base udev block omarchy-bluetooth-keyboard other-hook encrypt filesystems)' >"$sys/etc/mkinitcpio.conf.d/zz-local.conf"
assert "turning it off takes the keys out even where another file names the hook" on_and_off
rm "$sys/etc/mkinitcpio.conf.d/zz-local.conf"

# Every keyboard forgotten on the desktop while the boot image still has them.
assert "turning it on again works after that" turned_on
rm -r "$state"/{le,classic,later}-keyboard
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/gum"
declined() { [[ $(command_status) == 0 && -f $dropin && -e $approved && ! -e $tmp/rebuilds ]]; }
assert "with every keyboard forgotten, saying no changes nothing" declined
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/gum"
forgotten() {
  [[ $(command_status) == 0 && -e $tmp/rebuilds && ! -e $tmp/added ]] && [[ ! -e $dropin && ! -e $dropin.disabled && ! -e $approved && ! -e $pacman_hook ]] &&
    [[ $(command_status --active) == 1 ]]
}
assert "with every keyboard forgotten, running it again takes their keys out" forgotten
assert "with every keyboard forgotten, it can't be turned on" refused
