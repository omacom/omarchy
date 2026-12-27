#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TRANSCRIBE_TEST=$(mktemp -d)
trap 'rm -rf "$TRANSCRIBE_TEST"' EXIT

# A proxy that answers nothing: the requests must not go near it.
http_proxy=http://127.0.0.1:9 no_proxy= CLI="$ROOT/bin/omarchy" TRANSCRIBE_TEST="$TRANSCRIBE_TEST" python3 <<'PY'
import http.server
import json
import os
import subprocess
import threading
from pathlib import Path

root = Path(os.environ["TRANSCRIBE_TEST"])
(root / "api.key").write_text("voice-secret\n")
seen = []
answer = {}


class Handler(http.server.BaseHTTPRequestHandler):
  def log_message(self, *args):
    pass

  def do_POST(self):
    audio = self.rfile.read(int(self.headers["Content-Length"]))
    seen.append((self.path, self.headers["Authorization"], len(audio)))
    status, body = answer.get("reply", (200, {"text": f"Part {len(seen)} & more."}))
    data = body if isinstance(body, bytes) else json.dumps(body).encode()
    self.send_response(status)
    self.send_header("Content-Length", str(len(data)))
    self.end_headers()
    self.wfile.write(data[:-1] if answer.pop("truncate", False) else data)


server = http.server.HTTPServer(("127.0.0.1", 0), Handler)
threading.Thread(target=server.serve_forever, daemon=True).start()

stubs = root / "bin"
stubs.mkdir()
target = {"label": "test-voice", "endpoint": f"http://127.0.0.1:{server.server_port}/v1", "key_file": str(root / "api.key")}


def stub(name, script):
  (stubs / name).write_text(f"#!/bin/bash\n{script}\n")
  (stubs / name).chmod(0o755)


def recording(seconds, pauses):
  """ffmpeg's part: the audio, and the pauses it reports."""
  log = "".join(f"[silencedetect] silence_start: {start}\\n[silencedetect] silence_end: {end} | silence_duration: 1\\n" for start, end in pauses)
  stub("ffmpeg", f'printf "{log}" >&2; head -c {seconds * 32000} /dev/zero >"${{@: -1}}"')


def run(*args):
  seen.clear()
  env = {**os.environ, "PATH": f"{stubs}:{os.environ['PATH']}"}
  return subprocess.run([os.environ["CLI"], "media", "transcribe", *map(str, args)], capture_output=True, text=True, env=env, timeout=30)


stub("omarchy-local-ai", f"""echo "$@" >"{root}/resolved"; echo '{json.dumps(target)}'""")
media = root / "a talk.mp4"
media.write_bytes(b"video")

# Text: split at the last pause before 15 seconds, else the next one, with nothing left out
recording(40, [(4, 5), (13, 14), (31, 32)])
result = run(media, "--language", "de", "--model", "mine")
assert result.returncode == 0, result.stderr
assert result.stdout == "Part 1 & more. Part 2 & more. Part 3 & more.\n", result.stdout
assert [size / 32000 for _, _, size in seen] == [13.5, 18, 8.5], seen
assert all(path == "/v1/audio/transcriptions?sample_rate=16000&language=de" and key == "Bearer voice-secret" for path, key, _ in seen), seen
assert (root / "resolved").read_text() == "resolve voice --model mine\n"

# Without any pause, split at the limit
recording(65, [])
run(media)
assert [size / 32000 for _, _, size in seen] == [30, 30, 5], seen

