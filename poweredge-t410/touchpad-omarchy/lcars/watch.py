"""Draw the LCARS surface on outputs showing Omarchy's native saver."""
import json
import os
from pathlib import Path
import selectors
import socket
import subprocess

SAVER = "org.omarchy.screensaver"
SHELL = Path(__file__).resolve().with_name("shell.qml")


def saver_outputs():
    layers = json.loads(subprocess.check_output(["hyprctl", "-j", "layers"], timeout=3))
    return sorted(
        name for name, output in layers.items()
        if any(surface.get("namespace") == SAVER
               for level in output["levels"].values() for surface in level)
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
    child, outputs = None, []
    with socket.socket(socket.AF_UNIX) as sock, selectors.DefaultSelector() as selector:
        sock.connect(str(event_socket))
        selector.register(sock, selectors.EVENT_READ)
        buffer = b""
        try:
            while True:
                current = saver_outputs()
                if current != outputs or (child is not None and child.poll() is not None):
                    stop(child)
                    outputs = current
                    child = None
                    if outputs:
                        env = dict(os.environ, LCARS_OUTPUTS=json.dumps(outputs))
                        child = subprocess.Popen(["/usr/bin/qs", "-p", str(SHELL)], env=env)
                # Without a saver the watcher sleeps until Hyprland reports a change.
                while selector.select(timeout=2 if outputs else None):
                    block = sock.recv(65536)
                    if not block:
                        return
                    lines = (buffer + block).split(b"\n")
                    buffer = lines.pop()
                    if any(SAVER.encode() in line or line.startswith((b"monitoradded", b"monitorremoved"))
                           for line in lines):
                        break
        finally:
            stop(child)


if __name__ == "__main__":
    watch()
