"""What crossing.py needs to talk to Hyprland: its own socket, and just enough of the Wayland wire protocol to
bind a global, send it requests and read its events."""

import json
import os
import socket
import struct

DISPLAY, REGISTRY = 1, 2


class HyprlandError(Exception):
  pass


def query(what):
  """Ask Hyprland's own socket, as hyprctl does, and give back the JSON it answers with."""
  path = os.path.join(os.environ["XDG_RUNTIME_DIR"], "hypr", os.environ["HYPRLAND_INSTANCE_SIGNATURE"], ".socket.sock")
  answer = b""
  try:
    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as sock:
      sock.settimeout(5)
      sock.connect(path)
      sock.sendall(f"j/{what}".encode())
      while block := sock.recv(65536):
        answer += block
  except OSError as error:
    raise HyprlandError(f"Hyprland is not reachable: {error}")
  try:
    return json.loads(answer)
  except ValueError:
    raise HyprlandError(f"Hyprland did not answer with JSON: {answer.decode(errors='replace').strip()[:200]}")


def string(text):
  raw = text.encode() + b"\0"
  return struct.pack("<I", len(raw)) + raw + b"\0" * (-len(raw) % 4)


class Connection:
  def __init__(self):
    self.sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    self.sock.settimeout(5)
    try:
      # An absolute WAYLAND_DISPLAY is a path of its own, which join keeps as it is.
      self.sock.connect(os.path.join(os.environ["XDG_RUNTIME_DIR"], os.environ["WAYLAND_DISPLAY"]))
    except OSError as error:
      raise HyprlandError(f"The Wayland display is not reachable: {error}")
    self.next_id = 3
    self.buffer = b""
    self.send(DISPLAY, 1, struct.pack("<I", REGISTRY))
    self.globals = {}
    self.sync()

  def new_id(self):
    self.next_id += 1
    return self.next_id - 1

  def send(self, obj, opcode, payload=b""):
    try:
      self.sock.sendall(struct.pack("<II", obj, (8 + len(payload)) << 16 | opcode) + payload)
    except OSError as error:
      raise HyprlandError(f"The Wayland display went away: {error}")

  def bind(self, interface, version):
    name, offered = self.globals[interface]
    new = self.new_id()
    self.send(REGISTRY, 0, struct.pack("<I", name) + string(interface) + struct.pack("<II", min(version, offered), new))
    return new

  def confirm(self):
    """Have Hyprland say when it has done everything asked so far, and give back what will say so."""
    callback = self.new_id()
    self.send(DISPLAY, 0, struct.pack("<I", callback))
    return callback

  def events(self):
    """Every event as it arrives, as (object, opcode, body)."""
    while True:
      while len(self.buffer) >= 8:
        obj, word = struct.unpack_from("<II", self.buffer)
        size = word >> 16
        if len(self.buffer) < size:
          break
        body, self.buffer = self.buffer[8:size], self.buffer[size:]
        if obj == DISPLAY and word & 0xFFFF == 0:
          _, code, length = struct.unpack_from("<III", body)
          raise HyprlandError(f"Hyprland refused a request: {body[12:12 + length - 1].decode(errors='replace')} (error {code})")
        yield obj, word & 0xFFFF, body
      try:
        chunk = self.sock.recv(65536)
      except OSError as error:
        raise HyprlandError(f"The Wayland display went away: {error}")
      if not chunk:
        raise HyprlandError("The Wayland display closed the connection")
      self.buffer += chunk

  def sync(self):
    """Wait until Hyprland has done everything asked so far, noting the globals it announces on the way. Any
    other event in the meantime is lost."""
    callback = self.confirm()
    for obj, opcode, body in self.events():
      if obj == REGISTRY and opcode == 0:
        name, length = struct.unpack_from("<II", body)
        version, = struct.unpack_from("<I", body, 8 + length + -length % 4)
        self.globals[body[8:8 + length - 1].decode()] = name, version
      elif obj == callback:
        return
