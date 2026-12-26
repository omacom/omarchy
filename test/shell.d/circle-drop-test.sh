#!/bin/bash

# Integration tests for the Circle Drop plugin (omarchy circle drop + omarchy-circle-receive).

set -euo pipefail

source "$(dirname "$0")/base-test.sh"
source "$SHELL_TEST_DIR/circle-core.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home"
unset "${!OMARCHY_CIRCLE_@}"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_RUNTIME_DIR="$test_dir/run"
export OMARCHY_PATH="$ROOT"
export OMARCHY_CIRCLE_NO_SHELL_NOTIFY=1
export OMARCHY_CIRCLE_NO_TIMER=1
export OMARCHY_CIRCLE_NO_NOTIFY=1
# Adding a machine must not set up SSH on the one running this.
export OMARCHY_CIRCLE_NO_SSHD_CHECK=1
export OMARCHY_CIRCLE_SYSTEM_PLUGINS_DIR="$test_dir/no-plugins"
unset XDG_CACHE_HOME

mkdir -p "$HOME/.ssh" "$XDG_RUNTIME_DIR" "$test_dir/bin" "$test_dir/downloads"
chmod 700 "$HOME/.ssh" "$XDG_RUNTIME_DIR"
export OMARCHY_CIRCLE_DROP_DIR="$test_dir/downloads"

new_key() {
  local name="$1"
  ssh-keygen -q -t ed25519 -N "" -f "$test_dir/$name" >/dev/null
  awk '{ print $1 " " $2 }' "$test_dir/$name.pub"
}

self_key=$(new_key self)
peer_key=$(new_key peer)
host_key=$(new_key host)
cp "$test_dir/self" "$HOME/.ssh/id_ed25519"
cp "$test_dir/self.pub" "$HOME/.ssh/id_ed25519.pub"
chmod 600 "$HOME/.ssh/id_ed25519"

