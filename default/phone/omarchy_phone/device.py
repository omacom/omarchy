"""Which phone, adb, and the server Omarchy keeps running on the phone.

The server is omarchy-android-control: a dex run by app_process as the adb shell user, holding one
UiAutomation connection, so reading the screen takes milliseconds instead of the seconds
`uiautomator dump` and `screencap` spend starting up on every call.
"""

from contextlib import contextmanager
import fcntl
import hashlib
import hmac
import json
import os
import secrets
import shlex
import socket
import stat
import subprocess
import time

from .errors import NotFound, PhoneError, Usage

SOCKET = "omarchy-phone"
MAIN = "org.omarchy.phone.Server"
REMOTE_LOG = "/data/local/tmp/omarchy-android-control.log"


def server_dex() -> str:
  return os.environ.get("OMARCHY_PHONE_SERVER", "/usr/share/omarchy-android-control/omarchy-android-control.dex")


def adb(serial, *args, timeout: float = 20, input=None) -> str:
  cmd = ["adb"] + (["-s", serial] if serial else []) + [str(a) for a in args]
  try:
    done = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout, input=input,
                          stdin=None if input is not None else subprocess.DEVNULL)
  except FileNotFoundError:
    raise PhoneError("adb is missing. Install Phone first: omarchy install phone")
  except subprocess.TimeoutExpired:
    raise PhoneError(f"adb {args[0]} took longer than {timeout:g}s. Check that the phone is still connected.")
  if done.returncode != 0:
    raise PhoneError((done.stderr or done.stdout).strip() or f"adb {args[0]} failed")
  return done.stdout


def shell(serial, *words, timeout: float = 20) -> str:
  """Runs a command in the phone's shell. adb joins its arguments into one line for that shell,
  so each word is quoted here rather than trusted to survive the join."""
  return adb(serial, "shell", " ".join(shlex.quote(str(w)) for w in words), timeout=timeout)


def ready() -> list:
  return [line.split()[0] for line in adb(None, "devices").splitlines()[1:]
          if len(line.split()) >= 2 and line.split()[1] == "device"]


def over_wifi(serial: str) -> bool:
  return ":" in serial or "_adb-tls-connect" in serial


def getprop(serial: str, name: str) -> str:
  try:
    return shell(serial, "getprop", name, timeout=5).strip()
  except PhoneError:
    return ""


def pick(requested=None) -> str:
  """The phone to work on. One phone reached by cable and over Wi-Fi is worked over its cable;
  two different devices need --device, since guessing would act on the wrong one."""
  devices = ready()
  if not devices:
    # A phone paired over Wi-Fi reconnects over mDNS shortly after adb starts.
    try:
      adb(None, "wait-for-device", timeout=5)
    except PhoneError:
      pass
    devices = ready()
  if requested:
    if requested in devices:
      return requested
    raise NotFound(f"No phone {requested} is connected", candidates=[{"serial": d} for d in devices])
  if not devices:
    unauthorized = "unauthorized" in adb(None, "devices")
    raise PhoneError("The phone has not allowed USB debugging from this computer yet. Unlock it and accept the prompt."
                     if unauthorized else "No phone is connected. Connect one with: omarchy setup phone")
  if len(devices) == 1:
    return devices[0]
  # Some cheap phones share a placeholder serial, so the model has to match too.
  phones = {}
  for d in sorted(devices, key=over_wifi):
    serial = getprop(d, "ro.serialno")
    phones.setdefault(f"{serial}\x1f{getprop(d, 'ro.product.model')}" if serial else d, d)
  if len(phones) == 1:
    return next(iter(phones.values()))
  raise NotFound("More than one phone is connected. Pick one with --device",
                 candidates=[{"serial": d, "model": getprop(d, "ro.product.model")} for d in phones.values()])


def _hold(path: str):
  """Holds the phone for this command, so two at once never act on each other's listing."""
  f = open(path, "a")
  for _ in range(300):
    try:
      fcntl.flock(f, fcntl.LOCK_EX | fcntl.LOCK_NB)
      return f
    except BlockingIOError:
      time.sleep(0.1)
  f.close()
  raise PhoneError("Another omarchy phone command has been running for 30s. Try again when it is done.")


@contextmanager
def hold():
  """Holds the shared phone lock for a command that runs without Phone."""
  f = _hold(os.path.join(state_dir(), "lock"))
  try:
    yield
  finally:
    f.close()


def _counter(at_least: int = 0) -> int:
  """The next control number across every phone and connection, raised to `at_least`."""
  path = os.path.join(state_dir(), "next")
  with open(path, "a+") as f:
    fcntl.flock(f, fcntl.LOCK_EX)
    f.seek(0)
    try:
      now = int(f.read().strip() or 1)
    except ValueError:
      now = 1
    if at_least > now:
      f.seek(0)
      f.truncate()
      f.write(str(at_least))
      now = at_least
  return now


def state_dir() -> str:
  """Where the phone's secret and numbers live: refused unless it is a directory of this user's
  that no one else can open, which a fallback under /tmp could otherwise be made to be."""
  base = os.environ.get("XDG_RUNTIME_DIR") or f"/tmp/omarchy-phone-{os.getuid()}"
  path = os.path.join(base, "omarchy-phone")
  mine = (path,) if os.environ.get("XDG_RUNTIME_DIR") else (base, path)
  for d in mine:
    try:
      os.mkdir(d, 0o700)
    except FileExistsError:
      pass
  for d in mine:
    st = os.lstat(d)
    if not stat.S_ISDIR(st.st_mode) or st.st_uid != os.getuid() or st.st_mode & 0o077:
      raise PhoneError(f"{d} is not a private directory of this user's. Set XDG_RUNTIME_DIR to one.")
  return path


