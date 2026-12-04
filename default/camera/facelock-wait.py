"""Wait for the V4L2 device selected during Facelock setup."""

import os
import tomllib

with open("/etc/facelock/config.toml", "rb") as config:
    camera = tomllib.load(config).get("camera", {}).get("path")

if camera:
    os.execl("/usr/bin/udevadm", "udevadm", "wait", "--timeout=15", "--", camera)
