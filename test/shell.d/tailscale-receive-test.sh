#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

WORKDIR=$(mktemp -d)
cleanup() { rm -rf "$WORKDIR"; }
trap cleanup EXIT

downloads="$WORKDIR/downloads"
mkdir -p "$WORKDIR/bin" "$WORKDIR/notifications" "$downloads" "$WORKDIR/outbox"
printf 'mine' >"$downloads/unrelated.txt"

# Stands in for the daemon handing over whatever is waiting in the inbox. A
# decoy is whatever else drops into the downloads directory while Taildrop is
# still blocking on the next delivery.
cat >"$WORKDIR/bin/tailscale" <<SH
#!/bin/bash
if [[ \${3:-} == "--targets" ]]; then
  printf '100.64.0.1\tfirst-device\nfd7a:115c:a1e0::2\tsecond-device\toffline; last seen 1h ago\n'
  exit 0
fi
if [[ \$2 == "cp" ]]; then
  [[ \$7 == "[fd7a:115c:a1e0::2]:" ]] || exit 1
  cp -- "\$6" "$WORKDIR/outbox/\${4#--name=}"
  exit
fi
target="\${*: -1}"
[[ -n \${DECOY:-} ]] && printf 'iso' >"$downloads/\$DECOY"
mv "$WORKDIR/outbox/"* "\$target/"
SH

cat >"$WORKDIR/bin/busctl" <<SH
#!/bin/bash
printf '%s\0' "\$@" >"\$(mktemp "$WORKDIR/notifications/call.XXXXXXXX")"
SH

chmod +x "$WORKDIR/bin/"*

receive() {
  local expected="$1"
  shift

  rm -f "$WORKDIR/notifications/"*
  OMARCHY_PATH="$ROOT" PATH="$WORKDIR/bin:$ROOT/bin:$PATH" "$@" "$ROOT/bin/omarchy-tailscale-receive" --once "$downloads"

  for _ in {1..50}; do
    (($(find "$WORKDIR/notifications" -type f | wc -l) >= expected)) && break
    sleep 0.1
  done
}

printf 'png' >"$WORKDIR/outbox/photo.png"
printf 'png' >"$WORKDIR/outbox/Vacation Photo.PNG"
printf 'pdf' >"$WORKDIR/outbox/notes with space.pdf"
# A sender picks the name and the contents, so a received .desktop is an
# attacker-chosen application launcher: it must never be one click from running.
printf '[Desktop Entry]\nType=Application\nExec=touch %s/pwned\n' "$WORKDIR" >"$WORKDIR/outbox/evil.desktop"
# The launcher suffix is matched case-insensitively, so a mixed-case name hides
# nothing: this one must be held back from the click just like evil.desktop.
printf '[Desktop Entry]\nType=Application\nExec=touch %s/pwned2\n' "$WORKDIR" >"$WORKDIR/outbox/Trap.DESKTOP"
receive 5 env

