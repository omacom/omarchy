"""Stream printer status for the Omarchy printer panel as JSON lines.

Everything comes from the default package set: CUPS (`ipptool`, talking to the
local scheduler and, for fresh supply levels, to network printers directly),
Avahi (`avahi-browse`, to find a network printer's addresses) and
`dbus-monitor`.

Started by Service.qml while a printer widget is on a bar, as
`python3 status.py`. Two kinds of line go to stdout, neither longer than
MAX_RECORD characters:

- the status, an object with "printers" and "jobs", printed when it changes;
- an event worth a notification, an object with "event", printed once.

Every value is a code or a name the printer gave; the panel words them in the
user's language. Lines on stdin: "refresh" forces an immediate update (sent
after cancelling a job or pausing a printer), "open" and "close" say whether a
panel is showing. The script exits when stdin closes, so it never outlives the
shell.

It waits for events rather than polling. CUPS announces job and printer
changes over D-Bus to a leased subscription this script holds, so the
scheduler is asked again only then, every POLL_ACTIVE seconds while a job is
printing, and every POLL_OPEN seconds while a panel is open. Only when D-Bus
events cannot be set up does it poll every POLL_NO_EVENTS seconds.

Two threads:

- The main thread asks the local scheduler for printers, jobs and the default
  printer (one `ipptool` run).
- A network thread does everything that can be slow: finding printers with
  Avahi, a TCP "knock" on every network printer every KNOCK_EVERY seconds
  (OFFLINE_AFTER misses in a row mean offline; CUPS itself only notices when
  it next sends a job), and asking printers directly for their supply levels
  every DEVICE_EVERY seconds, after a job finishes, and when a printer comes
  back. It works only while a panel is open or a job is waiting, and never
  delays the main thread.
"""
from __future__ import annotations

import ctypes
import fcntl
import json
import os
import re
import resource
import select
import shutil
import signal
import socket
import subprocess
import sys
import tempfile
import threading
import time
import urllib.parse

POLL_ACTIVE = 2
POLL_OPEN = 60
POLL_NO_EVENTS = 60
KNOCK_EVERY = 15
DEVICE_EVERY = 300
RESOLVE_EVERY = 1800
RESOLVE_RETRY = 60      # while a DNS-SD printer is unresolved or unreachable
REACH_TIMEOUT = 2       # seconds for each knock
OFFLINE_AFTER = 2       # missed knocks in a row before a printer counts as offline
IPPTOOL_TIMEOUT = 10    # enforced by subprocess; ipptool -T can hang on TLS
SUB_LEASE = 3600        # D-Bus subscription lease (s); renewed at half-life
EVENT_DEBOUNCE = 0.3

# Bounds, so the shell never buffers an unbounded line.
MAX_PRINTERS = 8
MAX_MARKERS = 8
MAX_JOBS = 20
MAX_EVENTS = 8
MAX_TEXT = 80
MAX_RECORD = 32768
MAX_ADDRS = 4
MAX_NETWORK = 32               # network entries kept; only configured printers qualify anyway
MAX_IPPTOOL_OUTPUT = 1 << 20   # bytes read from one ipptool run
MAX_IPPTOOL_MEMORY = 256 << 20  # address space for one ipptool run; it holds a whole reply in RAM
MAX_AVAHI_OUTPUT = 256 << 10   # bytes read from one avahi-browse run

# Absolute paths, so nothing earlier in PATH can stand in for these.
IPPTOOL = "/usr/bin/ipptool"
AVAHI_BROWSE = "/usr/bin/avahi-browse"
DBUS_MONITOR = "/usr/bin/dbus-monitor"
# The Unix socket activates cupsd when it is idle. TCP localhost:631 cannot.
CUPS_URI = "ipp://%2Frun%2Fcups%2Fcups.sock/"

# What a supply is, for the word under its cartridge in the panel: by the
# letter a printer names it with, by its marker-type where that is not a
# color, by its marker-color, or by a word in its name.
MARKER_KEYS = {"BK": "black", "K": "black", "C": "cyan", "M": "magenta", "Y": "yellow"}
MARKER_COLORS = {"#000000": "black", "#00FFFF": "cyan", "#FF00FF": "magenta", "#FFFF00": "yellow"}
MARKER_WORDS = (("black", "black"), ("cyan", "cyan"), ("magenta", "magenta"), ("yellow", "yellow"),
                ("gray", "gray"), ("grey", "gray"), ("drum", "drum"), ("waste", "waste"))
# printer-state-reasons worth a notification, by keyword prefix, and the code
# the panel has a sentence for.
PROBLEMS = {
    "media-jam": "paperJam",
    "media-empty": "outOfPaper",
    "media-needed": "loadPaper",
    "door-open": "doorOpen",
    "cover-open": "coverOpen",
    "input-tray-missing": "trayMissing",
    "toner-empty": "tonerEmpty",
    "marker-supply-empty": "supplyEmpty",
    "output-area-full": "outputFull",
}
# ipptool prints job-state as its keyword; numbers are accepted too.
JOB_STATES = {"3": "pending", "4": "held", "5": "printing", "6": "stopped",
              "7": "canceled", "8": "aborted", "9": "completed",
              "pending": "pending", "pending-held": "held", "processing": "printing",
              "processing-stopped": "stopped", "canceled": "canceled",
              "aborted": "aborted", "completed": "completed"}


