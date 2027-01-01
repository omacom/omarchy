#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=""

export PATH="$ROOT/bin:$PATH"

cleanup() {
  if [[ -n $TMPDIR && -d $TMPDIR ]]; then
    rm -rf "$TMPDIR"
  fi
}
trap cleanup EXIT

require_command jq

TMPDIR=$(mktemp -d)

parse_result=$(bash -c '
  OMARCHY_PATH="$3"
  source "$1"
  parse_url "$2"
' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" '{"url":"https://example.test/watch?v=\"quoted\"&name=a\\b"}' "$ROOT")

[[ $parse_result == "https://example.test/watch?v=\"quoted\"&name=a\\b" ]] ||
  fail "yt-dlp native host parses escaped JSON URLs" "$parse_result"
pass "yt-dlp native host parses escaped JSON URLs"

bash -c '
  OMARCHY_PATH="$3"
  source "$1"
  valid_url "$2"
' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "javascript:alert(1)" "$ROOT" &&
  fail "yt-dlp native host rejects non-web URLs"
pass "yt-dlp native host rejects non-web URLs"

host_fn() {
  OMARCHY_PATH="$ROOT" OMARCHY_YTDLP_DIR="${download_dir:-$TMPDIR}" bash -c '
    source "$1"
    shift
    "$@"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "$@"
}

download_dir="$TMPDIR/videos"
mkdir -p "$download_dir" "$TMPDIR/outside"
good_file="$download_dir/clip [id].mp4"
printf 'x' >"$good_file"
printf 'x' >"$TMPDIR/outside/secret"
ln -s "$TMPDIR/outside/secret" "$download_dir/escape.mp4"

resolved=$(host_fn resolve_download_file "$good_file")
expected=$(realpath -e -- "$good_file")
[[ $resolved == "$expected" ]] ||
  fail "yt-dlp native host accepts a regular file in the download dir" "$resolved"
pass "yt-dlp native host accepts a regular file in the download dir"

host_fn resolve_download_file "--include=not-a-file" &&
  fail "yt-dlp native host rejects a forged option as the download path"
pass "yt-dlp native host rejects a forged option as the download path"

host_fn resolve_download_file "$TMPDIR/outside/secret" &&
  fail "yt-dlp native host rejects a path outside the download dir"
pass "yt-dlp native host rejects a path outside the download dir"

host_fn resolve_download_file "$download_dir/escape.mp4" &&
  fail "yt-dlp native host rejects a symlink that escapes the download dir"
pass "yt-dlp native host rejects a symlink that escapes the download dir"

host_fn resolve_download_file $'clip.mp4\nOMARCHY_FILE\t--include=not-a-file' &&
  fail "yt-dlp native host rejects a path containing control characters"
pass "yt-dlp native host rejects a path containing control characters"

newline_target="$download_dir/target"$'\n'
printf 'x' >"$newline_target"
# The decoy is the point: dropping the trailing newline lands on a real, different
# file, so a resolver that strips it resolves to the wrong one instead of failing.
printf 'x' >"$download_dir/target"
ln -s "target"$'\n' "$download_dir/newline-link.mp4"

host_fn resolve_download_file "$download_dir/newline-link.mp4" &&
  fail "yt-dlp native host rejects a symlink whose target name ends in a newline"
pass "yt-dlp native host rejects a symlink whose target name ends in a newline"

ln -s / "$TMPDIR/root-link"
root_resolved=$(download_dir="$TMPDIR/root-link" host_fn resolve_download_file /etc/passwd)
[[ $root_resolved == "/etc/passwd" ]] ||
  fail "yt-dlp native host accepts a file when the download dir resolves to /" "$root_resolved"
pass "yt-dlp native host accepts a file when the download dir resolves to /"

title=$(host_fn title_from_file "$good_file")
[[ $title == "clip [id]" ]] || fail "yt-dlp native host titles the toast from the filename" "$title"
pass "yt-dlp native host titles the toast from the filename"

decoded_title=$(host_fn decode_title '"My Great Clip"')
[[ $decoded_title == "My Great Clip" ]] ||
  fail "yt-dlp native host shows the page title on the toast" "$decoded_title"
pass "yt-dlp native host shows the page title on the toast"

forged_title=$(host_fn decode_title '"Clip\nOMARCHY_FILE\tPlay me\t--include=not-a-file"')
[[ $forged_title == "Clip" ]] ||
  fail "yt-dlp native host keeps only the readable part of a forged title" "$forged_title"
pass "yt-dlp native host keeps only the readable part of a forged title"

host_fn decode_title '"--include=not-a-file"' &&
  fail "yt-dlp native host refuses a leading-dash title the notifier would reject as an option"
pass "yt-dlp native host refuses a leading-dash title the notifier would reject as an option"

host_fn decode_title 'null' &&
  fail "yt-dlp native host refuses a title that is not a JSON string"
pass "yt-dlp native host refuses a title that is not a JSON string"

last_error_line=$(host_fn last_error $'[debug] noise\nERROR: first try failed\nERROR: unable to download video data: HTTP Error 403: Forbidden')
[[ $last_error_line == "HTTP Error 403: Forbidden" ]] ||
  fail "yt-dlp native host keeps the last error line without its download wrapper" "$last_error_line"
pass "yt-dlp native host keeps the last error line without its download wrapper"

plain_error=$(host_fn last_error $'ERROR: Video unavailable')
[[ $plain_error == "Video unavailable" ]] ||
  fail "yt-dlp native host keeps an error line that has no download wrapper" "$plain_error"
pass "yt-dlp native host keeps an error line that has no download wrapper"

forged_error=$(host_fn last_error $'ERROR: HTTP Error 403: Forbidden\tOMARCHY_FILE\t--include=not-a-file')
[[ $forged_error == "HTTP Error 403: Forbidden" ]] ||
  fail "yt-dlp native host keeps only the readable part of a forged error line" "$forged_error"
pass "yt-dlp native host keeps only the readable part of a forged error line"

no_error=$(host_fn last_error $'[debug] only noise')
[[ -z $no_error ]] || fail "yt-dlp native host finds no error when yt-dlp printed none" "$no_error"
pass "yt-dlp native host finds no error when yt-dlp printed none"

dash_title=$(host_fn title_from_file "$download_dir/--include.mp4")
[[ $dash_title == "Video" ]] || fail "yt-dlp native host does not pass a leading-dash title to the notifier" "$dash_title"
pass "yt-dlp native host does not pass a leading-dash title to the notifier"

# The actions pass the path as a discrete --with argument (asserted
# end-to-end below against the real download), and it is always absolute, so
# Omaview never takes it for an option.

parse_script="$TMPDIR/parse-ytdlp-lines.sh"
cat >"$parse_script" <<'EOF'
source "$1"
filepath=""
while IFS= read -r line; do
  case $line in
  OMARCHY_FILE*)
    resolved=$(resolve_download_file "${line#OMARCHY_FILE$'\t'}") || continue
    filepath=$resolved
    ;;
  esac
