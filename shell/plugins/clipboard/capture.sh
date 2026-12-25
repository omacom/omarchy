#!/bin/bash

# Captures the current clipboard as a JSON entry on stdout. In watch mode,
# wl-paste invokes this with the payload on stdin and the mime as $1. Without
# arguments, it snapshots the current selection itself. In --clear-matching
# mode, it clears only if the live selection matches a removed history entry.

set -o pipefail
umask 077

capture_mode=${1:-}
case "$capture_mode" in
text) source_kind="text" ;;
image/*) source_kind="image" ;;
*) source_kind="" ;;
esac

case "${CLIPBOARD_STATE:-}" in
nil)
  [[ -n $source_kind ]] && printf '{"type":"empty","source":"%s"}\n' "$source_kind"
  exit 0
  ;;
clear|sensitive)
  [[ -n $source_kind ]] && printf '{"type":"%s"}\n' "$CLIPBOARD_STATE"
  exit 0
  ;;
esac

STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy"
IMAGE_DIR="$STATE_DIR/clipboard-images"
mkdir -p "$IMAGE_DIR"
chmod 700 "$IMAGE_DIR"

types=$(timeout 2s wl-paste --list-types 2>/dev/null || true)

if grep -qx 'x-kde-passwordManagerHint' <<<"$types"; then
  [[ -n $source_kind ]] && printf '{"type":"sensitive"}\n'
  exit 0
fi

tmp=
trap 'rm -f -- "$tmp"' EXIT

# The clipboard owner streams the copy and can stall without closing its end, so
# every read is bounded, and a copy cut off at the deadline is dropped, not kept.
read_copy() {
  timeout 2s "$@" >"$tmp" 2>/dev/null && [[ -s $tmp ]]
}

emit_image() {
  local mime="$1"
  local ext hash file meta inode gen
  shift

  ext=${mime#image/}
  [[ $ext == "jpeg" ]] && ext=jpg
  [[ $ext =~ ^[A-Za-z0-9]+$ ]] || return 0

  tmp=$(mktemp --tmpdir="$IMAGE_DIR" clipboard.XXXXXX) || return 0
  read_copy "$@" || return

  hash=$(sha256sum "$tmp" | awk '{print $1}')
  file="$IMAGE_DIR/$hash.$ext"
  if [[ $capture_mode == "--clear-matching" ]]; then
    jq -cn --arg path "$file" '{type:"image", path:$path}'
    return
  fi

  meta=$(
    {
      flock 9 || exit 1
      mv -f -- "$tmp" "$file" || exit 1
      gen=0
      [[ -f $IMAGE_DIR/.gen ]] && read -r gen <"$IMAGE_DIR/.gen" || true
      [[ $gen =~ ^[0-9]+$ ]] || gen=0
      gen=$((gen + 1))
      printf '%s\n' "$gen" >"$IMAGE_DIR/.gen"
      printf '%s %s\n' "$(stat -c '%i' -- "$file")" "$gen"
    } 9>"$IMAGE_DIR/.lock"
  ) || return 0
  read -r inode gen <<<"$meta"

  jq -cn --arg mime "$mime" --arg path "$file" --arg inode "$inode" --argjson gen "$gen" --arg captured_at "$(LC_TIME="$(omarchy-language locale 2>/dev/null)" date +'%A %H:%M')" \
    '{type:"image", mime:$mime, path:$path, inode:$inode, gen:$gen, capturedAt:$captured_at}'
}

emit_text() {
  tmp=$(mktemp --tmpdir="$STATE_DIR" clipboard.XXXXXX) || return 0
  read_copy "$@" || return

  perl -MEncode=decode,FB_CROAK,LEAVE_SRC -MJSON::PP=encode_json -0777 -e '
    my $raw = <STDIN>;
    exit unless length $raw;

    my $encoding;
    my $heuristic_encoding = 0;
    if ($raw =~ /^(?:\xFF\xFE|\xFE\xFF)/) {
      $encoding = "UTF-16";
    } elsif (length($raw) % 2 == 0 && index($raw, "\0") >= 0) {
      my $units = length($raw) / 2;
      my $nuls = $raw =~ tr/\0/\0/;

      # Neither byte lane can reach the padding threshold when the entire
      # payload contains fewer NULs than that, so avoid two full string passes.
      if ($nuls * 4 >= $units * 3) {
        my $even_bytes = $raw;
        $even_bytes =~ s/(.)./$1/sg;
        my $even_nuls = $even_bytes =~ tr/\0/\0/;
        undef $even_bytes;

        my $odd_bytes = $raw;
        $odd_bytes =~ s/.(.)/$1/sg;
        my $odd_nuls = $odd_bytes =~ tr/\0/\0/;

        # BOM-less UTF-16 is indistinguishable from NUL-separated bytes. Decode
        # only when at least three quarters of the code units have consistent
        # padding and fewer than one quarter have NULs in the opposite byte.
        if ($odd_nuls * 4 >= $units * 3 && $even_nuls * 4 < $units) {
          $encoding = "UTF-16LE";
          $heuristic_encoding = 1;
        } elsif ($even_nuls * 4 >= $units * 3 && $odd_nuls * 4 < $units) {
          $encoding = "UTF-16BE";
          $heuristic_encoding = 1;
        }
      }
    }

    my $text = $encoding ? eval { decode($encoding, $raw, FB_CROAK | LEAVE_SRC) } : undef;
    if ($heuristic_encoding && defined($text) && $text =~ /[\x00-\x08\x0E-\x1A\x1C-\x1F]/) {
      $text = undef;
    }
    $text = decode("UTF-8", $raw) unless defined $text;
    print "{\"type\":\"text\",\"text\":", encode_json($text), "}\n";
  ' <"$tmp"
}

capture_current() {
  for mime in image/png image/jpeg image/webp image/gif image/bmp image/tiff; do
    if grep -qx "$mime" <<<"$types"; then
      emit_image "$mime" wl-paste --type "$mime"
      if [[ $capture_mode != "--clear-matching" ]]; then return 0; fi
      rm -f -- "$tmp"
      tmp=
      break
    fi
  done

  if grep -q '^text/' <<<"$types" || grep -qx 'UTF8_STRING' <<<"$types" || grep -qx 'STRING' <<<"$types"; then
    emit_text wl-paste --type text --no-newline
  fi
}

case "$capture_mode" in
text) emit_text cat || printf '{"type":"disarm"}\n'; exit 0 ;;
image/*) emit_image "$1" cat || printf '{"type":"disarm"}\n'; exit 0 ;;
--clear-matching)
  # Read the current offer at deletion time, since the watchers can lag.
  # Keep the removed entries on fd 3 while streaming the offer on stdin.
  if jq -en --slurpfile removed /dev/fd/3 '
    any(inputs; . as $entry | any($removed[0][];
        .type == $entry.type
        and (if .type == "image" then .path == $entry.path else .text == $entry.text end)))
  ' 3<&0 < <(trap 'rm -f -- "$tmp"' EXIT; capture_current) >/dev/null; then
    # A new offer can arrive during the transfer. Check the types again
    # before clearing, though equal types cannot identify the owner.
    if after=$(timeout 2s wl-paste --list-types 2>/dev/null) && [[ $after == "$types" ]]; then
      wl-copy --clear </dev/null
    fi
  fi
  ;;
*) capture_current ;;
esac
