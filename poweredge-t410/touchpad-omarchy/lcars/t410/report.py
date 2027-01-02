#!/usr/bin/python3 -I
"""Publish the PowerEdge health counters and chassis input for the LCARS cards."""
import grp
import json
import math
import os
from pathlib import Path
import pwd
import re
import stat
import subprocess
import sys
import tempfile
import time


DEST = Path("/var/lib/touchpad-telemetry/summary.json")
CONFIG = Path("/etc/lcars-t410.json")
HEALTH_FIELDS = ("sample_time", "ambient_c", "max_disk_c", "ce_count", "ue_count")
POWER_LINE = re.compile(
    r"^System Level\s*\|[^\n|]*\|\s*ok\s*\|[^\n|]*\|\s*(\d+(?:\.\d+)?) Watts\s*$",
    re.MULTILINE | re.IGNORECASE,
)


def read_health(path):
    # This runs as the desktop account that can read its HA health snapshot.
    with os.fdopen(os.open(path, os.O_RDONLY | os.O_NONBLOCK), "rb") as source:
        if not stat.S_ISREG(os.fstat(source.fileno()).st_mode):
            raise ValueError("Expected a regular health snapshot")
        payload = source.read(65537)
    if len(payload) > 65536:
        raise ValueError("Oversize health snapshot")
    raw = json.loads(payload)
    if not isinstance(raw, dict) or type(raw.get("sample_time")) is not int:
        raise ValueError("Missing health sample time")
    result = {name: raw[name] for name in HEALTH_FIELDS if type(raw.get(name)) is int}
    drives = [value for key, value in raw.items() if re.fullmatch(r"disk_[0-9]+", key)]
    if drives:
        result["total_disks"] = len(drives)
        result["healthy_disks"] = sum(isinstance(value, str) and
                                      value.split(" ·", 1)[0].strip() == "OK" for value in drives)
    return result


def watts_from(output):
    match = POWER_LINE.search(output)
    if match:
        watts = float(match[1])
        if math.isfinite(watts):
            return watts
    return None


def sample(account, path):
    sample_data = {}
    try:
        output = subprocess.check_output(
            ["/usr/bin/ipmitool", "sdr", "type", "Current"],
            timeout=8, text=True, stderr=subprocess.DEVNULL,
        )
        watts = watts_from(output)
        if watts is not None:
            sample_data["watts"] = watts
    except (OSError, subprocess.SubprocessError):
        pass
    try:
        output = subprocess.check_output(
            [sys.executable, "-I", __file__, "--health", path],
            user=account.pw_uid, group=account.pw_gid, extra_groups=[],
            cwd="/", timeout=5, text=True, stderr=subprocess.DEVNULL,
        )
        sample_data["health"] = json.loads(output)
    except (OSError, ValueError, subprocess.SubprocessError):
        pass
    sample_data["sample"] = int(time.time())
    return sample_data


def publish(data, target, desktop_uid, tablet_gid):
    with tempfile.NamedTemporaryFile("w", dir=target.parent, delete=False) as out:
        temp = Path(out.name)
        try:
            json.dump(data, out, allow_nan=False)
            out.write("\n")
            out.flush()
            os.fchown(out.fileno(), -1, tablet_gid)
            os.fchmod(out.fileno(), 0o640)
            # Specify the full ACL, independent of the directory's inherited ACL.
            acl = f"u::rw-,u:{desktop_uid}:r--,g::r--,m::r--,o::---"
            subprocess.run(["/usr/bin/setfacl", "--set", acl, "--", temp], check=True)
            os.replace(temp, target)
        finally:
            temp.unlink(missing_ok=True)


if __name__ == "__main__":
    if len(sys.argv) == 3 and sys.argv[1] == "--health":
        print(json.dumps(read_health(sys.argv[2]), allow_nan=False))
    elif len(sys.argv) == 1:
        config = json.loads(CONFIG.read_text())
        desktop = pwd.getpwnam(config["desktop"])
        publish(sample(desktop, config["health"]), DEST, desktop.pw_uid, grp.getgrnam("touchdesk").gr_gid)
    else:
        sys.exit("Usage: lcars-t410-report [--health HEALTH_JSON]")