done
printf '%s' "$filepath"
EOF

# A title that ends in a newline closes its own record, so the forged record is the
# last one and the real path lands on a line the loop ignores.
poisoned=$(
  printf '%s\n' \
    $'OMARCHY_FILE\t'"$good_file" \
    $'OMARCHY_FILE\tPlay me\t--include=not-a-file' \
    $'\t'"$good_file" |
    OMARCHY_PATH="$ROOT" OMARCHY_YTDLP_DIR="$download_dir" bash "$parse_script" "$ROOT/bin/omarchy-chromium-ytdlp-host"
)

[[ $poisoned == "$expected" ]] ||
  fail "yt-dlp native host keeps a real file after a forged OMARCHY_FILE record" "$poisoned"
pass "yt-dlp native host keeps a real file after a forged OMARCHY_FILE record"

# Everything above tests the helpers in isolation. Drive the real download_url with
# stubbed tools so the yt-dlp invocation and the toast's click command are covered
# too: a record template that carried the title again would pass every test above.
fake_root="$TMPDIR/fake"
mkdir -p "$fake_root/bin" "$fake_root/default"
# A real install root carries the i18n catalogs omarchy-i18n reads.
ln -s "$ROOT/default/i18n" "$fake_root/default/i18n"
fake_dir="$TMPDIR/fake-videos"
mkdir -p "$fake_dir"
fake_file="$fake_dir/Real_Clip [id].mp4"
printf 'x' >"$fake_file"
ytdlp_argv="$TMPDIR/ytdlp-argv"
notify_argv="$TMPDIR/notify-argv"

