"""Run an install on a PTY and follow what pacman draws on it.

A PTY is what makes pacman draw its progress. The command reads /dev/null all the
same: there is nobody to answer it, so whatever needs a password has to ask
through polkit's dialog rather than wait at a prompt nobody sees.
"""

from __future__ import annotations

import contextlib
import errno
import fcntl
import os
import pty
import re
import select
import struct
import subprocess
import termios
from collections.abc import Callable

ESCAPE_RE = re.compile(r"\x1b(?:\[[0-?]*[ -/]*[@-~]|\][^\x07\x1b]*(?:\x07|\x1b\\)|[@-Z\\-_])")
SIZE = r"([\d.,]+)\s+([KMGT]?i?B)"
# pacman translates its words, so only the shape of a line is read:
#   cowsay-3.8.4-1-any   14.3 KiB  0.00 B/s --:-- [---c o o ]  73%
#   Total (2/5)         251.6 KiB  2.67 MiB/s 00:00 [-------] 100%
#   (1/2) installing jq                             [-------] 100%
#   :: Processing package changes...
DOWNLOAD_RE = re.compile(rf"\s{SIZE}\s+{SIZE}/s\s.*?(\d+)%\s*$")
OVERALL_RE = re.compile(r"\(\s*\d+/\d+\)")
STEP_RE = re.compile(r"^(?:\(\s*(\d+)/(\d+)\)\s+)?(.*?)\s*\[[^\]]*\]\s+(\d+)%\s*$")
# Chinese ends the label with a full-width colon.
TOTAL_RE = re.compile(rf"[:：]\s+{SIZE}\s*$")
UNITS = {"B": 1, "KiB": 1024, "MiB": 1024**2, "GiB": 1024**3, "TiB": 1024**4}

STAGES = ("starting", "downloading", "verifying", "installing", "finishing")
# Keys, integrity, loading, conflicts and disk space, each a pass over the packages.
CHECKS = 5


def in_bytes(number: str, unit: str) -> float:
    try:
        return float(number.replace(",", ".")) * UNITS.get(unit, 1)
    except ValueError:
        return 0.0


class PacmanProgress:
    """The stage pacman is in, and how far through it, from 0 to 1. Never goes back,
    so a second transaction in the same install doesn't either."""

    def __init__(self) -> None:
        self.stage = "starting"
        self.fraction = 0.0
        self.rate = 0.0
        self.total = 0.0
        self.multiple = False
        self.checks = -1
        self.check: str | None = None

    def feed(self, line: str) -> None:
        if match := DOWNLOAD_RE.search(line):
            name = line[: match.start()].rstrip()
            overall = bool(OVERALL_RE.search(name))
            self.multiple = self.multiple or overall
            # With several packages only their sum counts, not each one's line.
            if name.endswith(".sig") or (self.multiple and not overall):
                return
            fraction = int(match[5]) / 100
            # One package's line may come before the sum's, so it counts for its
            # part of the total.
            if not overall and self.total:
                fraction = min(fraction, in_bytes(match[1], match[2]) / self.total)
            self.rate = in_bytes(match[3], match[4])
            self.advance("downloading", fraction)
        elif match := STEP_RE.match(line):
            percent = int(match[4])
            if STAGES.index(self.stage) < STAGES.index("installing"):
                # A quick check may only ever be drawn at 100%, so its name tells it apart.
                if match[3] != self.check:
                    self.check = match[3]
                    self.checks = min(self.checks + 1, CHECKS - 1)
                self.advance("verifying", (self.checks + percent / 100) / CHECKS)
            elif match[1]:
                # The percentage is one package's, so it is spread over them all.
                self.advance("installing", (max(int(match[1]), 1) - 1 + percent / 100) / max(int(match[2]), 1))
        elif line.startswith("::"):
            # The first heading after the checks starts the changes, and the first
            # after those is for the hooks.
            if self.stage == "verifying":
                self.advance("installing", 0.0)
            elif self.stage == "installing" and self.fraction > 0:
                self.advance("finishing", 0.0)
        elif not self.total and (match := TOTAL_RE.search(line)):
            # The first total pacman prints is the download's, if there is one.
            self.total = in_bytes(match[1], match[2])

    def advance(self, stage: str, fraction: float) -> None:
        if stage == self.stage:
            self.fraction = max(self.fraction, fraction)
        elif STAGES.index(stage) > STAGES.index(self.stage):
            self.stage, self.fraction = stage, fraction

    def percent(self, scale: dict[str, tuple[int, int]]) -> int:
        """The whole as one figure, given where each stage starts and how much it takes."""
        start, share = scale[self.stage]
        return int(start + share * self.fraction)


class LineReader:
    """Splits terminal output into plain lines, each redraw of one included."""

    def __init__(self) -> None:
        self.pending = b""

    def feed(self, data: bytes) -> list[str]:
        *lines, self.pending = re.split(rb"[\r\n]", self.pending + data)
        return [line for line in map(self.plain, lines) if line.strip()]

    def rest(self) -> list[str]:
        line, self.pending = self.plain(self.pending), b""
        return [line] if line.strip() else []

    @staticmethod
    def plain(line: bytes) -> str:
        text = ESCAPE_RE.sub("", line.decode("utf-8", errors="replace"))
        text = text.replace("\u00a0", " ").replace("\u202f", " ")
        return "".join(char for char in text if char == "\t" or char.isprintable()).rstrip()


def follow(
    command: list[str],
    on_line: Callable[[str], None],
    update: Callable[[], float | None] = lambda: None,
    env: dict[str, str] | None = None,
) -> int:
    """Run the command, passing on each line it writes, and return its status.

    `update` is called after any output, and says in how many seconds it wants to
    be called again without some.
    """
    master, slave = pty.openpty()
    fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 120, 0, 0))
    try:
        child = subprocess.Popen(
            command, stdin=subprocess.DEVNULL, stdout=slave, stderr=slave, start_new_session=True, env=env
        )
    except OSError:
        os.close(master)
        raise
    finally:
        os.close(slave)
    os.set_blocking(master, False)

    # The command's end is what ends this, not its output's: an app it opened
    # may hold the PTY for as long as it runs.
    pidfd = os.pidfd_open(child.pid)
    poller = select.poll()
    poller.register(master, select.POLLIN)
    poller.register(pidfd, select.POLLIN)
    reader = LineReader()
    finished = False
    try:
        while not finished:
            wait = update()
            ready = dict(poller.poll(None if wait is None else max(0.0, wait) * 1000))
            finished = pidfd in ready
            reading = finished or master in ready
            while reading:
                try:
                    data = os.read(master, 65536)
                except BlockingIOError:
                    break
                except OSError as exc:
                    if exc.errno != errno.EIO:
                        raise
                    data = b""
                if not data:
                    if master in ready:
                        poller.unregister(master)
                    break
                for line in reader.feed(data):
                    on_line(line)
        for line in reader.rest():
            on_line(line)
        return child.wait()
    finally:
        # Only when this is interrupted. What already runs as root finishes.
        if child.poll() is None:
            with contextlib.suppress(OSError):
                child.terminate()
        os.close(pidfd)
        os.close(master)