def job_state(value) -> str:
    return JOB_STATES.get(str(value or "").strip(), "")


HEADER = ('GROUP operation-attributes-tag ATTR charset attributes-charset utf-8 '
          'ATTR naturalLanguage attributes-natural-language en ')
TESTS = {
    "cups": (
        '{ NAME "printers" OPERATION CUPS-Get-Printers ' + HEADER +
        'ATTR keyword requested-attributes printer-name,printer-info,printer-state,'
        'printer-state-reasons,printer-state-message,printer-is-accepting-jobs,'
        'queued-job-count,device-uri,marker-names,marker-levels,marker-low-levels,'
        'marker-colors,marker-types,printer-make-and-model,printer-is-temporary '
        'STATUS successful-ok STATUS client-error-not-found }\n'
        '{ NAME "jobs" OPERATION Get-Jobs ' + HEADER +
        'ATTR uri printer-uri ipp://localhost/ ATTR name requesting-user-name $user '
        'ATTR keyword which-jobs not-completed '
        'ATTR keyword requested-attributes job-id,job-name,job-state,job-printer-uri,'
        'job-originating-user-name,job-impressions-completed,time-at-creation '
        'STATUS successful-ok STATUS client-error-not-found }\n'
        '{ NAME "done" OPERATION Get-Jobs ' + HEADER +
        'ATTR uri printer-uri ipp://localhost/ ATTR name requesting-user-name $user '
        'ATTR keyword which-jobs completed ATTR integer limit 10 '
        'ATTR keyword requested-attributes job-id,job-name,job-state,job-printer-uri '
        'STATUS successful-ok STATUS client-error-not-found }\n'
        '{ NAME "default" OPERATION CUPS-Get-Default ' + HEADER +
        'ATTR keyword requested-attributes printer-name '
        'STATUS successful-ok STATUS client-error-not-found }\n'
    ),
    "device": (
        '{ NAME "device" OPERATION Get-Printer-Attributes ' + HEADER +
        'ATTR uri printer-uri $uri ATTR keyword requested-attributes marker-names,'
        'marker-levels,marker-low-levels,marker-colors,marker-types,'
        'printer-alert-description,printer-state-reasons,printer-make-and-model '
        'STATUS successful-ok STATUS successful-ok-ignored-or-substituted-attributes }\n'
    ),
    "subscribe": (
        '{ NAME "subscribe" OPERATION Create-Printer-Subscriptions ' + HEADER +
        'ATTR uri printer-uri ipp://localhost/ ATTR name requesting-user-name $user '
        'GROUP subscription-attributes-tag ATTR uri notify-recipient-uri dbus:// '
        'ATTR keyword notify-events job-created,job-completed,job-state-changed,'
        'printer-state-changed,printer-added,printer-deleted,printer-modified '
        f'ATTR integer notify-lease-duration {SUB_LEASE} '
        'STATUS successful-ok }\n'
    ),
    "renew": (
        '{ NAME "renew" OPERATION Renew-Subscription ' + HEADER +
        'ATTR uri printer-uri ipp://localhost/ ATTR integer notify-subscription-id $subid '
        'ATTR name requesting-user-name $user '
        'GROUP subscription-attributes-tag '
        f'ATTR integer notify-lease-duration {SUB_LEASE} '
        'STATUS successful-ok }\n'
    ),
    "unsubscribe": (
        '{ NAME "unsubscribe" OPERATION Cancel-Subscription ' + HEADER +
        'ATTR uri printer-uri ipp://localhost/ ATTR integer notify-subscription-id $subid '
        'ATTR name requesting-user-name $user '
        'STATUS successful-ok }\n'
    ),
}

LINE_RE = re.compile(r"^\s+([a-z0-9-]+) \(([^)]+)\) = (.*)$")
REQUEST_RE = re.compile(r"^    \S.*\[(PASS|FAIL|SKIP)\]\s*$")
OPERATION_RE = re.compile(r"^    [A-Za-z-]+:\s*$")
SKIP_ATTRS = {"attributes-charset", "attributes-natural-language"}


def clip(value, n=MAX_TEXT) -> str:
    s = "".join(ch for ch in str(value) if ch.isprintable())
    return s[:n]


def limit_memory(nbytes: int):
    """Return a child-setup hook that caps the child's address space."""
    def hook() -> None:
        try:
            resource.setrlimit(resource.RLIMIT_AS, (nbytes, nbytes))
        except (ValueError, OSError):
            pass
    return hook


def run_capped(argv: list[str], timeout: float, limit: int, memory: int = 0) -> str | None:
    """Run argv and return its stdout, reading at most `limit` bytes.

    Returns None if it cannot start, runs past `timeout`, or prints more than
    `limit` bytes; the command is then killed. Printers and mDNS advertisers
    control this output, so it is never read without a bound. `memory` (bytes,
    0 = none) caps the child's address space: a tool that holds a whole reply in
    RAM before printing it, like ipptool, then fails instead of exhausting memory.
    """
    try:
        proc = subprocess.Popen(argv, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                                stderr=subprocess.DEVNULL,
                                preexec_fn=limit_memory(memory) if memory else None)
    except OSError:
        return None
    buf = bytearray()
    ok = False
    deadline = time.monotonic() + timeout
    try:
        fd = proc.stdout.fileno()
        while True:
            left = deadline - time.monotonic()
            if left <= 0 or not select.select([fd], [], [], left)[0]:
                break
            chunk = os.read(fd, 65536)
            if not chunk:
                ok = True
                break
            buf += chunk
            if len(buf) > limit:
                break
    except OSError:
        pass
    finally:
        if not ok and proc.poll() is None:
            proc.kill()
        proc.stdout.close()
        try:
            proc.wait(timeout=max(0.1, deadline - time.monotonic()))
        except subprocess.TimeoutExpired:
            proc.kill()
            proc.wait()
    return buf.decode("utf-8", "replace") if ok else None


