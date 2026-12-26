"""The agent's browser: a Chromium of its own on the agent's workspace, spoken to over its DevTools pipe.

Hyprland starts it, so the agent workspace's launch rules place it there without taking the person's focus,
and its pipe runs through two FIFOs in a directory only this user can open. This process holds them, keeps one
session per tab so a page's numbering lives as long as the page, and relays the protocol to `omarchy agent browser`
commands over a socket in the same directory. It exits with the browser."""

import contextlib
from concurrent.futures import ThreadPoolExecutor
import errno
import fcntl
import json
import os
from queue import SimpleQueue
import re
import selectors
import secrets
import shlex
import shutil
import signal
import socket
import subprocess
import stat
import sys
import threading
import time
from pathlib import Path

from . import hypr, workspace
from .errors import ComputerError

# The browsers that can be driven, by the desktop entry that makes each the person's default.
BROWSERS = {"google-chrome.desktop": "google-chrome-stable", "chromium.desktop": "chromium", "brave-browser.desktop": "brave",
            "brave-origin.desktop": "brave-origin", "microsoft-edge.desktop": "microsoft-edge-stable"}
CLASS = "omarchy-browser"


def home() -> Path:
  base = Path(os.environ.get("XDG_RUNTIME_DIR") or f"/run/user/{os.getuid()}")
  d = base / "omarchy-browser"
  d.mkdir(mode=0o700, exist_ok=True)
  st = d.lstat()
  if not stat.S_ISDIR(st.st_mode) or st.st_uid != os.getuid():
    raise ComputerError(f"{d} is not a directory of this user's")
  os.chmod(d, 0o700)
  return d


def profile(program: str = "chromium") -> Path:
  """The agent's own profile, one for each browser: none can read the sign-ins another encrypted."""
  state = Path(os.environ.get("XDG_STATE_HOME") or Path.home() / ".local/state")
  return state / "omarchy" / ("browser" if program == "chromium" else f"browser-{program}")


def adopt(program: str) -> None:
  """Keep the sign-ins of when every browser had the one profile, which was Chromium's wherever that is installed. It is
  copied, as nothing in it says whose it is: a Chromium that is installed again finds its own as it was."""
  first = next((name for name in ("chromium", "google-chrome-stable", "brave") if shutil.which(name)), None)
  if program == first and profile().is_dir() and not profile(program).exists():
    part = profile(program).with_name(f"{profile(program).name}.part")
    if subprocess.run(["cp", "-aT", "--reflink=auto", profile(), part]).returncode:
      raise ComputerError(f"The sign-ins of the agent's browser could not be copied to {part}: is the disk full?")
    part.rename(profile(program))


def binary() -> str:
  """The person's default browser, or where it cannot be driven, as with Firefox, the first installed that can."""
  try:
    default = subprocess.run(["omarchy-cmd-default-browser"], capture_output=True, text=True, timeout=5).stdout.strip()
  except (OSError, subprocess.SubprocessError):
    default = ""
  for name in (BROWSERS.get(default), *BROWSERS.values()):
    if name and shutil.which(name):
      return name
  raise ComputerError("No Chrome, Chromium, Brave or Edge is installed for the agent's browser")


def disabled_features(program: str) -> str:
  """The File System Access pickers, joined to the features the browser's flags file disables: Chromium keeps
  only the last --disable-features, and ours comes after the file's."""
  name = "chrome" if program.startswith("google-chrome") else program
  config = Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config")
  try:
    flags = (config / f"{name}-flags.conf").read_text()
  except OSError:
    flags = ""
  configured = re.findall(r"^--disable-features=(\S+)", flags, re.MULTILINE)
  return ",".join([*configured[-1:], "FileSystemAccessLocal"])


def command(program: str, d: Path) -> list:
  """The browser's command line, with its DevTools pipe on fds 3 and 4 opened from the FIFOs in d."""
  # Without the File System Access pickers, a page asks for a file through a file field, whose chooser is held.
  args = [program, "--remote-debugging-pipe", f"--user-data-dir={profile(program)}", f"--class={CLASS}",
          f"--disable-features={disabled_features(program)}", *workspace.CHROMIUM_FLAGS, "about:blank"]
  return ["sh", "-c", 'd=$0; exec "$@" 3<"$d/in" 4>"$d/out"', str(d), *args]


