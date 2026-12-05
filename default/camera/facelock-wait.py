"""Wait for the V4L2 device selected during Facelock setup."""

import os
import tomllib

with open("/etc/facelock/config.toml", "rb") as config:
    camera = tomllib.load(config).get("device", {}).get("path")

if camera:
    print(f"Waiting for Facelock camera {camera}", flush=True)
    os.execl("/usr/bin/udevadm", "udevadm", "wait", "--timeout=15", "--", camera)
else:
    print("Facelock uses camera auto-detection; no device.path configured")
