#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

CLI="$ROOT/bin/omarchy"
UPSCALE_TEST=$(mktemp -d)
trap 'rm -rf "$UPSCALE_TEST"' EXIT

# A proxy that answers nothing: the requests must not go near it.
http_proxy=http://127.0.0.1:9 no_proxy= CLI="$CLI" UPSCALE_TEST="$UPSCALE_TEST" python3 <<'PY'
import http.server
import json
import os
import pty
import signal
import stat
import subprocess
import threading
import time
import urllib.parse
from pathlib import Path

root = Path(os.environ["UPSCALE_TEST"])
key_file = root / "api.key"
key_file.write_text("upscale-secret-token\n", encoding="utf-8")
key_file.chmod(0o600)

seen = []
valid_imgs = {}
for fmt_key, ext in (("png", "png"), ("jpg", "jpg"), ("webp", "webp")):
  sample_path = root / f"valid.{ext}"
  subprocess.run(["magick", "xc:red", "-resize", "2x2!", str(sample_path)], check=True, capture_output=True)
  valid_imgs[fmt_key] = sample_path.read_bytes()

# Distinct valid PNG payloads to trigger specific server responses while still passing input sniffing
bad_resp_input = valid_imgs["png"] + b"BAD-RESPONSE"
corrupt_png_input = valid_imgs["png"] + b"CORRUPT-PNG"
slow_input = valid_imgs["png"] + b"SLOW"
slow_done = threading.Event()

class Handler(http.server.BaseHTTPRequestHandler):
  def log_message(self, *args):
    pass

  def do_POST(self):
    if self.headers.get("Authorization") != "Bearer upscale-secret-token":
      self.send_response(401)
      self.end_headers()
      return
    parsed = urllib.parse.urlsplit(self.path)
    length = int(self.headers.get("Content-Length", "0"))
    body = self.rfile.read(length)
    params = {k: v[-1] for k, v in urllib.parse.parse_qs(parsed.query).items() if v}
    seen.append((parsed.path, params, body))
    fmt = params.get("format", "webp")
    if body.endswith(b"SLOW"):
      slow_done.wait(30)
      return
    if body.endswith(b"BAD-RESPONSE"):
      out = b'{"ok":true}'
      mime = "application/json"
    elif body.endswith(b"CORRUPT-PNG"):
      out = b"\x89PNG\r\n\x1a\nCORRUPT-DATA"
      mime = "image/png"
    elif fmt == "png":
      out = valid_imgs["png"]
      mime = "image/png"
    elif fmt == "jpg":
      out = valid_imgs["jpg"]
      mime = "image/jpeg"
    else:
      out = valid_imgs["webp"]
      mime = "image/webp"
    self.send_response(200)
    self.send_header("Content-Type", mime)
    self.send_header("Content-Length", str(len(out)))
    self.send_header("X-Upscale-Width", "5120")
    self.send_header("X-Upscale-Height", "2880")
    self.end_headers()
    self.wfile.write(out)

server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Handler)
port = server.server_address[1]
thread = threading.Thread(target=server.serve_forever, daemon=True)
thread.start()