def name_download(source: Path, folder: Path, guid: str, suggested: str) -> tuple[Path, int]:
  """Chromium writes the GUID; link it to the suggested name without replacing a pre-existing file."""
  name = Path(suggested).name
  if name in ("", ".", "..") or any(ord(c) < 32 for c in name):
    name = "download"
  stem, suffix = os.path.splitext(name)
  if len(os.fsencode(suffix)) > 50:
    suffix = ""
  stem = os.fsencode(stem)[:240 - len(os.fsencode(suffix))].decode("utf-8", errors="ignore") or "download"
  with contextlib.ExitStack() as stack:
    source_fd = os.open(source, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    stack.callback(os.close, source_fd)
    directory = os.open(folder, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    stack.callback(os.close, directory)
    file = os.stat(guid, dir_fd=source_fd, follow_symlinks=False)
    if not stat.S_ISREG(file.st_mode):
      raise ValueError("The browser's completed download is not a file")
    entry, entry_fd = guid, source_fd
    for i in range(1000):
      candidate = f"{stem} ({i}){suffix}" if i else f"{stem}{suffix}"
      try:
        try:
          os.link(entry, candidate, src_dir_fd=entry_fd, dst_dir_fd=directory, follow_symlinks=False)
        except OSError as error:
          if error.errno != errno.EXDEV or entry_fd == directory:
            raise
          entry = f".omarchy-download-{secrets.token_hex(16)}"
          entry_fd = directory
          staged = os.open(entry, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600, dir_fd=entry_fd)
          stack.callback(os.unlink, entry, dir_fd=entry_fd)
          with os.fdopen(staged, "wb") as output:
            original = os.open(guid, os.O_RDONLY | os.O_NOFOLLOW, dir_fd=source_fd)
            with os.fdopen(original, "rb") as downloaded:
              shutil.copyfileobj(downloaded, output)
          os.link(entry, candidate, src_dir_fd=entry_fd, dst_dir_fd=directory, follow_symlinks=False)
      except FileExistsError:
        continue
      os.unlink(guid, dir_fd=source_fd)
      return folder / candidate, file.st_size
    raise ValueError(f"Too many files named {name!r} in {folder}")


BEHIND = 256 << 20  # bytes a reader may fall behind before it is taken to have stopped reading


class Outbox:
  """Bytes waiting for a reader, taken from the front by an offset so a slow reader costs no copying."""

  def __init__(self):
    self.data, self.at = bytearray(), 0

  def __len__(self) -> int:
    return len(self.data) - self.at

  def add(self, data: bytes) -> None:
    self.data += data

  def write(self, put) -> None:
    """Hand what waits to put() until it takes no more; a few MB at a time, so the relay returns to its loop."""
    for _ in range(64):
      if not len(self):
        break
      with memoryview(self.data) as whole, whole[self.at:self.at + (1 << 20)] as part:
        self.at += put(part)
    if self.at == len(self.data):
      self.data, self.at = bytearray(), 0
    elif self.at > len(self.data) // 2:
      del self.data[:self.at]
      self.at = 0


class Relay:
  def __init__(self, to_browser: int, from_browser: int, server: socket.socket, hyprland: socket.socket | None = None):
    self.to_browser, self.from_browser, self.server = to_browser, from_browser, server
    self.sel = selectors.DefaultSelector()
    if hyprland is not None:
      self.sel.register(hyprland, selectors.EVENT_READ, "hyprland")
    self.sel.register(from_browser, selectors.EVENT_READ, "browser")
    self.sel.register(server, selectors.EVENT_READ, "accept")
    # Nothing here waits on a reader: what a command or the browser has not taken yet waits in a buffer, written
    # when it can be, so one slow command never holds up the browser or another command.
    self.clients = {}       # socket -> [unread bytes, Outbox]
    self.unsent = Outbox()  # to the browser
    self.gone = False       # the browser stopped taking what is written to it
    os.set_blocking(to_browser, False)
    self.routes = {}        # our id -> (client or None, their id, method, params)
    self.sessions = {}      # targetId -> sessionId, kept for the life of the page
    self.attaching = {}     # targetId -> [(client, their id)] waiting for its session
    self.dialogs = {}       # sessionId -> the dialog the page has open
    self.ready = set()      # sessions whose page reports to us and holds its file choosers
    self.asked = set()      # sessions whose page asked for a file since a command last looked
    self.downloads = Path(os.environ.get("XDG_DOWNLOAD_DIR") or Path.home() / "Downloads").absolute()
    self.download_client = None
    self.download_scope = None
    self.download_guid = None
    self.downloading = {}
    self.download_worker = None
    self.download_ready = SimpleQueue()
    self.looking = set()    # monitors showing the agent's workspace: file choosers are the person's then
    self.events = b""
    self.next_id = 0
    self.buffer = b""
    self.browser_pid = None  # watched by pidfd, or polled where that is not to be had
    self.exit_fd = None
    self.started = time.monotonic()

  def send_browser(self, message: dict) -> None:
    if self.gone:
      return
    self.unsent.add(json.dumps(message).encode() + b"\0")
    self.flush_browser()

  def flush_browser(self) -> None:
    try:
      self.unsent.write(lambda part: os.write(self.to_browser, part))
    except BlockingIOError:
      pass
    except OSError:
      self.gone, self.unsent = True, Outbox()  # the run loop ends, as when the browser's output closes
    waiting = self.to_browser in self.sel.get_map()
    if self.unsent and not waiting:
      self.sel.register(self.to_browser, selectors.EVENT_WRITE, "to-browser")
    elif waiting and not self.unsent:
      self.sel.unregister(self.to_browser)

  def call(self, client, their_id, method: str, params: dict, session: str | None = None) -> None:
    self.next_id += 1
    self.routes[self.next_id] = (client, their_id, method, params)
    message = {"id": self.next_id, "method": method, "params": params}
    if session:
      message["sessionId"] = session
    self.send_browser(message)

  def answer(self, client, message: dict) -> None:
    if client is None or client not in self.clients:
      return
    unsent = self.clients[client][1]
    was_waiting = bool(len(unsent))
    unsent.add(json.dumps(message).encode() + b"\n")
    if len(unsent) > BEHIND:
      self.drop(client)  # a command this far behind has stopped reading
    elif not was_waiting:
      self.flush_client(client)

  def flush_client(self, client) -> None:
    unsent = self.clients[client][1]
    try:
      unsent.write(client.send)
    except BlockingIOError:
      pass
    except OSError:
      self.drop(client)
      return
    self.sel.modify(client, selectors.EVENT_READ | (selectors.EVENT_WRITE if len(unsent) else 0), "client")

  def drop(self, client) -> None:
    self.clients.pop(client, None)
    if client is self.download_client:
      self.download_client = self.download_scope = None
      self.download_directory(None, None, self.downloads)
    try:
      self.sel.unregister(client)
    except (KeyError, ValueError):
      pass
    client.close()

  def download_directory(self, client, their_id, path: Path, unique: bool = False) -> None:
    # Terminal events still name in-flight GUIDs after restoring the default download directory.
    self.call(client, their_id, "Browser.setDownloadBehavior", {
      "behavior": "allowAndName" if unique else "allow", "downloadPath": str(path), "eventsEnabled": True,
    })

  def download_event(self, message: dict) -> bool:
    method, data = message["method"], message.get("params") or {}
    guid = data.get("guid", "")
    if method == "Browser.downloadWillBegin" and self.download_scope is not None:
      if re.fullmatch(r"[0-9a-f-]{36}", guid):
        source, folder, frame = self.download_scope
        selected = data.get("frameId") == frame and self.download_guid is None
        if selected:
          self.download_guid = guid
          data["omarchySelected"] = True
        self.downloading[guid] = source, folder if selected else source, data.get("suggestedFilename") or "download", selected
    elif method == "Browser.downloadProgress" and data.get("state") in ("completed", "canceled"):
      pending = self.downloading.pop(guid, None)
      if pending:
        source, folder, suggested, selected = pending
        if data.get("filePath") and Path(data["filePath"]) != source / guid:
          return False  # a download the browser started before this command set its directory
        data["omarchySelected"] = selected
        if data.get("state") == "canceled":
          return False
        if self.download_worker is None:
          self.download_reader, self.download_writer = socket.socketpair()
          self.download_reader.setblocking(False)
          self.download_writer.setblocking(False)
          self.sel.register(self.download_reader, selectors.EVENT_READ, "download")
          self.download_worker = ThreadPoolExecutor(max_workers=1, thread_name_prefix="browser-download")
        self.download_worker.submit(self.finish_download, message, source, folder, guid, suggested)
        return True
    return False

  def finish_download(self, message: dict, source: Path, folder: Path, guid: str, suggested: str) -> None:
    # A copy to a slow mount must not stop the relay from reading the browser or Hyprland.
    data = message["params"]
    try:
      path, size = name_download(source, folder, guid, suggested)
    except (OSError, ValueError) as error:
      data["omarchyDownloadError"] = str(error)
    else:
      data.update(filePath=str(path), receivedBytes=size)
    self.download_ready.put(message)
    with contextlib.suppress(OSError):
      self.download_writer.send(b"\0")  # a full buffer already signals that the queue needs draining

  def broadcast(self, message: dict) -> None:
    for client in list(self.clients):
      self.answer(client, message)

  def from_client(self, client, message: dict) -> None:
    owner = self.download_client
    if owner is not None and owner is not client:
      try:
        disconnected = not owner.recv(1, socket.MSG_PEEK)
      except BlockingIOError:
        disconnected = False
      except OSError:
        disconnected = True
      if disconnected:
        self.drop(owner)
    their_id, method, params = message.get("id"), message.get("method", ""), message.get("params") or {}
    if method == "omarchy.session":
      # One session per tab, shared by every command, so what the agent's script keeps on the page outlives
      # the command that put it there.
      target = params.get("targetId")
      if target in self.sessions:
        self.answer(client, {"id": their_id, "result": {"sessionId": self.sessions[target]}})
      elif target in self.attaching:
        self.attaching[target].append((client, their_id))
      else:
        self.attaching[target] = [(client, their_id)]
        self.call(None, None, "Target.attachToTarget", {"targetId": target, "flatten": True})
      return
    if method == "omarchy.asked":
      session = params.get("sessionId")
      self.answer(client, {"id": their_id, "result": {"asked": session in self.asked}})
      self.asked.discard(session)
      return
    if method == "omarchy.dialog":
      self.answer(client, {"id": their_id, "result": {"dialog": self.dialogs.get(params.get("sessionId"))}})
      return
    if method == "omarchy.downloadDirectory":
      folder, frame = params.get("folder"), params.get("frame")
      try:
        if self.download_client is not None and self.download_client is not client:
          raise ValueError("Another command is downloading a file")
        if not isinstance(frame, str) or not frame or len(frame) > 128:
          raise ValueError("The download command needs its tab's frame")
        if folder is not None and (not isinstance(folder, str) or not folder or folder in (".", "..")
                                   or "/" in folder or "\\" in folder or any(ord(c) < 32 for c in folder)):
          raise ValueError("Give one folder name inside Downloads")
        base = self.downloads.resolve()
        dest = base / folder if folder is not None else base
        if dest.is_symlink():
          raise ValueError("Choose a Downloads folder that is a directory")
        dest.mkdir(mode=0o700, parents=True, exist_ok=True)
      except (OSError, RuntimeError, ValueError) as e:
        self.answer(client, {"id": their_id, "error": {"message": str(e)}})
        return
      self.download_client, self.download_scope = client, (base, dest, frame)
      self.download_guid = None
      self.download_directory(client, their_id, base, unique=True)
      return
    if method == "omarchy.releaseDownloadDirectory":
      if client is self.download_client:
        self.download_client = self.download_scope = None
        self.download_directory(client, their_id, self.downloads)
      else:
        self.answer(client, {"id": their_id, "result": {}})
      return
    if len(self.unsent) > BEHIND:
      self.answer(client, {"id": their_id, "error": {"message": "The agent's browser has stopped taking commands"}})
      return
    self.call(client, their_id, method, params, message.get("sessionId"))

  def from_browser_message(self, message: dict) -> None:
    if "id" in message:
      client, their_id, method, params = self.routes.pop(message["id"], (None, None, "", {}))
      if method == "SystemInfo.getProcessInfo" and client is None:
        # The browser's own process: its helpers keep the pipe open after it exits, so its end is watched.
        pid = next((p["id"] for p in message.get("result", {}).get("processInfo", []) if p.get("type") == "browser"), None)
        self.browser_pid = pid or -1
        if pid:
          try:
            self.exit_fd = os.pidfd_open(pid)
            self.sel.register(self.exit_fd, selectors.EVENT_READ, "exit")
          except (OSError, AttributeError):
            self.exit_fd = None
          if not _alive(pid):
            self.gone = True
        return
      if method == "Target.attachToTarget":
        if "result" in message:
          self.attached(params["targetId"], message["result"]["sessionId"])
        else:
          for c, i in self.attaching.pop(params["targetId"], []):
            self.answer(c, {"id": i, "error": message.get("error")})
        return
      if client is not None:
        message["id"] = their_id
        self.answer(client, message)
      return
    method, params = message.get("method"), message.get("params") or {}
    if method in ("Browser.downloadWillBegin", "Browser.downloadProgress") and self.download_event(message):
      return  # deliver completion after the file has its final name
    if method == "Target.attachedToTarget" and params.get("targetInfo", {}).get("type") == "page":
      self.attached(params["targetInfo"]["targetId"], params["sessionId"], params.get("waitingForDebugger"))
    elif method == "Target.attachedToTarget" and params.get("waitingForDebugger"):
      self.call(None, None, "Runtime.runIfWaitingForDebugger", {}, params["sessionId"])  # nothing else is left paused
    elif method == "Target.detachedFromTarget":
      for target, session in list(self.sessions.items()):
        if session == params.get("sessionId"):
          del self.sessions[target]
      self.dialogs.pop(params.get("sessionId"), None)
      self.asked.discard(params.get("sessionId"))
      self.ready.discard(params.get("sessionId"))
    elif method == "Page.fileChooserOpened":
      self.asked.add(message.get("sessionId"))
    elif method == "Page.javascriptDialogOpening":
      self.dialogs[message.get("sessionId")] = {k: params.get(k) for k in ("type", "message", "defaultPrompt")}
    elif method == "Page.javascriptDialogClosed":
      self.dialogs.pop(message.get("sessionId"), None)
    self.broadcast(message)

  def attached(self, target: str, session: str, waiting: bool = False) -> None:
    self.sessions.setdefault(target, session)
    if session not in self.ready:
      self.ready.add(session)
      self.call(None, None, "Page.enable", {}, session)
      # A file chooser is the desktop portal's window, not the browser's, and would open on the person's
      # screen: the page's ask is held and reported instead.
      self.call(None, None, "Page.setInterceptFileChooserDialog", {"enabled": not self.looking}, session)
      # Some seconds into a hidden workspace the browser takes its window for covered, and from then on drops every
      # click and key while answering that they went through. A page held to have focus stays awake.
      self.call(None, None, "Emulation.setFocusEmulationEnabled", {"enabled": True}, session)
    if waiting:
      self.call(None, None, "Runtime.runIfWaitingForDebugger", {}, session)
    for c, i in self.attaching.pop(target, []):
      self.answer(c, {"id": i, "result": {"sessionId": self.sessions[target]}})

  def intercept(self, held: bool) -> None:
    for session in self.ready:
      self.call(None, None, "Page.setInterceptFileChooserDialog", {"enabled": held}, session)

  def from_hyprland(self, line: str) -> None:
    """While the person has the agent's workspace open, a page's file chooser opens for them to choose in."""
    event, _, data = line.partition(">>")
    before = bool(self.looking)
    if event == "activespecial":
      name, _, monitor = data.rpartition(",")
      (self.looking.add if name == hypr.AGENT_WORKSPACE else self.looking.discard)(monitor)
    elif event == "monitorremoved":  # a monitor unplugged while showing the workspace says nothing else
      self.looking.discard(data)
    if bool(self.looking) != before:
      self.intercept(not self.looking)

  def run(self) -> None:
    self.call(None, None, "SystemInfo.getProcessInfo", {})
    # Every new page, a popup included, is held until it holds its file choosers, so none opens one first.
    self.call(None, None, "Target.setAutoAttach", {"autoAttach": True, "waitForDebuggerOnStart": True, "flatten": True,
                                                   "filter": [{"type": "page"}]})
    # Downloads go straight to the Downloads folder, so no save dialog opens on the person's screen.
    self.download_directory(None, None, self.downloads)
    # The clipboard is the person's: no page reads it, or writes it on the strength of a press the agent made.
    for name in ("clipboard-read", "clipboard-write"):
      self.call(None, None, "Browser.setPermission", {"permission": {"name": name}, "setting": "denied"})
    try:
      while not self.gone:
        if self.browser_pid is None:
          remaining = 60 - (time.monotonic() - self.started)
          if remaining <= 0:
            return
          timeout = remaining
        elif self.exit_fd is not None or self.browser_pid <= 0:
          timeout = None  # event-driven: pidfd or pipe EOF wakes select() with no periodic polling
        else:
          timeout = 1  # fallback only when pidfd_open is unavailable
        ready = self.sel.select(timeout=timeout)
        # Not answering at all: a first start on a fresh machine takes over ten seconds, so this allows a minute.
        if self.browser_pid is None and time.monotonic() - self.started > 60:
          return
        if self.exit_fd is None and self.browser_pid and self.browser_pid > 0 and not _alive(self.browser_pid):
          return
        for key, mask in ready:
          if key.data == "to-browser":
            self.flush_browser()
          elif key.data == "download":
            self.download_reader.recv(1 << 16)
            while not self.download_ready.empty():
              self.broadcast(self.download_ready.get())
          elif key.data == "accept":
            client, _ = self.server.accept()
            client.setblocking(False)
            self.clients[client] = [b"", Outbox()]
            self.sel.register(client, selectors.EVENT_READ, "client")
          elif key.data == "exit":
            return  # the browser is gone
          elif key.data == "hyprland":
            try:
              chunk = key.fileobj.recv(1 << 16)
            except OSError:
              chunk = b""
            if not chunk:
              # Without Hyprland's events there is no telling when the person stops looking: choosers are held.
              self.sel.unregister(key.fileobj)
              key.fileobj.close()
              if self.looking:
                self.looking.clear()
                self.intercept(True)
              continue
            self.events += chunk
            while b"\n" in self.events:
              line, self.events = self.events.split(b"\n", 1)
              self.from_hyprland(line.decode(errors="replace"))
          elif key.data == "browser":
            chunk = os.read(self.from_browser, 1 << 20)
            if not chunk:
              return  # the browser is gone
            *messages, self.buffer = (self.buffer + chunk).split(b"\0")
            for raw in messages:
              try:
                self.from_browser_message(json.loads(raw))
              except (ValueError, KeyError):
                continue
          else:
            client = key.fileobj
            if mask & selectors.EVENT_WRITE and client in self.clients:
              self.flush_client(client)
            if not mask & selectors.EVENT_READ or client not in self.clients:
              continue
            try:
              chunk = client.recv(1 << 20)
            except BlockingIOError:
              continue
            except OSError:
              chunk = b""
            if not chunk:
              self.drop(client)
              continue
            *lines, rest = (self.clients[client][0] + chunk).split(b"\n")
            self.clients[client][0] = rest
            for line in lines:
              if client not in self.clients:
                break
              try:
                self.from_client(client, json.loads(line))
              except (ValueError, AttributeError):
                continue
    finally:
      if self.download_worker is not None:
        self.download_worker.shutdown(wait=False)
        self.sel.unregister(self.download_reader)
        self.download_reader.close()
        self.download_writer.close()
      if self.exit_fd is not None:
        with contextlib.suppress(KeyError, ValueError):
          self.sel.unregister(self.exit_fd)
        with contextlib.suppress(OSError):
          os.close(self.exit_fd)
        self.exit_fd = None


def _hyprland_events() -> socket.socket | None:
  signature = os.environ.get("HYPRLAND_INSTANCE_SIGNATURE")
  if not signature:
    return None
  events = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
  try:
    events.connect(str(Path(os.environ.get("XDG_RUNTIME_DIR", "/tmp")) / "hypr" / signature / ".socket2.sock"))
  except OSError:
    events.close()
    return None
  return events


def _alive(pid: int) -> bool:
  try:
    os.kill(pid, 0)
  except ProcessLookupError:
    return False
  except PermissionError:
    return True
  try:
    return Path(f"/proc/{pid}/stat").read_text().split(") ")[-1][:1] != "Z"
  except OSError:
    return False


def orphans() -> list:
  """Browsers of the agent's profiles still running with no helper, which no command could reach. A new
  browser on the same profile would only hand its launch to one of them."""
  wanted = {f"--user-data-dir={profile(program)}".encode() for program in BROWSERS.values()}
  found = []
  for entry in os.scandir("/proc"):
    if not entry.name.isdigit():
      continue
    try:
      if entry.stat().st_uid != os.getuid():
        continue
      argv = Path(entry.path, "cmdline").read_bytes().split(b"\0")
    except OSError:
      continue
    if wanted.intersection(argv) and b"--remote-debugging-pipe" in argv and not any(a.startswith(b"--type=") for a in argv):
      found.append(int(entry.name))
  return found


def end_orphans(timeout: float = 5.0) -> None:
  pids = orphans()
  for pid in pids:
    with contextlib.suppress(OSError):
      os.kill(pid, signal.SIGTERM)
  deadline = time.monotonic() + timeout
  while pids and time.monotonic() < deadline:
    pids = [p for p in pids if _alive(p)]
    time.sleep(0.1)
  for pid in pids:
    with contextlib.suppress(OSError):
      os.kill(pid, signal.SIGKILL)


def _open_reading(path: Path, timeout: float) -> int:
  """Open a FIFO for reading, waiting for the browser to open its end, or give up at the timeout."""
  opened = []
  opener = threading.Thread(target=lambda: opened.append(os.open(path, os.O_RDONLY)), daemon=True)
  opener.start()
  opener.join(timeout)
  if not opened:
    os.close(os.open(path, os.O_WRONLY | os.O_NONBLOCK))  # lets the waiting open finish, so nothing hangs
    opener.join(1)
    for fd in opened:
      os.close(fd)
    raise ComputerError(f"The browser did not start within {timeout:g}s")
  return opened[0]


def serve(timeout: float = 30.0) -> None:
  d = home()
  lock = open(d / "lock", "a")
  try:
    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
  except BlockingIOError:
    return  # another one already serves this user's browser
  for name in ("in", "out", "socket", "tabs.json"):  # tab numbers start again with the browser
    (d / name).unlink(missing_ok=True)
  os.mkfifo(d / "in", 0o600)
  os.mkfifo(d / "out", 0o600)
  end_orphans()
  # Omarchy's browser policy restores the last session; the agent's browser starts with one empty tab.
  program = binary()
  adopt(program)
  shutil.rmtree(profile(program) / "Default" / "Sessions", ignore_errors=True)
  argv = command(program, d)
  hypr.dispatch(workspace.exec_lua(argv, True), "exec", f"[workspace {hypr.AGENT_WORKSPACE} silent] {shlex.join(argv)}")
  to_browser = os.open(d / "in", os.O_RDWR)  # held, so the browser never reads an end to its commands
  try:
    from_browser = _open_reading(d / "out", timeout)
  except ComputerError:
    for name in ("in", "out"):
      (d / name).unlink(missing_ok=True)
    raise
  server = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
  umask = os.umask(0o177)
  try:
    server.bind(str(d / "socket"))
  finally:
    os.umask(umask)
  server.listen(16)
  try:
    events = _hyprland_events()
    relay = Relay(to_browser, from_browser, server, events)
    with contextlib.suppress(ComputerError):
      if events is not None:  # only what Hyprland can later say has ended
        relay.looking = {m["name"] for m in hypr.monitors() if (m.get("specialWorkspace") or {}).get("name") == hypr.AGENT_WORKSPACE}
    relay.run()
  finally:
    for name in ("socket", "in", "out"):
      (d / name).unlink(missing_ok=True)


if __name__ == "__main__":
  try:
    serve()
  except ComputerError as e:
    print(str(e), file=sys.stderr)
    sys.exit(1)
