#!/usr/bin/env python3
"""Bridge MediaTek /dev/stpbt H4 char device to BlueZ via PTY + hci_uart (N_HCI / H4)."""
import fcntl
import os
import pty
import selectors
import signal
import struct
import sys
import termios
import time

N_HCI = 15
TIOCSETD = 0x5423
HCIUARTSETPROTO = 0x400455C8  # _IOW('U', 200, int)
HCI_UART_H4 = 0


def set_raw(fd):
    attrs = termios.tcgetattr(fd)
    attrs[0] = 0  # iflag
    attrs[1] = 0  # oflag
    attrs[2] = (attrs[2] & ~(termios.CSIZE | termios.PARENB)) | termios.CS8 | termios.CLOCAL | termios.CREAD
    attrs[3] = 0  # lflag
    attrs[6][termios.VMIN] = 1
    attrs[6][termios.VTIME] = 0
    termios.tcsetattr(fd, termios.TCSANOW, attrs)


def h4_packet_len(buf):
    if not buf:
        return None
    pkt_type = buf[0]
    if pkt_type == 0x01:  # HCI Command
        if len(buf) < 4:
            return None
        return 4 + buf[3]
    elif pkt_type == 0x02:  # ACL Data
        if len(buf) < 5:
            return None
        return 5 + (buf[3] | (buf[4] << 8))
    elif pkt_type == 0x03:  # SCO Data
        if len(buf) < 4:
            return None
        return 4 + buf[3]
    elif pkt_type == 0x04:  # HCI Event
        if len(buf) < 3:
            return None
        return 3 + buf[2]
    elif pkt_type == 0x05:  # ISO Data
        if len(buf) < 5:
            return None
        return 5 + ((buf[3] | (buf[4] << 8)) & 0x3FFF)
    else:
        return -1


def main():
    # Wait for /dev/stpbt
    for _ in range(50):
        if os.path.exists("/dev/stpbt"):
            break
        time.sleep(0.2)

    print("loa-bt-bridge: opening /dev/stpbt...", flush=True)
    stp_fd = os.open("/dev/stpbt", os.O_RDWR | os.O_NOCTTY)
    print("loa-bt-bridge: /dev/stpbt opened (MT6653 BT powered on)", flush=True)

    master_fd, slave_fd = pty.openpty()
    set_raw(master_fd)
    set_raw(slave_fd)

    fcntl.ioctl(slave_fd, TIOCSETD, struct.pack("i", N_HCI))
    fcntl.ioctl(slave_fd, HCIUARTSETPROTO, HCI_UART_H4)
    print("loa-bt-bridge: attached N_HCI/H4 to PTY (hci0 created)", flush=True)

    os.set_blocking(master_fd, False)
    os.set_blocking(stp_fd, False)

    sel = selectors.DefaultSelector()
    sel.register(master_fd, selectors.EVENT_READ, "pty")
    sel.register(stp_fd, selectors.EVENT_READ, "stp")

    running = True
    def stop(*_):
        nonlocal running
        running = False
    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)

    tx_buf = bytearray()

    try:
        while running:
            events = sel.select(timeout=1.0)
            for key, _ in events:
                if key.data == "pty":
                    try:
                        chunk = os.read(master_fd, 4096)
                    except BlockingIOError:
                        continue
                    if not chunk:
                        running = False
                        break
                    tx_buf.extend(chunk)
                    while tx_buf:
                        plen = h4_packet_len(tx_buf)
                        if plen is None:
                            break
                        if plen < 0:
                            # Resync on unexpected byte
                            del tx_buf[0]
                            continue
                        if len(tx_buf) < plen:
                            break
                        pkt = bytes(tx_buf[:plen])
                        del tx_buf[:plen]
                        try:
                            os.write(stp_fd, pkt)
                        except OSError as e:
                            print(f"loa-bt-bridge: write stpbt err: {e}", flush=True)
                elif key.data == "stp":
                    try:
                        pkt = os.read(stp_fd, 4096)
                    except BlockingIOError:
                        continue
                    if not pkt:
                        continue
                    view = memoryview(pkt)
                    written = 0
                    while written < len(view):
                        try:
                            n = os.write(master_fd, view[written:])
                            written += n
                        except BlockingIOError:
                            time.sleep(0.001)
    finally:
        sel.close()
        os.close(slave_fd)
        os.close(master_fd)
        os.close(stp_fd)


if __name__ == "__main__":
    main()
