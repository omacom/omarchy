"""Draw the LCARS surface on outputs showing Omarchy's native saver."""
import json
import os
from pathlib import Path
import selectors
import socket
import subprocess

SAVER = "org.omarchy.screensaver"
SHELL = Path(__file__).resolve().with_name("shell.qml")


def saver_surfaces():
    layers = json.loads(subprocess.check_output(["hyprctl", "-j", "layers"], timeout=3))
    return sorted(
        (name, surface["address"])
        for name, output in layers.items()
        for level in output["levels"].values() for surface in level
        if surface.get("namespace") == SAVER
    )


def stop(child):
    if child is not None and child.poll() is None:
        child.terminate()
        try:
            child.wait(timeout=3)
        except subprocess.TimeoutExpired:
            child.kill()
            child.wait()


def watch():
    runtime = Path(os.environ["XDG_RUNTIME_DIR"])
    event_socket = runtime / "hypr" / os.environ["HYPRLAND_INSTANCE_SIGNATURE"] / ".socket2.sock"
    child, surfaces = None, []
    with socket.socket(socket.AF_UNIX) as sock, selectors.DefaultSelector() as selector:
        sock.connect(str(event_socket))
        selector.register(sock, selectors.EVENT_READ)
        buffer = b""
        try:
            while True:
                current = saver_surfaces()
                if current != surfaces or (child is not None and child.poll() is not None):
                    stop(child)
                    # A replacement stock saver can cover the wall on the same
                    # output. Remap ours above the new surface as well.
                    surfaces = current
                    outputs = sorted({name for name, _address in surfaces})
                    child = None
                    if outputs:
                        env = dict(os.environ, LCARS_OUTPUTS=json.dumps(outputs))
                        child = subprocess.Popen(["/usr/bin/qs", "-p", str(SHELL)], env=env)
                # Without a saver the watcher sleeps until Hyprland reports a change.
                while selector.select(timeout=2 if surfaces else None):
                    block = sock.recv(65536)
                    if not block:
                        raise ConnectionError("Hyprland event socket closed")
                    lines = (buffer + block).split(b"\n")
                    buffer = lines.pop()
                    if any(SAVER.encode() in line or line.startswith((b"monitoradded", b"monitorremoved"))
                           for line in lines):
                        break
        finally:
            stop(child)


if __name__ == "__main__":
    watch()
