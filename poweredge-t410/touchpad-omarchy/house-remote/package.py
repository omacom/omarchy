#!/usr/bin/python3
"""Package a private IPK with the tablet's HTTPS endpoint and pairing key."""
import argparse
from getpass import getpass
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
from urllib.parse import urlsplit


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("url", help="full HTTPS bridge URL ending in /control")
    parser.add_argument("output", type=Path, help="private directory for the paired package")
    args = parser.parse_args()
    origin = urlsplit(args.url)
    if (origin.scheme != "https" or not origin.hostname or origin.username or origin.password
            or origin.path != "/control" or origin.query or origin.fragment):
        parser.error("supply an HTTPS URL ending in /control")
    key = getpass("Device pairing key: ") if sys.stdin.isatty() else sys.stdin.readline().strip()
    if len(key) < 32 or not key.isascii() or any(ch.isspace() for ch in key):
        parser.error("expected a device key of at least 32 ASCII characters")
    os.umask(0o077)
    args.output.mkdir(mode=0o700, parents=True, exist_ok=True)
    if args.output.stat().st_mode & 0o077:
        parser.error("use a private output directory (mode 0700)")
    with tempfile.TemporaryDirectory(prefix="webos-remote-") as temp:
        app = Path(temp) / "app"
        shutil.copytree(Path(__file__).parent / "app", app)
        (app / "pairing.js").write_text(
            "window.houseRemotePairing = " + json.dumps({"url": args.url, "key": key}) + ";\n"
        )
        subprocess.run(["palm-package", "-o", str(args.output.resolve()), str(app)], check=True)


if __name__ == "__main__":
    main()