# Subtitles: the format follows the output's name, and times leave the pauses out
recording(8, [(0, 1), (3, 5), (7, 8)])
srt = root / "talk.srt"
result = run(media, "-o", srt)
assert result.returncode == 0 and result.stdout == "", result
assert srt.read_text() == "1\n00:00:01,000 --> 00:00:03,000\nPart 1 & more.\n\n2\n00:00:05,000 --> 00:00:07,000\nPart 2 & more.\n", srt.read_text()
assert run(media, "--format", "vtt").stdout.startswith("WEBVTT\n\n00:00:01.000 --> 00:00:03.000\nPart 1")
answer["reply"] = (200, {"text": " ".join(["word"] * 40)})
long = run(media, "--format", "srt").stdout
assert max(map(len, long.splitlines())) <= 42 and long.count("-->") == 6, long
del answer["reply"]


def fails(message, *args):
  result = run(*args)
  assert result.returncode != 0 and message in result.stderr and "Traceback" not in result.stderr, result


# Failures leave files alone, and say what's wrong
fails("already exists", media, "-o", srt)
assert srt.read_text().startswith("1\n00:00:01,000") and not seen
fails("File not found", root / "missing.mp3")
fails(".txt, .srt or .vtt", media, "-o", root / "talk.doc")
answer["reply"] = (400, {"error": "unsupported transcription language: zz"})
fails("test-voice: unsupported transcription language: zz", media, "--language", "zz", "-o", root / "new.txt")
answer["reply"] = (200, {"text": ""})
fails("No speech found", media, "-o", root / "new.txt")
stub("ffmpeg", 'echo "Stream map 0:a:0 matches no streams." >&2; exit 1')
fails("has no audio", media)
recording(0, [])
fails("has no audio", media)
stub("ffmpeg", 'echo "Invalid data found" >&2; exit 1')
fails("Invalid data found", media)
recording(2, [])
stub("omarchy-local-ai", 'echo "Error: No voice model is set up." >&2; exit 1')
fails("No voice model is set up", media)
assert not (root / "new.txt").exists()

# Relative paths with colons or leading dashes are resolved so ffmpeg never mistakes them for protocols or options
answer.pop("reply", None)
stub("omarchy-local-ai", f"""echo "$@" >"{root}/resolved"; echo '{json.dumps(target)}'""")
stub("ffmpeg", f'for ((i=1; i<=$#; i++)); do if [[ ${{!i}} == "-i" ]]; then j=$((i+1)); echo "${{!j}}" >"{root}/ffmpeg-input"; fi; done; printf "[silencedetect] silence_start: 0\\n[silencedetect] silence_end: 1.0e+00\\n[silencedetect] silence_start: 1.2e+01\\n[silencedetect] silence_end: 1.4e+01\\n" >&2; head -c {18 * 32000} /dev/zero >"${{@: -1}}"')
colon_media = root / "14:30:00.mp4"
colon_media.write_bytes(b"video")
env = {**os.environ, "PATH": f"{stubs}:{os.environ['PATH']}"}
seen.clear()
res = subprocess.run([os.environ["CLI"], "media", "transcribe", "--format", "txt", "14:30:00.mp4"], cwd=root, capture_output=True, text=True, env=env, timeout=30)
assert res.returncode == 0, res.stderr
assert (root / "ffmpeg-input").read_text().strip() == str(colon_media.resolve())
assert [size / 32000 for _, _, size in seen] == [13.0, 5.0], seen

# Malformed or non-string transcription replies fail cleanly without a traceback
answer["reply"] = (200, {"text": None})
fails("invalid transcription response", media)
answer["reply"] = (200, b"<html>502</html>")
fails("invalid response", media)
answer["reply"] = (503, {"error": "model unavailable"})
answer["truncate"] = True
fails("test-voice: HTTP 503", media)
del answer["reply"]

# Missing output parent directory and dangling output symlinks fail before invoking ffmpeg
stub("ffmpeg", 'echo "should not run" >&2; exit 99')
fails("Output directory not found", media, "-o", root / "missing-dir" / "out.txt")
dangling = root / "dangling.txt"
dangling.symlink_to(root / "does-not-exist.txt")
fails("already exists", media, "-o", dangling)
PY

pass "omarchy media transcribe splits at pauses, times subtitles and reports failures"