def run_ipptool(uri: str, test_file: str, variables: dict | None = None) -> list[list[dict]]:
    """Run one ipptool test file; return, per request, its attribute groups.

    `ipptool -tv` prints, per request, an "Operation-Name:" line, the
    request's own attributes, a "NAME ... [PASS]" line, then the response
    attributes as "name (type) = value" with "-- separator --" between groups
    (one group per printer or job). Only response attributes are collected.
    """
    argv = [IPPTOOL, "-tv"]
    for k, v in (variables or {}).items():
        argv += ["-d", f"{k}={v}"]
    out = run_capped(argv + [uri, test_file], IPPTOOL_TIMEOUT + 5, MAX_IPPTOOL_OUTPUT,
                      MAX_IPPTOOL_MEMORY)
    if out is None:
        return []
    requests: list[list[dict]] = []
    cur: dict = {}
    collecting = False

    def close_group() -> None:
        nonlocal cur
        if cur and requests:
            requests[-1].append(cur)
        cur = {}

    for line in out.splitlines()[:20000]:
        if OPERATION_RE.match(line):
            close_group()
            collecting = False
        elif REQUEST_RE.match(line):
            close_group()
            requests.append([])
            collecting = True
        elif line.strip() == "-- separator --":
            close_group()
        elif collecting:
            m = LINE_RE.match(line)
            if m and m.group(1) not in SKIP_ATTRS:
                cur[m.group(1)] = m.group(3)[:4096]
    close_group()
    return requests