cat >"$test_dir/bin/tailscale" <<'STUB'
#!/bin/bash
cat <<'JSON'
{
  "Self": { "HostName": "dhh-laptop", "DNSName": "dhh-laptop.tail.ts.net.", "TailscaleIPs": ["100.64.0.1"], "Online": true },
  "Peer": {
    "p1": { "HostName": "nyc-a2", "DNSName": "nyc-a2.tail.ts.net.", "OS": "linux", "TailscaleIPs": ["100.121.105.104"], "Online": true }
  }
}
JSON
STUB
cat >"$test_dir/bin/ssh-keyscan" <<STUB
#!/bin/bash
echo "mock $host_key"
STUB
cat >"$test_dir/bin/ssh" <<STUB
#!/bin/bash
for (( i=1; i<=\$#; i++ )); do
  arg="\${!i}"
  if [[ \$arg == "-G" ]]; then
    next=\$((i + 1))
    printf 'hostname %s\nuser dhh\nport 22\n' "\${!next}"
    exit 0
  fi
  if [[ \$arg == "-O" ]]; then exit 1; fi
done
if [[ \${MOCK_SSH_MODE:-add} == "refuse" ]]; then
  echo "No space left on device" >&2
  exit 1
fi
if [[ \${MOCK_SSH_MODE:-add} == "drop" ]]; then
  sender=\$(jq -r .self.name "$XDG_CONFIG_HOME/omarchy/circle.json")
  [[ \$1 == "-F" && \$2 == "$XDG_CONFIG_HOME/omarchy/circle/ssh_config" && \$3 == "-S" && \$4 == none &&
    \$5 == "-o" && \$7 == "-T" && \$8 == "nyc-a2" && \$9 == "omarchy-circle-receive \$sender" ]] || exit 1
  exec "$ROOT/bin/omarchy-circle-receive" "\$sender"
fi
cat <<EOF
pubkey=$peer_key
refresh=1
EOF
STUB
chmod +x "$test_dir/bin"/*

run_circle() {
  PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-circle-$1" "${@:2}"
}

# Built-in drop.json is loaded by omarchy circle plugins.
pl_json=$(run_circle plugins --json)
jq -e --arg drop "$ROOT/bin/omarchy-circle-drop" 'any(.[]; .id == "drop" and .command == [$drop, "%peer%"])' <<<"$pl_json" >/dev/null ||
  fail "circle plugins loads built-in drop.json" "$pl_json"
pass "circle plugins loads built-in drop.json"

# Normal multi-file stream + traversal/dotfile neutralization + no-overwrite collision avoidance.
drop_dir="$test_dir/downloads"
{
  printf 'CIRCLE-DROP 1\n'
  printf 'FILE 6 hello.txt\nhello\n'
  printf 'FILE 5 ../../.bashrc\nevil\n'
  printf 'END\n'
} | "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null

[[ $(<"$drop_dir/hello.txt") == "hello" ]] || fail "circle-receive saves normal file cleanly"
[[ $(<"$drop_dir/_bashrc") == "evil" ]] || fail "circle-receive neutralizes path traversal and hidden dotfiles"
[[ ! -e "$test_dir/.bashrc" && ! -e "$drop_dir/.bashrc" ]] || fail "circle-receive never writes outside dest or creates dotfiles"

{
  printf 'CIRCLE-DROP 1\n'
  printf 'FILE 6 hello.txt\nworld\n'
  printf 'END\n'
} | "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null

[[ $(<"$drop_dir/hello.txt") == "hello" ]] || fail "circle-receive never overwrites an existing file"
[[ $(<"$drop_dir/hello (2).txt") == "world" ]] || fail "circle-receive picks unique suffix on collision"

pass "circle-receive safely lands files, avoids overwrites, and blocks traversal/dotfiles"

# A transfer that breaks off leaves nothing behind, not even the files that made it.
if printf 'CIRCLE-DROP 1\nFILE 5 first.txt\nhelloFILE 9 second.txt\nhel' | "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null 2>&1; then
  fail "circle-receive refuses a transfer that breaks off"
fi
[[ ! -e $drop_dir/first.txt ]] && ! compgen -G "$drop_dir/.circle-drop-*" >/dev/null || fail "a broken transfer leaves nothing behind"

# Nor does one where only the last file has no name left.
crowded="$test_dir/crowded"
mkdir "$crowded"
(cd "$crowded" && touch full.txt && seq -f 'full (%.0f).txt' 2 9999 | tr '\n' '\0' | xargs -0 touch)
! printf 'CIRCLE-DROP 1\nFILE 2 first.txt\nhiFILE 2 full.txt\nhiEND\n' |
  OMARCHY_CIRCLE_DROP_DIR="$crowded" "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null 2>&1 || fail "circle-receive reports a file it can't save"
[[ ! -e $crowded/first.txt ]] || fail "a transfer is saved as a whole or not at all"
rm -r "$crowded"

# Move, edit and replace earlier arrivals just as the last placement fails.
mkdir "$test_dir/watcher"
cat > "$test_dir/watcher/sitecustomize.py" <<'PY'
import errno, os
from pathlib import Path

replace = os.replace
def place(src, dst):
    if Path(dst).name == "last":
        folder = Path(dst).parent
        (folder / "moved").rename(folder / "elsewhere")
        (folder / "edited").write_text("changes")
        (folder / "local").rename(folder / "replaced")
        raise OSError(errno.ENOSPC, os.strerror(errno.ENOSPC))
    replace(src, dst)

os.replace = place
PY
printf y > "$drop_dir/local"
if error=$({
  printf 'CIRCLE-DROP 1\n'
  printf 'FILE 1 %s\nx' replaced edited moved untouched last
  printf 'END\n'
} | PYTHONPATH="$test_dir/watcher" "$ROOT/bin/omarchy-circle-receive" laptop 2>&1); then
  fail "circle-receive reports a failed placement"
fi
[[ $error == *"No space left on device"* && ! -e $drop_dir/untouched && ! -e $drop_dir/last ]] ||
  fail "rollback continues past a moved file and reports the placement failure" "$error"
[[ $(<"$drop_dir/elsewhere") == "x" && $(<"$drop_dir/edited") == "changes" && $(<"$drop_dir/replaced") == "y" ]] ||
  fail "rollback leaves moved, edited and replaced files alone"
pass "Drop rolls back only its own unchanged files"

# Without a Downloads folder, xdg-user-dir gives the home folder.
printf '#!/bin/bash\necho "$HOME/"\n' >"$test_dir/bin/xdg-user-dir"
chmod +x "$test_dir/bin/xdg-user-dir"
printf 'CIRCLE-DROP 1\nFILE 2 home.txt\nhiEND\n' | OMARCHY_CIRCLE_DROP_DIR="" PATH="$test_dir/bin:$PATH" "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null
[[ -e $HOME/Downloads/home.txt ]] || fail "circle-receive never saves in the home folder itself"

# Names are limited in bytes, and these take four each.
long_name=$(printf '🎄%.0s' {1..100})
for name in "$long_name.txt" "$long_name.txt" "x.$long_name"; do
  printf 'CIRCLE-DROP 1\nFILE 2 %s\nhiEND\n' "$name" | "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null || fail "circle-receive shortens a long name"
done
[[ $(compgen -G "$drop_dir/🎄*.txt" | wc -l) == "2" ]] || fail "a shortened name keeps its extension"
pass "circle-receive lands a transfer as a whole and shortens long names"

# End-to-end Drop of dash-prefixed duplicate-named folders and a file named --.
run_circle add nyc-a2 >/dev/null
mkdir -p "$test_dir/one/-notes" "$test_dir/two/-notes"
printf 'first\n' >"$test_dir/one/-notes/note.txt"
printf 'second\n' >"$test_dir/two/-notes/note.txt"
drop_sent="$test_dir/sent"
mkdir -p "$drop_sent"
MOCK_SSH_MODE=drop OMARCHY_CIRCLE_DROP_DIR="$drop_sent" \
  run_circle drop nyc-a2 "$test_dir/one/-notes" "$test_dir/two/-notes" >/dev/null
[[ $(tar -xOzf "$drop_sent/-notes.tar.gz" -- -notes/note.txt) == "first" ]] ||
  fail "Drop sends first dash-prefixed folder cleanly"
[[ $(tar -xOzf "$drop_sent/-notes (2).tar.gz" -- -notes/note.txt) == "second" ]] ||
  fail "Drop sends second same-named folder independently"
printf 'plain file\n' >"$test_dir/--"
(
  cd "$test_dir"
  export MOCK_SSH_MODE=drop OMARCHY_CIRCLE_DROP_DIR="$drop_sent"
  run_circle drop nyc-a2 -- >/dev/null
)
[[ $(<"$drop_sent/--") == "plain file" ]] || fail "Drop sends a file named --"
[[ -z $(ls -A "$HOME/.cache/omarchy/circle-drop") ]] || fail "Drop cleans up packed folders"
pass "Drop archives dash-prefixed folders independently and handles a file named --"

folder="$test_dir/"$'reports\n'
mkdir -p "$folder/part" "$test_dir/reports/part"
echo selected >"$folder/part/note"
echo sibling >"$test_dir/reports/part/note"
MOCK_SSH_MODE=drop run_circle drop nyc-a2 "$folder" "$folder/part" >/dev/null
for archive in reports_.tar.gz part.tar.gz; do
  [[ $(tar -xOzf "$drop_dir/$archive") == "selected" ]] || fail "Drop packed the wrong folder in $archive"
done
pass "Drop preserves trailing newlines in folder and parent names"

# The reason has to come through, also when the other side stops halfway a big file.
truncate -s 5M "$test_dir/large"
! error=$(MOCK_SSH_MODE=refuse run_circle drop nyc-a2 "$test_dir/large" 2>&1) || fail "Drop reports a failed transfer"
[[ $error == "omarchy-circle-drop: failed to send to nyc-a2: No space left on device" ]] || fail "Drop says why the other side refused" "$error"
pass "Drop reports the SSH failure"

cat >"$test_dir/bin/omarchy-file-select" <<'STUB'
#!/bin/bash
printf '%s' "${LC_ALL:-}" >"$HOME/picker-locale"
[[ -z ${PICK_STATUS:-} ]] || exit "$PICK_STATUS"
if [[ $* == *"--null"* ]]; then
  printf '%s\0' "${PICK_FILE:-$HOME/gone}"
else
  echo "${PICK_FILE:-$HOME/gone}"
fi
STUB
cat >"$test_dir/bin/omarchy-notification-send" <<'STUB'
#!/bin/bash
echo "$@" >"$HOME/notice"
STUB
chmod +x "$test_dir/bin/omarchy-"{file-select,notification-send}
unset OMARCHY_CIRCLE_NO_NOTIFY
LC_ALL=C.UTF-8 PICK_STATUS=1 run_circle drop nyc-a2
[[ $(<"$HOME/picker-locale") == "C.UTF-8" ]] || fail "Drop restores the user's locale for the file chooser"
[[ ! -e $HOME/notice ]] || fail "Cancelling the file chooser stays quiet"
! XDG_CACHE_HOME="$test_dir/large" PICK_FILE="$test_dir/large" run_circle drop nyc-a2 >/dev/null 2>&1 &&
  grep -Fq "$(omarchy-i18n circle.dropStageFailed "$test_dir/large/omarchy/circle-drop")" "$HOME/notice" ||
  fail "Drop identifies an unusable staging directory"
rm -f "$HOME/notice"
if PICK_STATUS=2 run_circle drop nyc-a2; then
  fail "Drop reports a chooser that failed to open"
fi
[[ -s $HOME/notice ]] || fail "Drop notifies when the chooser fails"
if run_circle drop nyc-a2 >/dev/null 2>&1; then
  fail "Drop refuses a vanished selection"
fi
grep -Fq "$HOME/gone" "$HOME/notice" || fail "Drop identifies a vanished selection"
! PICK_FILE="$test_dir/large" MOCK_SSH_MODE=refuse run_circle drop nyc-a2 >/dev/null 2>&1 &&
  grep -Fq "$(omarchy-i18n circle.dropTransferFailed)" "$HOME/notice" && grep -q "No space left" "$HOME/notice" ||
  fail "a refused drop from the panel says why"
! run_circle drop gone-box >/dev/null 2>&1 && grep -Fq "$(omarchy-i18n circle.dropPeerMissing gone-box)" "$HOME/notice" ||
  fail "a machine that's gone is reported in the panel"
pass "from the panel, Drop always says why it failed"

picked="$test_dir/"$'one\ntwo.txt'
printf 'selected\n' >"$picked"
PICK_FILE="$picked" MOCK_SSH_MODE=drop run_circle drop nyc-a2 >/dev/null
cmp "$picked" "$drop_dir/one_two.txt" || fail "Drop keeps a newline in a selection within one path"
pass "Drop sends a selection containing a newline"

(
  umask 077
  printf 'CIRCLE-DROP 1\nFILE 1 private.txt\nxEND\n' | OMARCHY_CIRCLE_NO_NOTIFY=1 "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null
)
[[ $(stat -c %a "$drop_dir/private.txt") == "600" ]] || fail "Drop respects the receiver's umask"
pass "Drop respects the receiver's umask"

# Tells the sender what's wrong, and doesn't let a filename format the notification.
chmod 500 "$drop_dir"
receive_err=$(printf 'CIRCLE-DROP 1\nFILE 1 a.txt\nxEND\n' | "$ROOT/bin/omarchy-circle-receive" nyc-a2 2>&1 >/dev/null) || true
chmod 700 "$drop_dir"
[[ $receive_err == "omarchy-circle-receive: Permission denied" ]] || fail "circle-receive explains a folder it can't write" "$receive_err"
printf 'CIRCLE-DROP 1\nFILE 1 <b>a<&#47;b>\nxEND\n' | PATH="$test_dir/bin:$PATH" "$ROOT/bin/omarchy-circle-receive" nyc-a2 >/dev/null
expected=$(omarchy-i18n circle.dropSavedFile '<b>a<&#47;b>' "$drop_dir")
grep -Fq -- "--body-text $expected" "$HOME/notice" || fail "circle-receive announces a filename as plain text" "$(<"$HOME/notice")"
pass "circle-receive explains failures and announces plain filenames"

# Another machine can take the name while someone is still choosing files.
circle_json="$XDG_CONFIG_HOME/omarchy/circle.json"
cat >"$test_dir/bin/omarchy-file-select" <<STUB
#!/bin/bash
jq --arg key "$peer_key" '.peers["renamed-a2"] = (.peers["nyc-a2"] + {name: "renamed-a2"}) | .peers["nyc-a2"].host_key = \$key' "$circle_json" >"$test_dir/swapped"
cat "$test_dir/swapped" >"$circle_json"
printf '%s\0' "$test_dir/peer.pub"
STUB
cat >"$test_dir/bin/ssh" <<STUB
#!/bin/bash
pins=\$(/usr/bin/ssh -G "\$@" 2>/dev/null | sed -n 's/^userknownhostsfile //p')
[[ \$(/usr/bin/ssh -G "\$@" | sed -n 's/^hostname //p') == "100.121.105.104" ]] || exit 1
grep -Fxq "circle-renamed-a2 $host_key" "\$pins" || exit 1
cat >/dev/null
echo "\$8" >"$test_dir/sent-to"
STUB
run_circle drop nyc-a2 >/dev/null
[[ $(<"$test_dir/sent-to") == "renamed-a2" ]] || fail "Drop sends to the machine that was picked, whatever it's called now" "$(<"$test_dir/sent-to")"
pass "files go to the machine that was picked"
