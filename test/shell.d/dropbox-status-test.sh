#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

python3 - "$ROOT/shell/plugins/panels/dropbox/status.py" <<'PY'
import json
import socket
import subprocess
import sys
import tempfile
from pathlib import Path

with tempfile.TemporaryDirectory() as home, socket.socket(socket.AF_UNIX) as daemon:
  root = Path(home)
  config = root / ".dropbox"
  config.mkdir()
  folder = root / "Dropbox"
  folder.mkdir()
  (folder / "note").write_bytes(b"x")
  (config / "info.json").write_text(json.dumps({"personal": {"path": str(folder), "subscription_type": "Basic"}}))
  command = [sys.executable, sys.argv[1]]
  env = {"HOME": home, "PATH": ""}
  data = json.loads(subprocess.check_output(command, env=env))
  assert data["usedBytes"] == 1 and not data["quotaKnown"], data

  daemon.bind(str(config / "command_socket"))
  daemon.listen()
  daemon.settimeout(3)

  def status(reply):
    with subprocess.Popen(command, env=env, stdout=subprocess.PIPE) as helper:
      conn, _ = daemon.accept()
      with conn, conn.makefile("rb") as request:
        conn.settimeout(3)
        assert request.readline() == b"get_quota\n" and request.readline() == b"done\n"
        conn.sendall(reply)
        # The daemon keeps the connection open while the helper finishes.
        return json.loads(helper.communicate(timeout=5)[0])

  payload = b'quota_json\t{"version":1,"used_bytes":6000000000,"limit_bytes":16000000000}\ndone\n'
  data = status(b"ok\n" + payload)
  assert data["quotaKnown"] and data["quotaBytes"] == 16000000000, data
  assert data["usedBytes"] == 6000000000 and data["usagePercent"] == 37.5, data
  assert data["files"][0]["sizeBytes"] == 1, data

  for reply in (
    b"notok\n" + payload,
    b"ok\nquota_json\t{}\ndone\n",
    b'ok\nquota_json\t{"used_bytes":-1,"limit_bytes":10}\ndone\n',
    b'ok\nquota_json\t{"used_bytes":1,"limit_bytes":0}\ndone\n',
  ):
    data = status(reply)
    assert data["usedBytes"] == 1 and not data["quotaKnown"] and data["quotaBytes"] == 0, data
PY
pass "Dropbox pairs account usage with its quota and falls back to local usage alone"