def ipptool_ok(uri: str, test_file: str, variables: dict | None = None) -> bool:
    """True if every request in the test file passed."""
    argv = [IPPTOOL, "-t"]
    for k, v in (variables or {}).items():
        argv += ["-d", f"{k}={v}"]
    try:
        return subprocess.run(argv + [uri, test_file], timeout=IPPTOOL_TIMEOUT + 5, stdin=subprocess.DEVNULL,
                              stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0
    except (OSError, subprocess.TimeoutExpired):
        return False


def split_list(value: str) -> list[str]:
    return value.split(",") if value else []


def to_int(value, default=-1) -> int:
    try:
        return int(str(value).strip())
    except ValueError:
        return default


def marker_key(name: str, color: str, kind: str) -> str:
    if name.upper() in MARKER_KEYS:
        return MARKER_KEYS[name.upper()]
    if kind.startswith("waste"):
        return "waste"
    if kind == "opc":
        return "drum"
    if kind.startswith("fuser"):
        return "fuser"
    if kind == "transferunit":
        return "belt"
    if color.upper() in MARKER_COLORS:
        return MARKER_COLORS[color.upper()]
    if re.fullmatch(r"(?:#[0-9A-Fa-f]{6}){2,4}", color or ""):
        return "tricolor"
    low = name.lower()
    for word, key in MARKER_WORDS:
        if word in low:
            return key
    if re.search(r"\b(?:tri[- ]?colou?r|colou?r|cmy)\b", low):
        return "tricolor"
    return ""


def markers_from(attrs: dict) -> list[dict]:
    names = split_list(attrs.get("marker-names", ""))
    levels = split_list(attrs.get("marker-levels", ""))
    lows = split_list(attrs.get("marker-low-levels", ""))
    colors = split_list(attrs.get("marker-colors", ""))
    types = split_list(attrs.get("marker-types", ""))
    out = []
    for i, name in enumerate(names[:MAX_MARKERS]):
        color = colors[i] if i < len(colors) else ""
        # "waste-toner" from CUPS, "wasteToner" from a printer: one spelling.
        kind = re.sub(r"[^a-z]", "", (types[i] if i < len(types) else "").lower())
        out.append({
            "name": clip(name, 48),
            "key": marker_key(name, color, kind),
            "kind": "toner" if kind == "toner" else "ink" if kind.startswith("ink") else "",
            "level": to_int(levels[i]) if i < len(levels) else -1,
            "low": to_int(lows[i], 10) if i < len(lows) else 10,
            "color": color if re.fullmatch(r"#[0-9A-Fa-f]{6}", color or "") else "",
        })
    return out


def user_default() -> str:
    """The printer `lpoptions -d` made this user's default, or ''.

    CUPS keeps it in ~/.cups/lpoptions as a line "Default <name> ...", and its
    client side, which the print dialogs use, puts it before the scheduler's
    default.
    """
    try:
        with open(os.path.expanduser("~/.cups/lpoptions"), encoding="utf-8", errors="replace") as fh:
            for line in fh.read(65536).splitlines():
                parts = line.split()
                if len(parts) >= 2 and parts[0] == "Default":
                    return parts[1].split("/")[0]
    except OSError:
        pass
    return ""


def model_of(value: str) -> str:
    """Maker and model without the driver CUPS names after them."""
    return clip(re.split(r" - |, driverless", value or "")[0].strip())


def status_of(state: str, accepting: bool, reasons: list[str], alert: str, offline: bool = False) -> str:
    if offline or "offline" in reasons:
        return "offline"
    if state == "stopped" or not accepting:
        return "paused"
    if state == "processing":
        return "printing"
    if alert.lower() == "sleep":
        return "sleeping"
    return "ready"


def problems_of(reasons: list[str]) -> list[str]:
    out = []
    for r in reasons:
        for key, code in PROBLEMS.items():
            if r.startswith(key) and code not in out:
                out.append(code)
    return out[:6]


def reasons_from(value: str) -> list[str]:
    out = []
    for r in split_list(value):
        r = re.sub(r"-(error|warning|report)$", "", r.strip())
        if r and r != "none" and r not in out:
            out.append(clip(r, 48))
    return out[:12]


# ---------------------------------------------------------------- network

IPV4_RE = re.compile(r"^\d{1,3}(\.\d{1,3}){3}$")
IPV6_RE = re.compile(r"^[0-9A-Fa-f:]{2,39}$")
IFACE_RE = re.compile(r"^[A-Za-z0-9_.@-]{1,15}$")


def avahi_unescape(name: str) -> str:
    """avahi-browse -p escapes a service name's bytes as \\DDD (decimal)."""
    raw = re.sub(rb"\\(\d{3})", lambda m: bytes([int(m.group(1)) & 0xFF]),
                 name.encode("utf-8", "surrogateescape"))
    return raw.decode("utf-8", "replace")


def resolve_network() -> dict:
    """{service name: {"uri", "host", "addrs": [(family, addr, port, iface)]}}.

    Every announced address is kept, IPv4 first, so a printer that only has
    an IPv6 (link-local) address can still be reached.
    """
    found: dict = {}
    for service, scheme in (("_ipps._tcp", "ipps"), ("_ipp._tcp", "ipp")):
        out = run_capped([AVAHI_BROWSE, "-rpt", service], 8, MAX_AVAHI_OUTPUT)
        if out is None:
            continue
        for line in out.splitlines()[:500]:
            f = line.split(";")
            if len(f) < 10 or f[0] != "=":
                continue
            iface, name = f[1], avahi_unescape(f[3])
            host, addr, port, txt = f[6].rstrip("."), f[7], f[8], f[9]
            if not re.fullmatch(r"[A-Za-z0-9.-]{1,253}", host) or not port.isdigit():
                continue
            rp = re.search(r'"rp=([^"]*)"', txt)
            path = rp.group(1) if rp and re.fullmatch(r"[A-Za-z0-9/_.-]{0,64}", rp.group(1)) else "ipp/print"
            entry = found.get(name)
            # One entry per service name; IPPS wins over IPP.
            if entry is None or (scheme == "ipps" and entry["uri"].startswith("ipp:")):
                entry = found[name] = {"uri": f"{scheme}://{host}:{port}/{path}",
                                       "host": host, "addrs": []}
            if not entry["uri"].startswith(scheme + ":"):
                continue
            # The proto column is the network the announcement came over, not
            # the address family, so go by the address itself.
            if IPV4_RE.match(addr):
                cand = ("v4", addr, int(port), "")
            elif IPV6_RE.match(addr) and IFACE_RE.match(iface):
                cand = ("v6", addr, int(port), iface)
            else:
                continue
            if cand not in entry["addrs"] and len(entry["addrs"]) < MAX_ADDRS:
                entry["addrs"].append(cand)
    for entry in found.values():
        entry["addrs"].sort(key=lambda a: a[0] != "v4")
    return found


DNSSD_RE = re.compile(r"^(?:ipps?|dnssd)://([^/?]+?)\._ipps?\._tcp\.(?:local|domain)\.?/?")
PLAIN_RE = re.compile(r"^(ipps?)://(\[[0-9A-Fa-f:]+\]|[A-Za-z0-9.-]+)(?::(\d+))?(/\S*)?$")


def device_key(device_uri: str) -> str:
    """DNS-SD service name from a device URI, else ''.

    CUPS writes these as ipps://Name._ipps._tcp.local/ or, when added through
    system-config-printer and similar tools, dnssd://Name._ipps._tcp.local/.
    """
    m = DNSSD_RE.match(device_uri or "")
    return urllib.parse.unquote(m.group(1)) if m else ""


def is_network(device_uri: str) -> bool:
    return bool(device_key(device_uri) or PLAIN_RE.match(device_uri or ""))


def is_configured(name: str, entry: dict, device_uris) -> bool:
    """True if a discovered network entry belongs to a printer set up in CUPS.

    Avahi reports every printer on the LAN; keeping all of them would let any
    device there grow the helper's memory by rotating service names.
    """
    for uri in device_uris:
        if device_key(uri) == name:
            return True
        m = PLAIN_RE.match(uri or "")
        if m:
            want = m.group(2).strip("[]").rstrip(".").lower()
            if entry.get("host", "").lower() == want or any(a[1].lower() == want for a in entry.get("addrs", [])):
                return True
    return False


def reach_targets(device_uri: str, network: dict) -> list:
    """Candidate socket addresses to knock on, best first."""
    key = device_key(device_uri)
    if key:
        return list((network.get(key) or {}).get("addrs", []))
    m = PLAIN_RE.match(device_uri or "")
    if m:
        return [("name", m.group(2).strip("[]"), int(m.group(3) or 631), "")]
    return []


def knock(targets: list) -> bool:
    """True if any candidate accepts a TCP connection within REACH_TIMEOUT."""
    for family, addr, port, iface in targets:
        try:
            if family == "v6":
                scope = socket.if_nametoindex(iface) if iface else 0
                with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
                    s.settimeout(REACH_TIMEOUT)
                    s.connect((addr, port, 0, scope))
            else:
                with socket.create_connection((addr, port), timeout=REACH_TIMEOUT):
                    pass
            return True
        except OSError:
            continue
    return False


def direct_uri(device_uri: str, network: dict) -> str:
    """The URI to query the printer itself, or ''."""
    key = device_key(device_uri)
    if key:
        entry = network.get(key)
        return entry["uri"] if entry else ""
    m = PLAIN_RE.match(device_uri or "")
    if m and not m.group(2).startswith("["):
        return device_uri
    return ""


# ---------------------------------------------------------------- network thread

class NetWatch(threading.Thread):
    """Avahi lookups, knocks and direct printer queries, off the main thread.

    The main thread hands over the current device URIs with set_printers()
    and reads results with snapshot(). Whenever a result changes what the
    panel shows, a byte is written to `wake_fd` so the main thread re-emits.

    One cycle runs at start, and after that whenever the main thread asks for
    one. Cycles repeat every KNOCK_EVERY seconds only while set_watching(True)
    holds, which the main thread sets while a panel is open or a job is
    waiting; otherwise the thread sleeps.
    """

    def __init__(self, files: dict, wake_fd: int):
        super().__init__(daemon=True)
        self.files = files
        self.wake_fd = wake_fd
        self.lock = threading.Lock()
        self.kick = threading.Event()
        self.printers: dict = {}         # name -> device-uri (set by main)
        self.network: dict = {}
        self.misses: dict = {}
        self.device: dict = {}           # name -> fresh readings
        self.resolved_at = 0.0
        self.device_at = 0.0
        self.want_device = True
        self.watching = False

    def set_printers(self, printers: dict) -> None:
        with self.lock:
            changed = printers != self.printers
            # What was read belongs to the device, not to the queue's name.
            for name, uri in self.printers.items():
                if printers.get(name) != uri:
                    self.misses.pop(name, None)
                    self.device.pop(name, None)
                    self.want_device = True
            self.printers = dict(printers)
        if changed:
            self.kick.set()

    def set_watching(self, watching: bool) -> None:
        with self.lock:
            started = watching and not self.watching
            self.watching = watching
        if started:
            self.kick.set()

    def request_device(self) -> None:
        with self.lock:
            self.want_device = True
        self.kick.set()

    def snapshot(self) -> tuple[dict, set, dict]:
        with self.lock:
            offline = {n for n, k in self.misses.items() if k >= OFFLINE_AFTER}
            return dict(self.network), offline, {k: dict(v) for k, v in self.device.items()}

    def wake(self) -> None:
        try:
            os.write(self.wake_fd, b"n")
        except OSError:
            pass

    def run(self) -> None:
        while True:
            try:
                self.cycle()
            except Exception:  # noqa: BLE001 - never let the thread die
                pass
            with self.lock:
                watching = self.watching
            self.kick.wait(KNOCK_EVERY if watching else None)
            self.kick.clear()

    def cycle(self) -> None:
        now = time.monotonic()
        with self.lock:
            printers = dict(self.printers)
            network = dict(self.network)
            misses = dict(self.misses)
        net_printers = {n: u for n, u in printers.items() if is_network(u)}
        if not net_printers:
            return

        unresolved = any((key := device_key(uri)) and (key not in network or misses.get(name, 0) >= OFFLINE_AFTER)
                         for name, uri in net_printers.items())
        if now - self.resolved_at > (RESOLVE_RETRY if unresolved else RESOLVE_EVERY) or not self.resolved_at:
            fresh = resolve_network()
            self.resolved_at = now
            # Merge, so a printer that is off right now keeps its last addresses,
            # but keep only entries for printers set up in CUPS: that drops
            # every unrelated device on the LAN, and a printer that was removed.
            uris = list(net_printers.values())
            network = {k: v for k, v in {**network, **fresh}.items() if is_configured(k, v, uris)}
            network = dict(list(network.items())[:MAX_NETWORK])
            with self.lock:
                self.network = network

        changed = False
        back = False
        for name, uri in net_printers.items():
            targets = reach_targets(uri, network)
            ok = bool(targets) and knock(targets)
            with self.lock:
                if self.printers.get(name) != uri:
                    continue  # replaced during the knock
                before = self.misses.get(name, 0)
                self.misses[name] = 0 if ok else before + 1
                after = self.misses[name]
            if (before >= OFFLINE_AFTER) != (after >= OFFLINE_AFTER):
                changed = True
                back = back or ok
        if changed:
            self.wake()

        with self.lock:
            due = self.want_device or back or now - self.device_at > DEVICE_EVERY
            self.want_device = False
        if not due:
            return
        self.device_at = now
        retry = False
        for name, uri in net_printers.items():
            with self.lock:
                missed = self.misses.get(name, 0) > 0
            target = direct_uri(uri, network)
            # Skip printers that just missed a knock: the query would only
            # sit out its timeout.
            if not target or missed:
                continue
            r = run_ipptool(target, self.files["device"])
            attrs = r[0][0] if r and r[0] else None
            if attrs and attrs.get("marker-names"):
                attrs["_at"] = str(int(time.time()))
                with self.lock:
                    if self.printers.get(name) != uri:
                        continue  # replaced during the query
                    self.device[name] = attrs
                self.wake()
            else:
                retry = True  # a sleeping printer can miss a query
        if retry:
            self.device_at = now - DEVICE_EVERY + 60


# ---------------------------------------------------------------- CUPS events

def die_with_parent() -> None:
    """Child setup: get SIGTERM if this script dies, however it dies."""
    try:
        ctypes.CDLL("libc.so.6", use_errno=True).prctl(1, signal.SIGTERM)  # PR_SET_PDEATHSIG
    except OSError:
        pass


class Events:
    """CUPS job/printer events over D-Bus, through a leased subscription.

    `fd` is readable whenever dbus-monitor saw a CUPS signal; `ok` is False if
    events could not be set up, in which case the main loop polls instead and
    maintain() tries again every POLL_NO_EVENTS seconds.
    """

    def __init__(self, files: dict):
        self.files = files
        self.proc = None
        self.sub_id = 0
        self.renew_at = 0.0
        self.fd = -1
        self.ok = False
        self.start()

    def start(self) -> None:
        self.stop()
        self.renew_at = self.clock() + POLL_NO_EVENTS
        try:
            self.proc = subprocess.Popen(
                [DBUS_MONITOR, "--system", "type='signal',interface='org.cups.cupsd.Notifier'"],
                stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
                preexec_fn=die_with_parent)
        except OSError:
            return
        self.fd = self.proc.stdout.fileno()
        fl = fcntl.fcntl(self.fd, fcntl.F_GETFL)
        fcntl.fcntl(self.fd, fcntl.F_SETFL, fl | os.O_NONBLOCK)
        r = run_ipptool(CUPS_URI, self.files["subscribe"])
        sub = r[0][0] if r and r[0] else {}
        self.sub_id = to_int(sub.get("notify-subscription-id"), 0)
        self.ok = self.sub_id > 0
        self.renew_at = self.clock() + (SUB_LEASE / 2 if self.ok else POLL_NO_EVENTS)

    @staticmethod
    def clock() -> float:
        return time.clock_gettime(time.CLOCK_BOOTTIME)

    def alive(self) -> bool:
        return bool(self.proc) and self.proc.poll() is None

    def drain(self) -> tuple[bool, bool]:
        """Read pending CUPS signals and whether any report a printer change."""
        got = False
        printer_changed = False
        try:
            for _ in range(64):  # bounded: at most 256 KiB per wake-up
                chunk = os.read(self.fd, 4096)
                if not chunk:
                    break
                printer_changed = printer_changed or b"member=Printer" in chunk
                got = got or printer_changed or b"member=Job" in chunk
        except BlockingIOError:
            pass
        except OSError:
            pass
        return got, printer_changed

    def maintain(self) -> bool:
        """Return whether the subscription was lost or re-established."""
        now = self.clock()
        if self.proc is not None and not self.alive():
            was_ok = self.ok
            self.stop()
            self.renew_at = now + POLL_NO_EVENTS
            return was_ok
        if now < self.renew_at:
            return False
        if not self.ok:
            self.start()
            return self.ok
        self.renew_at = now + SUB_LEASE / 2
        # If CUPS lost the subscription (a restart), make a new one.
        if not ipptool_ok(CUPS_URI, self.files["renew"], {"subid": self.sub_id}):
            self.sub_id = 0
            self.start()
            return True
        return False

    def stop(self) -> None:
        if self.sub_id > 0:
            ipptool_ok(CUPS_URI, self.files["unsubscribe"], {"subid": self.sub_id})
            self.sub_id = 0
        if self.proc and self.proc.poll() is None:
            self.proc.terminate()
            try:
                self.proc.wait(timeout=2)
            except subprocess.TimeoutExpired:
                self.proc.kill()
        self.proc = None
        self.fd = -1
        self.ok = False


# ---------------------------------------------------------------- main loop

class Monitor:
    def __init__(self, tmpdir: str, net: NetWatch | None = None):
        self.files = {}
        for name, body in TESTS.items():
            path = os.path.join(tmpdir, name + ".test")
            with open(path, "w") as fh:
                fh.write(body)
            self.files[name] = path
        self.net = net
        self.cups: tuple = ([], [], [], "")  # last scheduler answer
        self.cups_ok = False
        self.active_jobs: dict = {}     # job id -> (name, printer, state)
        self.problems: set = set()      # (printer, code) already announced
        self.low: set = set()           # (printer, marker) already announced
        self.seen_device: set = set()   # printers with an initial direct reading
        self.offline_told: set = set()  # printers already announced as offline
        self.events: list = []          # announcements not printed yet
        self.first = True
        self.last = ""
        self.busy = False
        self.waiting = False

    def poll_cups(self) -> None:
        res = run_ipptool(CUPS_URI, self.files["cups"])
        if len(res) < 3:
            self.cups_ok = False
            self.busy = self.waiting = False
            return
        printers_raw = [p for p in res[0] if p.get("printer-name")][:MAX_PRINTERS]
        default = res[3][0].get("printer-name", "") if len(res) > 3 and res[3] else ""
        self.cups = (printers_raw, res[1], res[2], default)
        self.cups_ok = True
        if self.net:
            self.net.set_printers({p["printer-name"]: p.get("device-uri", "") for p in printers_raw})

    def build(self) -> dict:
        if not self.cups_ok:
            return {"ok": False, "error": "cups", "printers": [], "jobs": []}
        printers_raw, jobs_raw, done_raw, default = self.cups
        network, offline, device = self.net.snapshot() if self.net else ({}, set(), {})

        # CUPS adds a temporary queue for a network printer when an app prints
        # to it directly (a browser's print dialog, say). When a saved queue
        # already points at the same printer, fold the temporary one into it:
        # it would only show up as a second, identical printer.
        def same_device(p: dict) -> str:
            uri = p.get("device-uri", "")
            return device_key(uri) or uri
        saved = {same_device(p): p.get("printer-name", "") for p in printers_raw
                 if p.get("printer-is-temporary") != "true"}
        alias: dict = {}
        printers = []
        for p in printers_raw:
            name = p.get("printer-name", "")
            if not re.fullmatch(r"[^\x00-\x20\x7f/#]{1,127}", name):
                continue
            if p.get("printer-is-temporary") == "true" and saved.get(same_device(p)):
                alias[name] = saved[same_device(p)]
                continue
            dev = device.get(name)
            reasons = reasons_from(p.get("printer-state-reasons", ""))
            if dev:
                for r in reasons_from(dev.get("printer-state-reasons", "")):
                    if r not in reasons:
                        reasons.append(r)
            markers = markers_from(dev if dev and dev.get("marker-names") else p)
            state = clip(p.get("printer-state", "unknown"), 16)
            accepting = p.get("printer-is-accepting-jobs", "true") == "true"
            alert = clip((dev or {}).get("printer-alert-description", "").split(",")[0], 40)
            printers.append({
                "name": name,
                "info": clip(p.get("printer-info", "") or name),
                "model": model_of((dev or {}).get("printer-make-and-model", "")) or model_of(p.get("printer-make-and-model", "")),
                "state": state,
                "accepting": accepting,
                "status": status_of(state, accepting, reasons, alert, name in offline),
                "problems": problems_of(reasons),
                "message": clip(p.get("printer-state-message", "")),
                "reasons": reasons,
                "queued": max(0, to_int(p.get("queued-job-count", 0), 0)),
                "markers": markers,
                "alert": alert,
                "readingsAt": to_int((dev or {}).get("_at", 0), 0),
            })

        mine = user_default()
        if any(p["name"] == mine for p in printers):
            default = mine

        user = os.environ.get("USER", "")
        jobs = []
        current: dict = {}
        for j in jobs_raw:
            jid = to_int(j.get("job-id"), 0)
            if jid <= 0:
                continue
            state = job_state(j.get("job-state")) or "pending"
            printer = urllib.parse.unquote(j.get("job-printer-uri", "").rsplit("/", 1)[-1])
            printer = alias.get(printer, printer)
            jname = j.get("job-name", "")
            current[jid] = (jname, printer, state)
            if len(jobs) < MAX_JOBS:
                jobs.append({
                    "id": jid,
                    "printer": clip(printer, 127),
                    "name": clip(jname),
                    "state": state,
                    "pages": max(0, to_int(j.get("job-impressions-completed", 0), 0)),
                    "mine": j.get("job-originating-user-name", "") == user,
                    "created": max(0, to_int(j.get("time-at-creation", 0), 0)),
                })

        finished = {to_int(j.get("job-id"), 0): j for j in done_raw if to_int(j.get("job-id"), 0) > 0}
        direct = {p["name"] for p in printers if p["name"] in device}
        first_direct = direct - self.seen_device
        self.seed([p for p in printers if self.first or p["name"] in first_direct])
        self.seen_device = direct
        if not self.first:
            self.events += self.changes(printers, current, finished)
        # A job just left the queue: read fresh toner soon.
        if self.net and any(jid not in current for jid in self.active_jobs):
            self.net.request_device()
        self.active_jobs = current
        self.first = False
        # Poll fast only while something is actually printing; a job waiting
        # for an offline printer does not need a 2-second loop.
        offline_names = {p["name"] for p in printers if p["status"] == "offline"}
        self.busy = (any(s == "printing" and name not in offline_names for _, name, s in current.values())
                     or any(p["state"] == "processing" and p["status"] != "offline" for p in printers))
        self.waiting = bool(current)
        return {"ok": True, "default": clip(default, 127), "printers": printers, "jobs": jobs}

    def poll(self) -> dict:
        self.poll_cups()
        return self.build()

    def seed(self, printers: list) -> None:
        """Remember conditions present at start, so they are not announced."""
        for p in printers:
            for code in p["problems"]:
                self.problems.add((p["name"], code))
            for m in p["markers"]:
                if 0 <= m["level"] <= m["low"]:
                    self.low.add((p["name"], m["name"]))

    def changes(self, printers: list, current: dict, finished: dict) -> list:
        """Events for what changed since the last answer, each told once."""
        out = []
        info = {p["name"]: p["info"] for p in printers}
        for jid, (jname, printer_name, _state) in self.active_jobs.items():
            if jid in current:
                continue
            state = job_state((finished.get(jid) or {}).get("job-state"))
            if state in ("completed", "aborted"):
                out.append({"event": "printed" if state == "completed" else "failed",
                            "printer": info.get(printer_name, ""), "job": clip(jname)})
        for p in printers:
            # Offline with work waiting: say so once per outage.
            if p["status"] == "offline" and p["queued"] > 0:
                if p["name"] not in self.offline_told:
                    self.offline_told.add(p["name"])
                    out.append({"event": "offline", "printer": p["info"], "count": p["queued"]})
            elif p["status"] != "offline":
                self.offline_told.discard(p["name"])
            for code in p["problems"]:
                if (p["name"], code) not in self.problems:
                    out.append({"event": "problem", "printer": p["info"], "code": code})
            self.problems = ({k for k in self.problems if k[0] != p["name"]}
                             | {(p["name"], code) for code in p["problems"]})
            lows = set()
            for m in p["markers"]:
                if 0 <= m["level"] <= m["low"]:
                    lows.add(m["name"])
                    if (p["name"], m["name"]) not in self.low:
                        out.append({"event": "supplyLow", "printer": p["info"], "name": m["name"],
                                    "key": m["key"], "level": m["level"]})
            self.low = {k for k in self.low if k[0] != p["name"]} | {(p["name"], n) for n in lows}
        return out

    def emit(self, payload: dict) -> None:
        line = json.dumps(payload, separators=(",", ":"))
        if len(line) > MAX_RECORD:
            payload = dict(payload, jobs=[], printers=[dict(p, markers=[], reasons=p["reasons"][:2])
                                                        for p in payload.get("printers", [])])
            line = json.dumps(payload, separators=(",", ":"))
            if len(line) > MAX_RECORD:
                line = json.dumps({"ok": False, "error": "size", "printers": [], "jobs": []})
        if line != self.last:
            self.last = line
            print(line, flush=True)

    def emit_events(self) -> None:
        for event in self.events[:MAX_EVENTS]:
            print(json.dumps(event, separators=(",", ":")), flush=True)
        self.events = []


def poll_interval(busy: bool, panel_open: bool, events_ok: bool) -> float:
    """Seconds until the scheduler is asked again without an event."""
    if busy:
        return POLL_ACTIVE
    if panel_open:
        return POLL_OPEN
    return float("inf") if events_ok else POLL_NO_EVENTS


def main() -> int:
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
    signal.signal(signal.SIGHUP, lambda *_: sys.exit(0))
    signal.signal(signal.SIGPIPE, signal.SIG_DFL)
    tmpdir = tempfile.mkdtemp(prefix="omarchy-printer-")
    events = None
    try:
        wake_r, wake_w = os.pipe()
        os.set_blocking(wake_r, False)
        mon = Monitor(tmpdir)
        net = NetWatch(mon.files, wake_w)
        mon.net = net
        mon.poll_cups()
        net.start()
        events = Events(mon.files)
        panel_open = False
        command_fd = sys.stdin.fileno()
        pending = b""
        next_poll = 0.0
        while True:
            now = time.monotonic()
            if now >= next_poll:
                mon.poll_cups()
                next_poll = now + poll_interval(mon.busy, panel_open, events.ok and mon.cups_ok)
            mon.emit(mon.build())
            mon.emit_events()
            net.set_watching(panel_open or mon.waiting)
            # build() may have changed `busy`; tighten the schedule if so.
            if mon.busy:
                next_poll = min(next_poll, time.monotonic() + POLL_ACTIVE)

            watch = [wake_r, command_fd] + ([events.fd] if events.fd >= 0 else [])
            # Lease time includes suspend, while select's timeout does not.
            # Check it within a minute of resume without polling CUPS early.
            wait = min(next_poll - time.monotonic(), events.renew_at - events.clock(), POLL_NO_EVENTS)
            try:
                ready, _, _ = select.select(watch, [], [], max(0.05, wait))
            except (OSError, ValueError):
                ready = []
                time.sleep(1)
            if wake_r in ready:
                try:
                    os.read(wake_r, 4096)
                except OSError:
                    pass
            if command_fd in ready:
                chunk = os.read(command_fd, 4096)
                if not chunk:
                    return 0  # the shell went away
                lines = (pending + chunk).split(b"\n")
                pending = lines.pop()[-64:]
                for line in lines:
                    command = line.strip()
                    if command in (b"refresh", b"open"):
                        panel_open = panel_open or command == b"open"
                        next_poll = 0.0
                        net.request_device()
                    elif command == b"close":
                        panel_open = False
                        if next_poll != 0.0:
                            next_poll = time.monotonic() + poll_interval(mon.busy, False, events.ok and mon.cups_ok)
            if events.fd >= 0 and events.fd in ready:
                changed, printer_changed = events.drain()
                if changed:
                    # Let a burst of signals settle, then poll once.
                    time.sleep(EVENT_DEBOUNCE)
                    _, more_printer_changes = events.drain()
                    if printer_changed or more_printer_changes:
                        net.request_device()
                    next_poll = 0.0
            if events.maintain():
                next_poll = 0.0
    finally:
        if events:
            events.stop()
        shutil.rmtree(tmpdir, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