notification_files=("$WORKDIR/notifications/"*)
(( ${#notification_files[@]} == 5 )) || fail "taildrop receive announces each delivery once"

[[ -f $downloads/photo.png && -f "$downloads/Vacation Photo.PNG" && -f "$downloads/notes with space.pdf" &&
  -f $downloads/evil.desktop && -f $downloads/Trap.DESKTOP ]] ||
  fail "taildrop receive saves incoming files" "$(ls "$downloads")"
pass "taildrop receive saves incoming files"

# --no-open: the file is announced like any other, but the toast carries no
# click command at all.
assert_notification() {
  local opens=true
  if [[ $1 == "--no-open" ]]; then
    opens=false
    shift
  fi
  local path=$1 name=${1##*/} file i key open_json='' open_index=-1 image_index=-1 urgency_found=false glyph='' image=''
  local headline=${2:-Received $name} body=${3:-Saved to $downloads}
  local -a args

  for file in "$WORKDIR/notifications/"*; do
    mapfile -d '' -t args <"$file"
    [[ ${args[11]} == "$headline" ]] || continue
    [[ ${args[10]} == '' && ${args[12]} == "$body" ]] ||
      fail "taildrop receive keeps the app icon empty and reports the save location" "$name: ${args[12]}"

    for ((i = 15; i < 15 + 3 * ${args[14]}; i += 3)); do
      key=${args[i]}
      case $key in
      urgency)
        urgency_found=true
        [[ ${args[i + 2]} == 2 ]] || fail "taildrop receive keeps critical urgency" "$name"
        ;;
      omarchy-glyph) glyph=${args[i + 2]} ;;
      image-path) image=${args[i + 2]}; image_index=$((i + 2)) ;;
      omarchy-exec-argv) open_json=${args[i + 2]}; open_index=$((i + 2)) ;;
      esac
    done

    $urgency_found || fail "taildrop receive sets an urgency" "$name"
    case ${name,,} in
    *.png)
      [[ $image == "$path" && $glyph == 󰒊 ]] || fail "taildrop receive previews images over the send glyph" "$name: image=$image glyph=$glyph"
      ;;
    *)
      [[ -z $image && $glyph == 󰒊 ]] || fail "taildrop receive gives other files the send glyph" "$name: image=$image glyph=$glyph"
      ;;
    esac
    if $opens; then
      [[ -n $open_json ]] && jq -e --arg path "$path" '. == ["xdg-open", $path]' <<<"$open_json" >/dev/null ||
        fail "taildrop receive keeps the literal click-to-open argv" "$name: $open_json"
    else
      (( open_index < 0 )) || fail "taildrop receive wires no click to a received launcher" "$name: $open_json"
    fi
    for ((i = 0; i < ${#args[@]}; i++)); do
      if [[ ${args[i]} == *"$path"* ]] && (( i != open_index && i != image_index )); then
        fail "taildrop receive exposes the file path only in the open argv and preview" "$name: ${args[i]}"
      fi
    done
    return 0
  done

  fail "taildrop receive announces the expected file" "$name"
}

assert_notification "$downloads/photo.png"
assert_notification "$downloads/Vacation Photo.PNG"
assert_notification "$downloads/notes with space.pdf"
pass "taildrop receive previews images over the send glyph and gives other files the glyph"
pass "taildrop receive keeps critical urgency and literal click-to-open paths"

# A .desktop file still gets announced, but its click must not dispatch it: on a
# desktop that honors launchers, opening one runs its Exec line, and the sender
# chose both the name and the contents.
assert_notification --no-open "$downloads/evil.desktop"
pass "taildrop receive refuses to one-click launch a received .desktop file"

# A mixed-case suffix must be held back the same way: the guard lowercases the
# name before matching, so Trap.DESKTOP is still a launcher.
assert_notification --no-open "$downloads/Trap.DESKTOP"
pass "taildrop receive holds back a mixed-case .desktop name from the click"

[[ -f $downloads/unrelated.txt ]] || fail "taildrop receive leaves unrelated downloads alone"
pass "taildrop receive leaves the rest of the downloads directory alone"

# A second delivery of the same name, alongside a download that arrives while
# Taildrop is waiting.
printf 'png' >"$WORKDIR/outbox/photo.png"
receive 1 env DECOY=browser-download.iso

notification_files=("$WORKDIR/notifications/"*)

[[ -f $downloads/photo-1.png ]] || fail "taildrop receive keeps both files on a name clash" "$(ls "$downloads")"
(( ${#notification_files[@]} == 1 )) || fail "taildrop receive announces the collision once"
assert_notification "$downloads/photo-1.png"
pass "taildrop receive keeps both files on a name clash"

[[ -f $downloads/browser-download.iso ]] || fail "taildrop receive keeps the concurrent download"
pass "taildrop receive ignores downloads that arrive while it waits"

[[ -z $(ls -A "$downloads/.omarchy-taildrop") ]] ||
  fail "taildrop receive empties its staging directory" "$(ls -A "$downloads/.omarchy-taildrop")"
pass "taildrop receive empties its staging directory"

# Keep upstream's localized title and save location.
printf 'da\n' >"$WORKDIR/language"
printf 'png' >"$WORKDIR/outbox/Translated Image.png"
receive 1 env OMARCHY_LANGUAGE_FILE="$WORKDIR/language"
assert_notification "$downloads/Translated Image.png" "Modtaget Translated Image.png" "Gemt til $downloads"
pass "taildrop receive preserves localized notifications"

# A save location under HOME reads as ~, not the expanded path.
printf 'png' >"$WORKDIR/outbox/home.png"
receive 1 env HOME="$WORKDIR"
assert_notification "$downloads/home.png" "Received home.png" "Saved to ~/downloads"
pass "taildrop receive shortens a save location under HOME"

# A broken symlink at the target name counts as taken and advances the suffix.
ln -s "$WORKDIR/does-not-exist" "$downloads/broken.txt"
printf 'delivered' >"$WORKDIR/outbox/broken.txt"
receive 1 env
[[ -f $downloads/broken-1.txt && $(<"$downloads/broken-1.txt") == "delivered" ]] ||
  fail "taildrop receive advances past a broken symlink" "$(ls -la "$downloads")"
pass "taildrop receive advances past a broken symlink"

# A clipboard entry keeps its exact bytes and MIME type until the user
# runs the notification action, even when Taildrop has renamed the transfer.
clipboard_downloads="$downloads/Taildrop Clipboard"
mkdir "$WORKDIR/runtime"
cat >"$WORKDIR/bin/wl-copy" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$CLIPBOARD_MIME"
cat >"$CLIPBOARD_BYTES"
SH
chmod +x "$WORKDIR/bin/wl-copy"
export CLIPBOARD_MIME="$WORKDIR/clipboard-mime" CLIPBOARD_BYTES="$WORKDIR/clipboard-bytes"

assert_clipboard_delivery() {
  local name=$1 mime=$2 description=$3 expected="$WORKDIR/expected" i image=""
  local -a args action
  local plain_body=""
  cat >"$expected"
  cp -- "$expected" "$WORKDIR/outbox/$name"
  rm -f -- "$CLIPBOARD_BYTES"
  receive 1 env XDG_RUNTIME_DIR="$WORKDIR/runtime"

  [[ ! -e $downloads/$name && ! -e $CLIPBOARD_BYTES && -f $clipboard_downloads/$name ]] ||
    fail "received clipboard items wait in the recovery folder for a click"
  [[ $(stat -c '%a' -- "$clipboard_downloads/$name") == 600 ]] ||
    fail "only the recipient can read the stored clipboard payload"

  notification_files=("$WORKDIR/notifications/"*)
  mapfile -d '' -t args <"${notification_files[0]}"
  [[ ${args[11]} == "Clipboard item received" && ${args[12]} == "$description" ]] ||
    fail "clipboard notifications show the expected description" "${args[12]}"

  for ((i = 15; i < 15 + 3 * ${args[14]}; i += 3)); do
    case ${args[i]} in
      image-path) image=${args[i + 2]} ;;
      omarchy-plain-body) plain_body=${args[i + 2]} ;;
      omarchy-actions)
        mapfile -d '' -t action < <(jq -je '
          .[0] | select(.label == "Put on clipboard") | .argv[] + "\u0000"
        ' <<<"${args[i + 2]}")
        ;;
    esac
  done
  (( ${#action[@]} > 0 )) || fail "clipboard notification has a Put on clipboard action"
  [[ $plain_body == true ]] || fail "clipboard notifications request literal body rendering"

  if [[ $mime == image/* ]]; then
    [[ $image == "${action[-1]}" ]] && cmp -s -- "$expected" "$image" ||
      fail "clipboard notification previews the received image"
  fi

  PATH="$WORKDIR/bin:$PATH" "${action[@]}"
  [[ $(<"$CLIPBOARD_MIME") == $'--type\n'"$mime" ]] ||
    fail "clipboard action preserves the payload MIME type"
  cmp -s -- "$expected" "$CLIPBOARD_BYTES" || fail "clipboard action preserves the full payload"
  [[ -z $(ls -A "$clipboard_downloads") ]] ||
    fail "clipboard action removes the recovery copy"
}

printf '%s' '--exec' |
  assert_clipboard_delivery 'omarchy-clipboard-01234567-89ab-cdef-0123-456789abcdef.txt' 'text/plain;charset=utf-8' '--exec'
printf 'First line\nSecond line\n\n' |
  assert_clipboard_delivery 'omarchy-clipboard-01234567-89ab-cdef-0123-456789abcdef.txt' 'text/plain;charset=utf-8' $'First line\nSecond line'
printf '\211PNG\r\n\032\n\000\377' |
  assert_clipboard_delivery 'omarchy-clipboard-01234567-89ab-cdef-0123-456789abcdef (1).png' image/png Image
pass "clipboard deliveries preserve text and image payloads until the notification action runs"

# Tiny's notification wrapper returns success without showing a notification.
# The transfer must still be retrievable after a suppressed card.
touch "$WORKDIR/runtime/omarchy-tiny"
name=omarchy-clipboard-01234567-89ab-cdef-0123-456789abcdef.txt
printf 'recoverable' >"$WORKDIR/outbox/$name"
receive 0 env XDG_RUNTIME_DIR="$WORKDIR/runtime"
[[ $(<"$clipboard_downloads/$name") == recoverable ]] ||
  fail "a suppressed notification leaves a recoverable clipboard file"
rm -f -- "$WORKDIR/runtime/omarchy-tiny" "$clipboard_downloads/$name"
pass "clipboard deliveries can be recovered when a notification is suppressed"

# Exercise the sender and receiver together. A long selection is larger than
# the preview and includes a trailing newline and an embedded NUL.
cat >"$WORKDIR/bin/omarchy-menu-select" <<'SH'
#!/bin/bash
[[ $3 == *' · Offline' ]] || exit 2
printf '%s' "$3"
SH
chmod +x "$WORKDIR/bin/omarchy-menu-select"

long_text="$WORKDIR/long-text"
printf '%09000d\nwith a NUL\0and a trailing newline\n' 0 >"$long_text"
OMARCHY_PATH="$ROOT" PATH="$WORKDIR/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-send" text <"$long_text"
sent_files=("$WORKDIR/outbox/"*)
[[ ${#sent_files[@]} == 1 && ${sent_files[0]} == */omarchy-clipboard-*.txt ]] ||
  fail "clipboard sender marks the transfer as clipboard text"
cmp -s -- "$long_text" "${sent_files[0]}" || fail "sender preserves all selected text"
receive 1 env XDG_RUNTIME_DIR="$WORKDIR/runtime"
notification_files=("$WORKDIR/notifications/"*)
mapfile -d '' -t args <"${notification_files[0]}"
[[ ${args[12]} == "$(printf '%0500d' 0)…" ]] || fail "clipboard notification bounds long text"
[[ ! -e $downloads/${sent_files[0]##*/} ]] || fail "receiver recognizes the sender's clipboard filename"
pass "clipboard sender transfers the full text to the selected device"

# When the tailscale CLI is missing from PATH, clipboard send fails cleanly
# with the localized message instead of leaking bash's command-not-found error
# or opening the device chooser.
no_tailscale_bin="$WORKDIR/no-tailscale-bin"
mkdir -p "$no_tailscale_bin"
for cmd in bash cat mktemp rm; do
  ln -s "$(command -v "$cmd")" "$no_tailscale_bin/$cmd"
done
cat >"$no_tailscale_bin/omarchy-notification-send" <<SH
#!/bin/bash
printf '%s\0' "\$@" >"$WORKDIR/missing-notification"
SH
cat >"$no_tailscale_bin/omarchy-menu-select" <<SH
#!/bin/bash
: >"$WORKDIR/missing-chooser.called"
SH
chmod +x "$no_tailscale_bin/omarchy-notification-send" "$no_tailscale_bin/omarchy-menu-select"

missing_status=0
printf 'hello' |
  OMARCHY_PATH="$ROOT" HOME="$WORKDIR" PATH="$no_tailscale_bin:$ROOT/bin" \
    "$ROOT/bin/omarchy-clipboard-send" text || missing_status=$?
(( missing_status == 1 )) ||
  fail "clipboard send exits 1 when tailscale CLI is missing" "exit=$missing_status"
[[ ! -e $WORKDIR/missing-chooser.called ]] ||
  fail "clipboard send skips the device chooser when tailscale CLI is missing"
mapfile -d '' -t missing_args <"$WORKDIR/missing-notification"
[[ ${missing_args[-2]} == "$(jq -r '."clipboard.sendFailed"' "$ROOT/default/i18n/en/cli.json")" &&
  ${missing_args[-1]} == "$(jq -r '."tailscale.notInstalled"' "$ROOT/default/i18n/en/cli.json")" ]] ||
  fail "clipboard send shows the clean missing-tailscale notification" "${missing_args[-1]}"
pass "clipboard send refuses cleanly when the tailscale CLI is missing"
