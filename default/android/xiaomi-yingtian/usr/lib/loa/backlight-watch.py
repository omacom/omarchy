#!/usr/bin/env python3
"""Event-driven backlight restore & THP wake hook for Xiaomi Pad 9 Pro Max (ktz8866b).

xring_drm resets ktz8866b hardware brightness to 0 when the DSI panel powers
from Off to On (cold modeset, DPMS wake, lid open, resume), while panel0-backlight
keeps the cached brightness value and ignores writes of the same integer.
Reading /dev/kmsg blocks in kernel with zero polling, nudges brightness +/-1,
and invokes /usr/lib/loa/thp-wake.sh (if executable) on each Off -> On wake.
"""
import errno
import os
import subprocess
import time

BL_PATH = "/sys/class/backlight/panel0-backlight/brightness"
MAX_PATH = "/sys/class/backlight/panel0-backlight/max_brightness"
THP_WAKE = "/usr/lib/loa/thp-wake.sh"
NEEDLE = b"power change from (Off) to (On) : success"


def nudge_backlight():
    try:
        with open(BL_PATH) as f:
            cur = int(f.read().strip())
        if cur <= 0:
            return
        with open(MAX_PATH) as f:
            max_v = int(f.read().strip())
        nudge = cur - 1 if cur >= max_v else cur + 1
        with open(BL_PATH, "w") as f:
            f.write(f"{nudge}\n")
        with open(BL_PATH, "w") as f:
            f.write(f"{cur}\n")
    except OSError:
        pass


def invoke_thp_wake():
    if os.access(THP_WAKE, os.X_OK):
        try:
            subprocess.run([THP_WAKE], timeout=5, check=False)
        except (OSError, subprocess.SubprocessError):
            pass


def main():
    fd = os.open("/dev/kmsg", os.O_RDONLY)
    os.lseek(fd, 0, os.SEEK_END)
    while True:
        try:
            data = os.read(fd, 4096)
        except OSError as e:
            if e.errno == errno.EPIPE:
                continue
            time.sleep(0.5)
            continue
        if NEEDLE in data:
            time.sleep(0.05)
            nudge_backlight()
            invoke_thp_wake()


if __name__ == "__main__":
    main()