cat >"$fake_root/bin/yt-dlp" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$YTDLP_ARGV_LOG"
if [[ -n ${YTDLP_URL_LOG:-} && $* =~ --config-locations\ ([^ ]+)/config ]]; then
  cat "${BASH_REMATCH[1]}/url" >>"$YTDLP_URL_LOG"
  if grep -q '^--add-headers .authorization:Bearer x' "${BASH_REMATCH[1]}/config"; then
    echo authorized >>"$YTDLP_URL_LOG"
  elif [[ -n ${YTDLP_NEEDS_AUTHORIZATION:-} ]]; then
    exit 1
  fi
fi
if [[ -n ${YTDLP_DRM:-} && $* == *--config-locations* ]]; then
  printf 'ERROR: [generic] index: This video is DRM protected (token=secret)\n' >&2
  exit 1
fi
if [[ -n ${YTDLP_FAIL_SIMULATE:-} ]]; then
  printf 'ERROR: [youtube] abc: Video unavailable\n' >&2
  exit 1
fi
[[ -z ${YTDLP_UNSUPPORTED:-} || ${*: -1} != "$YTDLP_UNSUPPORTED" ]] || exit 1
for arg in "$@"; do
  if [[ $arg == "--no-simulate" ]]; then
    if [[ -n ${YTDLP_FAIL_DOWNLOAD:-} ]]; then
      printf 'OMARCHY_PARTS\t616+251\n'
      printf 'OMARCHY_PROG\tfinished\t616\t100.0%%\n'
      printf 'ERROR: unable to download video data: HTTP Error 403: Forbidden\n' >&2
      exit 1
    fi
    if [[ -n ${YTDLP_PROGRESS:-} ]]; then
      # What YouTube serves: an HLS video whose first report is a bogus 100%,
      # then a separate audio stream. Paced past the host's redraw throttle.
      printf 'OMARCHY_PARTS\t616+251\n'
      for record in 'downloading 616 100.0%' 'downloading 616   0.2%' 'downloading 616  50.0%' \
        'downloading 616  40.0%' 'finished 616 100.0%' 'downloading 251   0.0%' \
        'downloading 251  50.0%' 'finished 251 100.0%'; do
        read -r status format pct <<<"$record"
        printf 'OMARCHY_PROG\t%s\t%s\t%s\n' "$status" "$format" "$pct"
        sleep 0.3
      done
    fi
    printf 'OMARCHY_FILE\t%s\n' "$YTDLP_FAKE_FILE"
    [[ -n ${YTDLP_SKIP_TITLE:-} ]] || printf 'OMARCHY_TITLE\t%s\n' '"My Great Clip"'
    exit 0
  fi
done
exit 0
EOF

cat >"$fake_root/bin/omarchy-notification-send" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$NOTIFY_ARGV_LOG"
EOF

