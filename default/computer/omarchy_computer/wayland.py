"""Just enough of the Wayland wire protocol to bind a global and send it requests."""

import array
import os
import socket
import struct

from .errors import ComputerError

DISPLAY, REGISTRY = 1, 2


def string(s: str) -> bytes:
  raw = s.encode() + b"\0"
  return struct.pack("<I", len(raw)) + raw + b"\0" * (-len(raw) % 4)


def fixed(value: float) -> bytes:
  return struct.pack("<i", round(value * 256))


class Connection:
  def __init__(self):
    runtime = os.environ.get("XDG_RUNTIME_DIR", "")
    display = os.environ.get("WAYLAND_DISPLAY", "")
    if not runtime or not display:
      raise ComputerError("No Wayland session: XDG_RUNTIME_DIR and WAYLAND_DISPLAY must be set")
    path = display if display.startswith("/") else os.path.join(runtime, display)
    self.sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    self.sock.settimeout(5)  # a compositor that stops answering fails the command rather than hanging it
    try:
      self.sock.connect(path)
    except OSError as e:
      raise ComputerError(f"Cannot reach the Wayland display at {path}: {e}")
    self.next_id = 3
    self.buffer = b""
    self.send(DISPLAY, 1, struct.pack("<I", REGISTRY))
    self.globals = {interface: (name, version) for name, interface, version in self.sync()}

  def new_id(self) -> int:
    self.next_id += 1
    return self.next_id - 1

  def send(self, obj: int, opcode: int, payload: bytes = b"", fd: int | None = None) -> None:
    message = struct.pack("<II", obj, (8 + len(payload)) << 16 | opcode) + payload
    try:
      if fd is None:
        self.sock.sendall(message)
      elif self.sock.sendmsg([message], [(socket.SOL_SOCKET, socket.SCM_RIGHTS, array.array("i", [fd]))]) != len(message):
        raise ComputerError("The Wayland display took only part of a request")
    except TimeoutError:
      raise ComputerError("The Wayland display stopped answering")
    except OSError as e:
      raise ComputerError(f"The Wayland display went away: {e}")

  def bind(self, interface: str, version: int, purpose: str) -> int:
    if interface not in self.globals:
      raise ComputerError(f"The compositor offers no {purpose} ({interface})")
    name, offered = self.globals[interface]
    new = self.new_id()
    self.send(REGISTRY, 0, struct.pack("<I", name) + string(interface) + struct.pack("<II", min(version, offered), new))
    return new

  def events(self):
    """Every event as it arrives, as (object, opcode, body). A round-trip in the meantime reads past them."""
    while True:
      while len(self.buffer) >= 8:
        obj, word = struct.unpack_from("<II", self.buffer)
        size = word >> 16
        if len(self.buffer) < size:
          break
        body, self.buffer = self.buffer[8:size], self.buffer[size:]
        if obj == DISPLAY and word & 0xFFFF == 0:
          _, code, length = struct.unpack_from("<III", body)
          message = body[12 : 12 + length - 1].decode(errors="replace")
          raise ComputerError(f"The compositor refused a request: {message} (error {code})")
        yield obj, word & 0xFFFF, body
      try:
        chunk = self.sock.recv(65536)
      except TimeoutError:
        raise ComputerError("The Wayland display stopped answering")
      if not chunk:
        raise ComputerError("The Wayland display closed the connection")
      self.buffer += chunk

  def sync(self) -> list:
    """Round-trip to the compositor, returning the registry globals announced on the way."""
    callback = self.new_id()
    self.send(DISPLAY, 0, struct.pack("<I", callback))
    announced = []
    for obj, opcode, body in self.events():
      if obj == REGISTRY and opcode == 0:
        name, length = struct.unpack_from("<II", body)
        interface = body[8 : 8 + length - 1].decode()
        version = struct.unpack_from("<I", body, 8 + length + (-length % 4))[0]
        announced.append((name, interface, version))
      elif obj == callback:
        return announced

  def close(self) -> None:
    self.sock.close()
