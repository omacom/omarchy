import errno
import fcntl
import sys
import time

DRM_IOCTL_SET_MASTER = 0x641E
DRM_IOCTL_DROP_MASTER = 0x641F


def wait_for_release(cards):
  deadline = time.monotonic() + 5
  while cards:
    busy = []
    for card in cards:
      try:
        # The holder keeps the splash frame visible while this file is closed.
        with open(card, "rb", buffering=0) as device:
          fcntl.ioctl(device, DRM_IOCTL_SET_MASTER)
          fcntl.ioctl(device, DRM_IOCTL_DROP_MASTER)
      except OSError as error:
        if error.errno == errno.EBUSY:
          busy.append(card)
        else:
          print(f"cannot check DRM master of {card}: {error.strerror}", file=sys.stderr)

    if not busy:
      return
    remaining = deadline - time.monotonic()
    if remaining <= 0:
      print(f"DRM master still busy on {' '.join(busy)}; continuing boot", file=sys.stderr)
      return
    time.sleep(min(0.1, remaining))
    cards = busy


if __name__ == "__main__":
  wait_for_release(sys.stdin.read().splitlines())
