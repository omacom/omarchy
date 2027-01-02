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

LD_PRELOAD=libm.so.6 VIVALDI_PRELOADS=libm.so.6 host_fn bash -c '
  [[ ! -v LD_PRELOAD && ! -v VIVALDI_PRELOADS ]]
' || fail "yt-dlp native host keeps browser preloads out of child processes"
pass "yt-dlp native host keeps browser preloads out of child processes"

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
if [[ -n ${YTDLP_FAIL_SIMULATE:-} ]]; then
  printf 'ERROR: [youtube] abc: Video unavailable\n' >&2
  exit 1
fi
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
        printf 'OMARCHY_PROG\t%s\t%s\t%s\t7340032\n' "$status" "$format" "$pct"
        sleep 0.3
      done
    fi
    printf 'OMARCHY_FILE\t%s\n' "$YTDLP_FAKE_FILE"
    [[ -n ${YTDLP_SKIP_TITLE:-} ]] || printf 'OMARCHY_TITLE\t%s\n' '"My Great Clip"'
    exit 0
  fi
done
printf 'OMARCHY_VIDEO\t213909504\t"My Great Clip\\nforged"\n'
exit 0
EOF

cat >"$fake_root/bin/omarchy-notification-send" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$NOTIFY_ARGV_LOG"
if [[ -n ${PREVIEW_ARGV_LOG:-} ]]; then
  printf '%s\0' "$@" >"$PREVIEW_ARGV_LOG"
  while (($#)); do
    if [[ $1 == "--image" ]]; then
      /usr/bin/ffprobe -v error -show_entries stream=codec_name,width,height -of csv=p=0 "$2" >"$PREVIEW_PROBE_LOG"
      break
    fi
    shift
  done
fi
echo 7
EOF

cat >"$fake_root/bin/ffmpeg" <<'EOF'
#!/bin/bash
if [[ -n ${UNRESTRICTED_DECODER_LOG:-} ]]; then
  printf 'ffmpeg\n' >>"$UNRESTRICTED_DECODER_LOG"
fi
exit 0
EOF

cat >"$fake_root/bin/ffprobe" <<'EOF'
#!/bin/bash
if [[ -n ${UNRESTRICTED_DECODER_LOG:-} ]]; then
  printf 'ffprobe\n' >>"$UNRESTRICTED_DECODER_LOG"
fi
exit 0
EOF

printf '#!/bin/bash\necho server\n' >"$fake_root/bin/busctl"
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
# with a bogus 100%. One card shows them as one bar that only moves forward, and
# becomes the finished download.
: >"$notify_argv"
YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$fake_file" \
  YTDLP_PROGRESS=1 OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash -c '
    source "$1"
    download_url "$2"
  ' bash "$ROOT/bin/omarchy-chromium-ytdlp-host" "https://example.test/watch" >/dev/null 2>&1

shown=$(sed -n 's/.*--progress \([0-9]*\) .*/\1/p' "$notify_argv" | paste -sd' ')
[[ $shown == "0 45 90 95 100" ]] ||
  fail "yt-dlp native host shows video and audio as one bar that only moves forward" "$shown"
pass "yt-dlp native host shows video and audio as one bar that only moves forward"

downloading=$(OMARCHY_PATH="$ROOT" omarchy-i18n install.downloadingSize 213 MB)
[[ $(head -n 1 "$notify_argv") == *"--progress 0 My Great Clip --body-text $downloading" ]] ||
  fail "yt-dlp native host names the video and its size while it downloads" "$(cat "$notify_argv")"
downloading=$(OMARCHY_PATH="$ROOT" omarchy-i18n install.downloadingSpeed 213 MB 7)
grep -qF -- "--progress 45 My Great Clip --body-text $downloading" "$notify_argv" ||
  fail "yt-dlp native host says how fast the video downloads" "$(cat "$notify_argv")"
[[ $(grep -c -- '^-p -r 7 ' "$notify_argv") == "$(($(wc -l <"$notify_argv") - 1))" ]] ||
  fail "yt-dlp native host keeps a download in one card" "$(cat "$notify_argv")"
pass "yt-dlp native host follows a download in one card, by name and size"

# The stub replays progress records whatever it is asked for, so assert the requests.
grep -qF -- $'video:OMARCHY_PARTS\t%(format_id)s' "$ytdlp_argv" ||
  fail "yt-dlp native host asks which streams make up the download" "$(cat "$ytdlp_argv")"
pass "yt-dlp native host asks which streams make up the download"

grep -qF -- $'download:OMARCHY_PROG\t%(progress.status)s\t%(info.format_id)s\t%(progress._percent_str)s\t%(progress.speed|0)d' "$ytdlp_argv" ||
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
grep -qF -- "--download --with https://example.test/watch" "$notify_argv" ||
  fail "yt-dlp native host offers to try a failed download again" "$(cat "$notify_argv")"
[[ $(tail -n 1 "$notify_argv") == *"--transient"* ]] ||
  fail "yt-dlp native host keeps the retry URL out of notification history" "$(cat "$notify_argv")"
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
grep -qF -- "--transient" "$notify_argv" ||
  fail "yt-dlp native host keeps rejected URLs out of notification history" "$(cat "$notify_argv")"
pass "yt-dlp native host toasts why yt-dlp found no video"

# Decode actual downloaded-media shapes, not a fake FFmpeg response. A disabled
# namespace sandbox may omit a preview, but must never trigger a native decode.
require_command bwrap
require_command ffmpeg
require_command ffprobe
download_complete=$(OMARCHY_PATH="$ROOT" omarchy-i18n download.complete)
download_open=$(OMARCHY_PATH="$ROOT" omarchy-i18n download.open)
download_cut=$(OMARCHY_PATH="$ROOT" omarchy-i18n download.cut)
if bwrap --unshare-all --unshare-user --ro-bind /usr /usr \
  --symlink usr/lib /lib --symlink usr/lib /lib64 /usr/bin/true; then
  for codec in libx264 libvpx-vp9; do
    media="$TMPDIR/$codec.mkv"
    ffmpeg -v error -f lavfi -i testsrc2=size=480x270:rate=10 -t 0.3 \
      -c:v "$codec" -threads 2 -y "$media"
    preview="$TMPDIR/$codec.jpg"
    host_fn thumbnail "$media" "$preview" || fail "thumbnail decoder runs confined" "$codec"
    dimensions=$(ffprobe -v error -show_entries stream=codec_name,width,height -of csv=p=0 "$preview")
    [[ $dimensions == "mjpeg,256,256" ]] || fail "confined thumbnail keeps its JPEG format and size" "$dimensions"
  done
  pass "confined thumbnail decodes H.264 and VP9 to square JPEG previews"

  # Complete the actual download handler with benign media. Only receipt and
  # notification delivery are stubbed; the thumbnail is decoded for real.
  cp -- "$TMPDIR/libx264.mkv" "$fake_dir/Real Clip.mkv"
  real_file="$fake_dir/Real Clip.mkv"
  preview_argv="$TMPDIR/preview-argv"
  preview_probe="$TMPDIR/preview-probe"
  unrestricted_log="$TMPDIR/unrestricted-decoder"
  : >"$preview_probe"
  rm -f "$unrestricted_log"
  export TMPDIR
  YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$real_file" \
    PREVIEW_ARGV_LOG="$preview_argv" PREVIEW_PROBE_LOG="$preview_probe" \
    UNRESTRICTED_DECODER_LOG="$unrestricted_log" \
    OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
    bash "$ROOT/bin/omarchy-chromium-ytdlp-host" --download "https://example.test/watch" >/dev/null 2>&1
  mapfile -d '' -t preview_args <"$preview_argv"
  [[ ${preview_args[0]} == "-p" && ${preview_args[1]} == "-r" && ${preview_args[2]} == "7" &&
    ${preview_args[3]} == "-g" && ${preview_args[5]} == "$download_complete" && ${preview_args[6]} == "My Great Clip" &&
    ${preview_args[7]} == "--image" && ${preview_args[9]} == "--action" && ${preview_args[10]} == "$download_open" &&
    ${preview_args[11]} == "omaview" && ${preview_args[12]} == "open" &&
    ${preview_args[13]} == "--action" && ${preview_args[14]} == "$download_cut" && ${preview_args[15]} == "omacut" &&
    ${preview_args[16]} == "--with" && ${preview_args[17]} == "$real_file" && ${#preview_args[@]} == 18 &&
    $(<"$preview_probe") == "mjpeg,256,256" && ! -e $unrestricted_log ]] ||
    fail "a real thumbnail accompanies the completed download and literal actions"
  pass "a real thumbnail accompanies the completed download and literal actions"
  preview=${preview_args[8]}
  for _ in {1..50}; do
    [[ ! -e $preview ]] && break
    sleep 0.1
  done
  [[ ! -e $preview && -f $real_file ]] || fail "completion cleans up only the preview"
  pass "completion cleans up only the preview"
else
  skip "confined thumbnail requires unprivileged user namespaces"
fi

cat >"$fake_root/bin/bwrap" <<'EOF'
#!/bin/bash
printf 'called\n' >>"$SANDBOX_CALL_LOG"
exit 1
EOF
chmod +x "$fake_root/bin/bwrap"
unrestricted_log="$TMPDIR/unrestricted-decoder"
sandbox_log="$TMPDIR/sandbox-calls"
: >"$notify_argv"
rm -f "$unrestricted_log"
YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$fake_file" \
  UNRESTRICTED_DECODER_LOG="$unrestricted_log" SANDBOX_CALL_LOG="$sandbox_log" \
  OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash "$ROOT/bin/omarchy-chromium-ytdlp-host" --download "https://example.test/watch" >/dev/null 2>&1
grep -qF -- "$download_complete My Great Clip" "$notify_argv" ||
  fail "a blocked thumbnail sandbox does not fail the download"
grep -qF -- "--action $download_open omaview open --action $download_cut omacut --with $fake_file" "$notify_argv" ||
  fail "a blocked thumbnail sandbox keeps the download actions"
grep -qF -- "--image" "$notify_argv" &&
  fail "a blocked thumbnail sandbox does not delegate decoding to the notification"
[[ -s $sandbox_log && ! -e $unrestricted_log ]] ||
  fail "a blocked thumbnail sandbox never falls back to unrestricted FFmpeg or FFprobe"
pass "a blocked thumbnail sandbox keeps the download without an image fallback"

printf '#!/bin/bash\nexit 1\n' >"$fake_root/bin/mktemp"
chmod +x "$fake_root/bin/mktemp"
: >"$notify_argv"
: >"$sandbox_log"
rm -f "$unrestricted_log"
YTDLP_ARGV_LOG="$ytdlp_argv" NOTIFY_ARGV_LOG="$notify_argv" YTDLP_FAKE_FILE="$fake_file" \
  UNRESTRICTED_DECODER_LOG="$unrestricted_log" SANDBOX_CALL_LOG="$sandbox_log" \
  OMARCHY_PATH="$fake_root" OMARCHY_YTDLP_DIR="$fake_dir" \
  bash "$ROOT/bin/omarchy-chromium-ytdlp-host" --download "https://example.test/watch" >/dev/null 2>&1 ||
  fail "unavailable temporary storage does not fail the completed download"
grep -qF -- "$download_complete My Great Clip" "$notify_argv" ||
  fail "unavailable temporary storage does not fail the completed download"
grep -qF -- "--action $download_open omaview open --action $download_cut omacut --with $fake_file" "$notify_argv" ||
  fail "unavailable temporary storage keeps the download actions"
grep -qF -- "--image" "$notify_argv" &&
  fail "unavailable temporary storage does not advertise an image"
[[ ! -s $sandbox_log && ! -e $unrestricted_log ]] ||
  fail "unavailable temporary storage does not launch a decoder"
pass "unavailable temporary storage keeps the download without an image"