class Phone:
  """One phone and a connection to its server, started on first use and left running after."""

  def __init__(self, requested=None):
    self.serial = pick(requested)
    name = self.serial.replace("/", "_")
    self._path = os.path.join(state_dir(), name + ".json")
    # One lock for every phone: the same phone over USB and Wi-Fi has two serials, and the number
    # counter is shared between phones.
    self._lock = _hold(os.path.join(state_dir(), "lock"))
    try:
      with open(self._path) as f:
        self.state = json.load(f)
    except (OSError, ValueError):
      self.state = {}
    # One counter for every connection, so the same phone reached over Wi-Fi after USB never
    # hands out a number it gave a different control before.
    self.state["next"] = max(self.state.get("next", 1), _counter())
    self._file = None

  def save(self):
    tmp = self._path + ".tmp"
    with os.fdopen(os.open(tmp, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600), "w") as f:
      json.dump(self.state, f)
    os.replace(tmp, self._path)
    _counter(self.state.get("next", 1))

  def call(self, cmd: str, **args) -> dict:
    if self._file is None:
      self._connect()
    try:
      self._file.write((json.dumps({"cmd": cmd, **args}) + "\n").encode())
      self._file.flush()
      line = self._file.readline()
    except OSError as e:
      raise PhoneError(f"Lost the phone during {cmd} ({e}). It may have happened anyway: check the screen before repeating it.")
    if not line:
      raise PhoneError(f"The phone's server closed the connection during {cmd}. It may have happened anyway: check the screen before repeating it.")
    try:
      reply = json.loads(line)
    except ValueError:
      raise PhoneError(f"The phone's reply to {cmd} was cut off. It may have happened anyway: check the screen before repeating it.")
    if not reply.pop("ok", False):
      error = {"usage": Usage, "gone": NotFound}.get(reply.get("kind"), PhoneError)
      raise error(reply.get("error") or f"The phone could not {cmd}")
    return reply

  def _connect(self):
    build = self._build()
    port = self.state.get("port") or self._forwarded()
    if port and self.state.get("secret") and self._open(port, build):
      return
    self._start(build)

  @staticmethod
  def _build() -> str:
    try:
      with open(server_dex(), "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()[:12]
    except OSError:
      raise PhoneError("omarchy-android-control is missing. Install Phone first: omarchy install phone")

  def _forwarded(self):
    for line in adb(None, "forward", "--list").splitlines():
      parts = line.split()
      if len(parts) == 3 and parts[0] == self.serial and parts[2] == f"localabstract:{SOCKET}":
        return int(parts[1].removeprefix("tcp:"))
    return None

  def _proof(self, side: str, nonce: str) -> str:
    return hmac.new(self.state["secret"].encode(), f"{side}:{nonce}".encode(), hashlib.sha256).hexdigest()

  def _open(self, port: int, build: str) -> bool:
    """Connects, and trusts the far end only once it proves it holds this phone's secret, which
    a server on another phone behind a reused port, or anything squatting the socket, cannot."""
    try:
      sock = socket.create_connection(("127.0.0.1", port), timeout=2)
      sock.settimeout(30)
      self._file = sock.makefile("rwb")
      nonce = secrets.token_hex(16)
      hello = self.call("hello", nonce=nonce)
      if hello.get("build") == build and hmac.compare_digest(str(hello.get("proof")), self._proof("server", nonce)):
        self.call("auth", proof=self._proof("client", hello["nonce"]))
        if self.state.get("port") != port:
          self.state["port"] = port
          self.save()
        return True
    except (OSError, ValueError, KeyError, PhoneError):
      pass
    self._file = None
    return False

  def _start(self, build: str):
    """Pushes this build's server once, replaces any other build running, and forwards a port to it."""
    remote = f"/data/local/tmp/omarchy-android-control-{build}.dex"
    if not self._exists(remote):
      # Pushed under another name and moved into place, so a push cut short is never taken for this build.
      old = "/data/local/tmp/omarchy-android-control-" + "[0-9a-f]" * 12 + ".dex"
      adb(self.serial, "shell", f"rm -f {old} {old}.part", timeout=10)
      adb(self.serial, "push", server_dex(), remote + ".part", timeout=60)
      adb(self.serial, "shell", f"mv {remote}.part {remote}", timeout=10)
    # Stopped in a shell of its own: pkill -f would match a shell whose line also starts the server.
    # The bracket keeps it from matching itself.
    try:
      adb(self.serial, "shell", f"pkill -f '{MAIN[:-1]}[{MAIN[-1]}]'", timeout=10)
    except PhoneError:
      pass  # none was running
    # The secret goes in on stdin, never on a command line the phone's process list shows.
    self.state["secret"] = secrets.token_hex(32)
    self.save()
    adb(self.serial, "shell", f"read -r s; (printf '%s\\n' \"$s\" | CLASSPATH={remote} nohup app_process / {MAIN} {build}"
        f" >{REMOTE_LOG} 2>&1 &)", timeout=10, input=self.state["secret"] + "\n")
    port = self._forwarded() or int(adb(self.serial, "forward", "tcp:0", f"localabstract:{SOCKET}").strip())
    for _ in range(50):
      time.sleep(0.1)
      if self._open(port, build):
        return
    log = adb(self.serial, "shell", f"tail -n 3 {REMOTE_LOG}", timeout=5).strip().splitlines()
    raise PhoneError("The phone's server did not start" + (f": {log[-1]}" if log else "."))

  def _exists(self, remote: str) -> bool:
    try:
      shell(self.serial, "ls", remote, timeout=10)
      return True
    except PhoneError:
      return False