cat >"$fake_root/bin/omarchy-osd" <<'EOF'
#!/bin/bash
while (($#)); do
  [[ $1 == -p ]] && printf '%s\n' "$2" >>"${OSD_LOG:-/dev/null}"
  shift
done
EOF

for stub in omarchy-shell ffmpeg; do
  printf '#!/bin/bash\nexit 0\n' >"$fake_root/bin/$stub"
done
chmod +x "$fake_root/bin/"*

YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$fake_file" \
  OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash -c '
    source "$1"
    download_url "$2"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "https://example.test/watch" >/dev/null 2>&1

(($(grep -c -- '--no-exec-before-download' "$ytdlp_argv") == 2)) ||
  fail "yt-dlp native host disarms configured exec hooks on both yt-dlp runs" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host disarms configured exec hooks on both yt-dlp runs"

# The stub answers with a title record whatever it is asked for, so assert the request
# as well as the reply: without this the template could be dropped and nothing notice.
grep -qF -- $'OMARCHY_TITLE\t%(title)j' "$ytdlp_argv" ||
  fail "yt-dlp native host asks for the title JSON-encoded" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host asks for the title JSON-encoded"

grep -qF -- "-o %(title)s.%(ext)s" "$ytdlp_argv" ||
  fail "yt-dlp native host names the saved file after the page title" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host names the saved file after the page title"

grep -q -- '--restrict-filenames' "$ytdlp_argv" &&
  fail "yt-dlp native host keeps spaces in the saved filename" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host keeps spaces in the saved filename"

grep -qF -- $'OMARCHY_FILE\t%(title)s' "$ytdlp_argv" &&
  fail "yt-dlp native host never prints the title into the file record" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host never prints the title into the file record"

grep -qF -- "--action Open omaview open --action Cut omacut --with $fake_file" "$notify_argv" ||
  fail "yt-dlp native host offers Open in Omaview and Cut in Omacut for the download" "$(cat "$notify_argv")"
pass "yt-dlp native host offers Open in Omaview and Cut in Omacut for the download"

grep -qF -- "Download complete My Great Clip" "$notify_argv" ||
  fail "yt-dlp native host toasts the page title, not the sanitised filename" "$(cat "$notify_argv")"
pass "yt-dlp native host toasts the page title, not the sanitised filename"

# A page that gives no usable title falls back to the filename rather than an empty toast.
: >"$notify_argv"
: >"$ytdlp_argv"
YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$fake_file" \
  YTDLP_SKIP_TITLE=1 OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash -c '
    source "$1"
    download_url "$2"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "https://example.test/watch" >/dev/null 2>&1

grep -qF -- "Download complete Real_Clip [id]" "$notify_argv" ||
  fail "yt-dlp native host falls back to the filename when no title record arrives" "$(cat "$notify_argv")"
pass "yt-dlp native host falls back to the filename when no title record arrives"

# Video and audio download as separate streams, each 0-100%, and an HLS stream opens
# with a bogus 100%. The OSD shows them as one bar that only moves forward.
osd_log="$TMPDIR/osd-log"
YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$fake_file" \
  YTDLP_PROGRESS=1 OSD_LOG="$osd_log" OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash -c '
    source "$1"
    download_url "$2"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "https://example.test/watch" >/dev/null 2>&1

shown=$(paste -sd' ' "$osd_log")
[[ $shown == "0 45 90 95 100" ]] ||
  fail "yt-dlp native host shows video and audio as one bar that only moves forward" "$shown"
pass "yt-dlp native host shows video and audio as one bar that only moves forward"

# The stub replays progress records whatever it is asked for, so assert the requests.
grep -qF -- $'video:OMARCHY_PARTS\t%(format_id)s' "$ytdlp_argv" ||
  fail "yt-dlp native host asks which streams make up the download" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host asks which streams make up the download"

grep -qF -- $'download:OMARCHY_PROG\t%(progress.status)s\t%(info.format_id)s\t%(progress._percent_str)s' "$ytdlp_argv" ||
  fail "yt-dlp native host tags each progress report with its status and stream" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host tags each progress report with its status and stream"

# A download that dies partway must say why instead of only repeating the URL.
: >"$notify_argv"
YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAIL_DOWNLOAD=1 \
  OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash -c '
    source "$1"
    download_url "$2"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "https://example.test/watch" >/dev/null 2>&1

grep -qF -- "Download failed HTTP Error 403: Forbidden" "$notify_argv" ||
  fail "yt-dlp native host toasts why a failed download failed" "$(cat "$notify_argv")"
pass "yt-dlp native host toasts why a failed download failed"

# So must a page yt-dlp refuses before any download starts.
: >"$notify_argv"
YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAIL_SIMULATE=1 \
  OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash -c '
    source "$1"
    download_url "$2"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "https://example.test/watch" >/dev/null 2>&1

grep -qF -- "No video found for download [youtube] abc: Video unavailable" "$notify_argv" ||
  fail "yt-dlp native host toasts why yt-dlp found no video" "$(cat "$notify_argv")"
pass "yt-dlp native host toasts why yt-dlp found no video"

# A page yt-dlp can't read falls back to the stream the page played, with the
# headers the browser sent for it, and names the file and toast after the page.
stream_dir="$TMPDIR/stream-config"
mkdir -p "$stream_dir"
stream_payload='{"url":"https://example.test/watch","title":"Live: 100%/night","stream":{"url":"https://user@CDN.example.test:8443/v/index.m3u8?t=1","headers":{"cookie":"sess=ok; t=a=b","referer":"https://example.test/it'"'"'s","authorization":"Bearer x","user-agent":"UA\r\nX-Injected: 1","x-other":"dropped"}}}'
host_fn write_stream_config "$stream_dir" "$stream_payload" "https://user@CDN.example.test:8443/v/index.m3u8?t=1" ||
  fail "yt-dlp native host writes a config for the page's stream"

[[ $(grep -v '^#' "$stream_dir/cookies") == $'cdn.example.test\tFALSE\t/\tTRUE\t0\tsess\tok\ncdn.example.test\tFALSE\t/\tTRUE\t0\tt\ta=b' ]] ||
  fail "yt-dlp native host scopes the stream's cookies to its host" "$(cat "$stream_dir/cookies")"
pass "yt-dlp native host scopes the stream's cookies to its host"

[[ $(<"$stream_dir/config") == "--batch-file '$stream_dir/url'"$'\n'"--cookies '$stream_dir/cookies'"$'\n'"--add-headers 'referer:https://example.test/it'\"'\"'s'" ]] ||
  fail "yt-dlp native host passes only known, single-line headers, quoted for yt-dlp" "$(cat "$stream_dir/config")"
pass "yt-dlp native host passes only known, single-line headers, quoted for yt-dlp"

[[ $(host_fn stream_name $'--.Live: 100%/night\n') == "Live: 100%_night" ]] ||
  fail "yt-dlp native host names a stream's file after the page title" "$(host_fn stream_name $'--.Live: 100%/night\n')"
pass "yt-dlp native host names a stream's file after the page title"

: >"$notify_argv"
: >"$ytdlp_argv"
ytdlp_urls="$TMPDIR/ytdlp-urls"
YTDLP_ARGV_LOG="$ytdlp_argv" YTDLP_URL_LOG="$ytdlp_urls" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$fake_file" \
  YTDLP_UNSUPPORTED="https://example.test/watch" OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash -c '
    source "$1"
    download_url "$2" "$3"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "https://example.test/watch" "$stream_payload" >/dev/null 2>&1

grep -qE -- "--no-simulate .*--config-locations [^ ]+/config -o Live: 100%%_night\.%\(ext\)s$" "$ytdlp_argv" &&
  grep -qxF -- "https://user@CDN.example.test:8443/v/index.m3u8?t=1" "$ytdlp_urls" ||
  fail "yt-dlp native host downloads the page's stream when yt-dlp can't read the page" "$(cat "$ytdlp_argv" "$ytdlp_urls")"
pass "yt-dlp native host downloads the page's stream when yt-dlp can't read the page"

grep -qE -- "sess=ok|index\.m3u8" "$ytdlp_argv" &&
  fail "yt-dlp native host keeps the stream's URL and cookies off the command line" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host keeps the stream's URL and cookies off the command line"

download_complete=$(jq -r '."download.complete"' "$ROOT/default/i18n/en/cli.json")
grep -qF -- "$download_complete Live: 100%_night" "$notify_argv" ||
  fail "yt-dlp native host toasts the page title for a stream" "$(cat "$notify_argv")"
pass "yt-dlp native host toasts the page title for a stream"

grep -qxF authorized "$ytdlp_urls" &&
  fail "yt-dlp native host keeps Authorization from a stream that works without it"
pass "yt-dlp native host keeps Authorization from a stream that works without it"

# A stream that refuses the request without the page's Authorization gets it.
: >"$notify_argv"
: >"$ytdlp_argv"
: >"$ytdlp_urls"
YTDLP_ARGV_LOG="$ytdlp_argv" YTDLP_URL_LOG="$ytdlp_urls" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$fake_file" \
  YTDLP_NEEDS_AUTHORIZATION=1 YTDLP_UNSUPPORTED="https://example.test/watch" \
  OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash -c '
    source "$1"
    download_url "$2" "$3"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "https://example.test/watch" "$stream_payload" >/dev/null 2>&1

# Refused once without it, then probed and downloaded with it.
[[ $(grep -cxF authorized "$ytdlp_urls") == 2 ]] && grep -qF -- "$download_complete Live: 100%_night" "$notify_argv" ||
  fail "yt-dlp native host retries a refused stream with the page's Authorization" "$(cat "$ytdlp_urls" "$notify_argv")"
pass "yt-dlp native host retries a refused stream with the page's Authorization"

grep -qF -- "Bearer" "$ytdlp_argv" &&
  fail "yt-dlp native host keeps Authorization off the command line" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host keeps Authorization off the command line"

# A DRM stream can't be saved: say so, without the stream's own line and its tokens.
: >"$notify_argv"
YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$fake_file" \
  YTDLP_DRM=1 YTDLP_UNSUPPORTED="https://example.test/watch" \
  OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash -c '
    source "$1"
    download_url "$2" "$3"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "https://example.test/watch" "$stream_payload" >/dev/null 2>&1

grep -qF -- "This video is DRM protected" "$notify_argv" && ! grep -qF -- "secret" "$notify_argv" ||
  fail "yt-dlp native host names a DRM stream without its tokens" "$(cat "$notify_argv")"
pass "yt-dlp native host names a DRM stream without its tokens"

# The extension decides which of a tab's requests is the video. Run it against a
# stand-in for the browser's APIs, replaying what a page's player would load.
require_command node
node - "$ROOT/default/chromium/extensions/yt-dlp/background.js" <<'EOF' || fail "yt-dlp extension picks the stream a tab is playing"
const assert = require('assert');
const fs = require('fs');
const vm = require('vm');
const source = fs.readFileSync(process.argv[2], 'utf8');

function browser() {
  const on = {};
  const event = (name) => ({ addListener: (listener) => (on[name] = listener) });
  const stored = {};
  const b = { video: true, sent: null };
  let id = 0;
  const chrome = {
    webRequest: Object.fromEntries(
      ['onSendHeaders', 'onHeadersReceived', 'onCompleted', 'onErrorOccurred'].map((n) => [n, event(n)]),
    ),
    webNavigation: { onCommitted: event('commit'), onHistoryStateUpdated: event('history') },
    tabs: { onRemoved: event('removed') },
    commands: { onCommand: event('command') },
    action: { onClicked: event('click') },
    scripting: { executeScript: async () => [{ result: false }, { result: b.video }] },
    storage: {
      session: {
        get: async (key) => (key in stored ? { [key]: structuredClone(stored[key]) } : {}),
        set: async (items) => void Object.assign(stored, structuredClone(items)),
        remove: async (key) => void delete stored[key],
      },
    },
    runtime: { sendNativeMessage: (host, message) => (b.sent = message) },
  };
  vm.runInNewContext(source, { chrome, URL });

  b.start = (path, cookie = 'c=1') => {
    const request = { tabId: 1, requestId: ++id, url: `https://cdn.test/${path}`, type: 'xmlhttprequest' };
    const requestHeaders = [
      { name: 'Cookie', value: cookie },
      { name: 'Authorization', value: 'Bearer x' },
    ];
    on.onSendHeaders({ ...request, requestHeaders });
    return () => {
      on.onHeadersReceived({ ...request, statusCode: 200, responseHeaders: [] });
      on.onCompleted(request);
    };
  };
  b.load = (path, cookie) => b.start(path, cookie)();
  b.navigate = () => on.commit({ tabId: 1, frameId: 0 });
  b.pushState = () => on.history({ tabId: 1, frameId: 0 });
  b.stream = async () => {
    b.sent = null;
    on.click({ id: 1, url: 'https://page.test/', title: 'Page' });
    await new Promise((resolve) => setTimeout(resolve, 5));
    return b.sent.stream;
  };
  b.path = async () => (await b.stream())?.url.replace('https://cdn.test/', '');
  return b;
}

(async () => {
  let b = browser();
  b.load('a.m3u8');
  b.load('a-720.m3u8');
  assert.equal(await b.path(), 'a.m3u8', 'a variant must not replace the master');
  b.load('a.m3u8', 'c=2');
  assert.deepEqual({ ...(await b.stream()).headers }, { cookie: 'c=2', authorization: 'Bearer x' }, 'renewed credentials');

  b.pushState();
  assert.equal(await b.path(), 'a.m3u8', 'a history update must not lose the playing stream');
  b.load('a-720.m3u8');
  assert.equal(await b.path(), 'a.m3u8', 'polling a known variant must not replace the master');
  b.video = false;
  assert.equal(await b.path(), undefined, 'a page left without a video has no stream');
  b.video = true;

  const late = b.start('late.m3u8');
  b.pushState();
  late();
  b.load('b.m3u8');
  b.load('b-720.m3u8');
  assert.equal(await b.path(), 'b.m3u8', 'the next video replaces the previous one');
  b.pushState();
  b.load('a.m3u8');
  assert.equal(await b.path(), 'a.m3u8', 'going back to an earlier video finds it again');

  b.navigate();
  assert.equal(await b.path(), undefined, 'a new page starts over');
})().catch((error) => {
  console.error(error.message);
  process.exit(1);
});
EOF
pass "yt-dlp extension picks the stream a tab is playing"