try:
  resolver = root / "fake-local-ai"
  resolver.write_text(f"""#!/usr/bin/python3
import json, os, sys
assert sys.argv[1:3] == ["resolve", "upscale"], sys.argv
print("Starting nomos8k-sc-4x", file=sys.stderr, flush=True)
if "--model" in sys.argv:
  sys.exit("Error: Not enough memory to start model")
print(json.dumps({{
  "remote": "FAKE_REMOTE" in os.environ,
  "label": "nomos8k-sc-4x",
  "endpoint": "http://127.0.0.1:{port}/v1",
  "key_file": {str(key_file)!r},
}}))
""", encoding="utf-8")
  resolver.chmod(0o755)

  env = {**os.environ, "OMARCHY_LOCAL_AI": str(resolver)}
  src = root / "photo.png"
  src.write_bytes(valid_imgs["png"])

  # Default output path with --5k preserves input format and appends -5k
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(src), "--5k"], env=env, capture_output=True, text=True)
  assert res.returncode == 0, res.stderr
  default_out = root / "photo-5k.png"
  assert default_out.read_bytes() == valid_imgs["png"]
  assert "5120x2880" in res.stdout and "nomos8k-sc-4x" in res.stdout
  assert seen[-1][0] == "/v1/images/upscale"
  assert seen[-1][1] == {"max_edge": "5120", "format": "png"}

  assert res.stderr == "", res.stderr

  # A terminal sees the upscaler start and which picture is being upscaled, only on stderr
  second = root / "second.png"
  second.write_bytes(valid_imgs["png"])
  terminal, stderr = pty.openpty()
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(src), "--5k", str(second)], env=env, stdout=subprocess.PIPE, stderr=stderr, text=True)
  os.close(stderr)
  shown = os.read(terminal, 65536).decode()
  os.close(terminal)
  assert res.returncode == 0, shown
  assert shown.startswith("Starting nomos8k-sc-4x")
  assert "Upscaling 1 of 2, 0s: photo.png" in shown and "Upscaling 2 of 2, 0s: second.png" in shown
  assert len(res.stdout.splitlines()) == 2 and "Upscaling" not in res.stdout

  # Ctrl+C stops quietly and leaves nothing behind
  slow = root / "slow.png"
  slow.write_bytes(slow_input)
  before = sorted(root.iterdir())
  proc = subprocess.Popen([os.environ["CLI"], "media", "upscale", str(slow)], env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
  while seen[-1][2] != slow_input:
    assert proc.poll() is None, proc.communicate()
    time.sleep(0.02)
  proc.send_signal(signal.SIGINT)
  out, err = proc.communicate(timeout=20)
  slow_done.set()
  assert (proc.returncode, out, err) == (130, "", ""), (proc.returncode, out, err)
  assert sorted(root.iterdir()) == before

  # An older engine's pick of another machine is refused, and nothing is sent
  sent = len(seen)
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(src)], env={**env, "FAKE_REMOTE": "1"}, capture_output=True, text=True)
  assert res.returncode == 1 and "update omarchy-local-ai" in res.stderr and len(seen) == sent, res.stderr

  # An output extension it can't write is refused
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(src), "-o", str(root / "photo.avif")], env=env, capture_output=True, text=True)
  assert res.returncode == 1 and "Output must be" in res.stderr and not (root / "photo.avif").exists(), res.stderr

  # Why the upscaler couldn't start is passed on
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(src), "--model", "big"], env=env, capture_output=True, text=True)
  assert res.returncode == 1 and res.stderr == "Error: Not enough memory to start model\n", res.stderr

  # Root alias `omarchy upscale` with -o .webp infers format from output extension
  webp_out = root / "custom.webp"
  res = subprocess.run([os.environ["CLI"], "upscale", str(src), "--5k", "-o", str(webp_out)], env=env, capture_output=True, text=True)
  assert res.returncode == 0, res.stderr
  assert webp_out.read_bytes() == valid_imgs["webp"]
  assert seen[-1][1] == {"max_edge": "5120", "format": "webp"}

  # --in-place preserves file permissions and overwrites atomically
  # A valid long filename must leave room for the temporary file too.
  in_place = root / ("a" * 250 + ".jpg")
  in_place.write_bytes(valid_imgs["jpg"])
  in_place.chmod(0o640)
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(in_place), "--5k", "--in-place"], env=env, capture_output=True, text=True)
  assert res.returncode == 0, res.stderr
  assert in_place.read_bytes() == valid_imgs["jpg"]
  assert stat.S_IMODE(in_place.stat().st_mode) == 0o640
  assert seen[-1][1] == {"max_edge": "5120", "format": "jpg"}

  # --in-place through a symlink updates the target (using target's format) and preserves the symlink
  orig_blue = root / "orig-blue.png"
  subprocess.run(["magick", "xc:blue", "-resize", "2x2!", str(orig_blue)], check=True, capture_output=True)
  real_target = root / "real.png"
  real_target.write_bytes(orig_blue.read_bytes())
  sym_link = root / "link.jpg"
  sym_link.symlink_to(real_target)
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(sym_link), "--5k", "--in-place"], env=env, capture_output=True, text=True)
  assert res.returncode == 0, res.stderr
  assert sym_link.is_symlink()
  assert real_target.read_bytes() == valid_imgs["png"] and real_target.read_bytes() != orig_blue.read_bytes()
  assert seen[-1][1]["format"] == "png"

  # Invalid non-image or corrupt image (valid magic bytes, broken payload) leaves --in-place original untouched
  guarded = root / "guarded.png"
  guarded.write_bytes(bad_resp_input)
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(guarded), "--5k", "--in-place"], env=env, capture_output=True, text=True)
  assert res.returncode == 1 and "invalid png image" in res.stderr
  assert guarded.read_bytes() == bad_resp_input

  corrupt = root / "corrupt.png"
  corrupt.write_bytes(corrupt_png_input)
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(corrupt), "--5k", "--in-place"], env=env, capture_output=True, text=True)
  assert res.returncode == 1 and "corrupt png image" in res.stderr
  assert corrupt.read_bytes() == corrupt_png_input

  # Non-image inputs are rejected locally before touching the server
  calls_before = len(seen)
  not_img = root / "notes.txt"
  not_img.write_text("secret document\n", encoding="utf-8")
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(not_img), "--5k"], env=env, capture_output=True, text=True)
  assert res.returncode == 1 and "Unsupported image file" in res.stderr
  assert len(seen) == calls_before

  # Conflicting --format and -o extension is rejected before touching the server
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(src), "--format", "png", "-o", str(root / "mismatch.jpg")], env=env, capture_output=True, text=True)
  assert res.returncode == 1 and "conflicts with output file extension" in res.stderr
  assert len(seen) == calls_before

  # Overlapping input/output batch paths and duplicate output paths are rejected before upscaling
  overlap = subprocess.run([os.environ["CLI"], "media", "upscale", str(src), str(default_out), "--5k"], env=env, capture_output=True, text=True)
  assert overlap.returncode == 1 and "collides with an input file" in overlap.stderr
  sub_a, sub_b, out_dir = root / "a", root / "b", root / "out"
  sub_a.mkdir(); sub_b.mkdir(); out_dir.mkdir()
  (sub_a / "dup.png").write_bytes(valid_imgs["png"])
  (sub_b / "dup.png").write_bytes(valid_imgs["png"])
  dup = subprocess.run([os.environ["CLI"], "media", "upscale", str(sub_a / "dup.png"), str(sub_b / "dup.png"), "--5k", "-o", str(out_dir)], env=env, capture_output=True, text=True)
  assert dup.returncode == 1 and "same output path" in dup.stderr

  # A directory in the way of a later output must stop the whole batch up front.
  (out_dir / "second-upscaled.png").mkdir()
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(src), str(second), "-o", str(out_dir)], env=env, capture_output=True, text=True)
  assert res.returncode == 1 and "is a directory" in res.stderr, res.stderr
  assert len(seen) == calls_before and not (out_dir / "photo-upscaled.png").exists()

  # New output honors process umask; existing -o target preserves its mode
  private_out = root / "existing-private.webp"
  private_out.write_bytes(b"old")
  private_out.chmod(0o600)
  res = subprocess.run([os.environ["CLI"], "media", "upscale", str(src), "--5k", "-o", str(private_out)], env=env, capture_output=True, text=True)
  assert res.returncode == 0, res.stderr
  assert stat.S_IMODE(private_out.stat().st_mode) == 0o600

  umask_out = root / "umask-077.webp"
  res = subprocess.run(
    ["/bin/sh", "-c", 'umask 077 && exec "$@"', "_", os.environ["CLI"], "media", "upscale", str(src), "--5k", "-o", str(umask_out)],
    env=env, capture_output=True, text=True,
  )
  assert res.returncode == 0, res.stderr
  assert stat.S_IMODE(umask_out.stat().st_mode) == 0o600

  # Conflicting flags fail cleanly before touching server
  bad = subprocess.run([os.environ["CLI"], "media", "upscale", str(src), "--5k", "--width", "2000"], env=env, capture_output=True, text=True)
  assert bad.returncode == 1 and "--5k" in bad.stderr
finally:
  server.shutdown()
  server.server_close()
PY
pass "omarchy media upscale validates inputs and responses, preserves modes/symlinks, and writes atomically"
