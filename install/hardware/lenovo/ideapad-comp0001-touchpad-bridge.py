#!/usr/bin/env python3
r"""
Userspace HID-over-I2C to /dev/uhid fallback bridge for Lenovo IdeaPad Slim 5
14IAH8 (83BF) when the BIOS/EC falls back to ACPI COMP0001:00 (0x2c) instead of
ELAN06FA:00 (0x15).

Only activates when:
  1. No touchpad input device (ID_INPUT_TOUCHPAD=1) is already present.
  2. ACPI device COMP0001:00 (\_SB_.PC00.I2C0.TPAD, status 15) is present and
     unbound on i2c_designware.0.
  3. The exact /dev/i2c-N character device for that DesignWare adapter exists
     and responds at 0x15 with a valid ELAN (0x04f3) HID descriptor.
"""

import ctypes
import fcntl
import glob
import os
import re
import select
import signal
import stat
import struct
import subprocess
import sys
import time

ELAN_ADDR = 0x15
ELAN_HID_DESC_REG = 0x0001
ELAN_VENDOR_ID = 0x04F3

ACPI_COMP_NAME = "COMP0001:00"
ACPI_COMP_HID = "COMP0001"
ACPI_COMP_PATH = r"\_SB_.PC00.I2C0.TPAD"
EXPECTED_ADAPTER = "i2c_designware.0"

I2C_RDWR = 0x0707
I2C_M_RD = 0x0001

UHID_EVENT_SIZE = 4380
UHID_DATA_MAX = 4096
UHID_DESTROY = 1
UHID_GET_REPORT = 9
UHID_GET_REPORT_REPLY = 10
UHID_CREATE2 = 11
UHID_INPUT2 = 12
UHID_SET_REPORT = 13
UHID_SET_REPORT_REPLY = 14

UHID_FEATURE_REPORT = 0
UHID_OUTPUT_REPORT = 1
UHID_INPUT_REPORT = 2
BUS_I2C = 0x18

CMD_RESET = 0x01
CMD_GET_REPORT = 0x02
CMD_SET_REPORT = 0x03
CMD_SET_POWER = 0x08
PWR_ON = 0x00


class I2cMsg(ctypes.Structure):
    _fields_ = [
        ("addr", ctypes.c_uint16),
        ("flags", ctypes.c_uint16),
        ("len", ctypes.c_uint16),
        ("buf", ctypes.POINTER(ctypes.c_uint8)),
    ]


class I2cRdwrData(ctypes.Structure):
    _fields_ = [
        ("msgs", ctypes.POINTER(I2cMsg)),
        ("nmsgs", ctypes.c_uint32),
    ]


def _read_text(path):
    try:
        with open(path, "r", encoding="utf-8") as f:
            return f.read().strip()
    except OSError:
        return ""


def i2c_xfer(fd, msgs_spec):
    n = len(msgs_spec)
    msgs = (I2cMsg * n)()
    bufs = []
    for i, (addr, flags, data_or_len) in enumerate(msgs_spec):
        if flags & I2C_M_RD:
            buf = (ctypes.c_uint8 * data_or_len)()
            length = data_or_len
        else:
            raw = bytes(data_or_len)
            buf = (ctypes.c_uint8 * len(raw))(*raw)
            length = len(raw)
        bufs.append(buf)
        msgs[i].addr = addr
        msgs[i].flags = flags
        msgs[i].len = length
        msgs[i].buf = buf
    rdwr = I2cRdwrData(msgs=msgs, nmsgs=n)
    fcntl.ioctl(fd, I2C_RDWR, rdwr)
    return [bytes(bufs[i]) for i, (_, flags, _) in enumerate(msgs_spec) if flags & I2C_M_RD]


def i2c_write(fd, addr, data):
    i2c_xfer(fd, [(addr, 0, data)])


def i2c_read(fd, addr, length):
    return i2c_xfer(fd, [(addr, I2C_M_RD, length)])[0]


def i2c_write_read(fd, addr, wdata, rlen):
    return i2c_xfer(fd, [(addr, 0, wdata), (addr, I2C_M_RD, rlen)])[0]


def has_touchpad(input_class_path):
    for dev in sorted(glob.glob(os.path.join(input_class_path, "event*"))):
        res = subprocess.run(
            ["udevadm", "info", "--query=property", dev],
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            text=True,
        )
        if "ID_INPUT_TOUCHPAD=1" in res.stdout.splitlines():
            return True
    return False


def resolve_comp0001_i2c_dev(sysfs_root="/sys", dev_root="/dev"):
    acpi_dir = os.path.join(sysfs_root, "bus", "acpi", "devices", ACPI_COMP_NAME)
    if not os.path.isdir(acpi_dir):
        return None
    if _read_text(os.path.join(acpi_dir, "hid")) != ACPI_COMP_HID:
        return None
    if _read_text(os.path.join(acpi_dir, "status")) != "15":
        return None
    if _read_text(os.path.join(acpi_dir, "path")) != ACPI_COMP_PATH:
        return None

    client_link = os.path.join(sysfs_root, "bus", "i2c", "devices", f"i2c-{ACPI_COMP_NAME}")
    if not os.path.exists(client_link):
        return None
    if os.path.exists(os.path.join(client_link, "driver")):
        return None

    real_client = os.path.realpath(client_link)
    bus_dir = os.path.dirname(real_client)
    bus_name = os.path.basename(bus_dir)
    adapter_name = os.path.basename(os.path.dirname(bus_dir))

    if adapter_name != EXPECTED_ADAPTER:
        return None
    if not re.fullmatch(r"i2c-\d+", bus_name):
        return None

    dev_path = os.path.join(dev_root, bus_name)
    try:
        st = os.stat(dev_path)
    except OSError:
        return None
    if dev_root == "/dev" and not stat.S_ISCHR(st.st_mode):
        return None

    return dev_path


def build_report_cmd(cmd_reg, opcode, rtype, rnum):
    i2c_rtype = {UHID_INPUT_REPORT: 1, UHID_OUTPUT_REPORT: 2, UHID_FEATURE_REPORT: 3}.get(rtype, 3)
    buf = bytearray(struct.pack("<H", cmd_reg))
    if rnum < 15:
        buf.append((i2c_rtype << 4) | rnum)
        buf.append(opcode)
    else:
        buf.append((i2c_rtype << 4) | 0x0F)
        buf.append(opcode)
        buf.append(rnum)
    return buf


def pad_event(ev_bytes):
    return ev_bytes + b"\x00" * (UHID_EVENT_SIZE - len(ev_bytes))


def main():
    sysfs_root = os.environ.get("OMARCHY_SYSFS_ROOT", "/sys")
    dev_root = os.environ.get("OMARCHY_DEV_ROOT", "/dev")
    input_class_path = os.environ.get(
        "OMARCHY_INPUT_CLASS_PATH",
        os.path.join(sysfs_root, "class", "input"),
    )

    if has_touchpad(input_class_path):
        return 0

    i2c_path = resolve_comp0001_i2c_dev(sysfs_root, dev_root)
    if i2c_path is None:
        return 0

    try:
        i2c_fd = os.open(i2c_path, os.O_RDWR)
    except OSError as exc:
        print(f"ideapad-comp0001-touchpad-bridge: cannot open {i2c_path}: {exc}", file=sys.stderr)
        return 0

    try:
        raw_desc = i2c_write_read(i2c_fd, ELAN_ADDR, struct.pack("<H", ELAN_HID_DESC_REG), 30)
    except OSError as exc:
        print(f"ideapad-comp0001-touchpad-bridge: HID descriptor read failed on {i2c_path}: {exc}", file=sys.stderr)
        os.close(i2c_fd)
        return 0

    (
        w_len, bcd, w_rdesc_len, w_rdesc_reg, _w_in_reg, w_max_in,
        _w_out_reg, _w_max_out, w_cmd_reg, w_data_reg, vid, pid, ver, _res
    ) = struct.unpack("<HHHHHHHHHHHHHI", raw_desc)

    if w_len != 30 or bcd != 0x0100 or vid != ELAN_VENDOR_ID or not (0 < w_rdesc_len <= UHID_DATA_MAX) or not (2 < w_max_in <= UHID_DATA_MAX):
        os.close(i2c_fd)
        return 0

    try:
        i2c_write(i2c_fd, ELAN_ADDR, struct.pack("<HBB", w_cmd_reg, PWR_ON, CMD_SET_POWER))
        time.sleep(0.02)
        i2c_write(i2c_fd, ELAN_ADDR, struct.pack("<HBB", w_cmd_reg, 0x00, CMD_RESET))
        time.sleep(0.05)
        try:
            i2c_read(i2c_fd, ELAN_ADDR, w_max_in)
        except OSError:
            pass
        rdesc = i2c_write_read(i2c_fd, ELAN_ADDR, struct.pack("<H", w_rdesc_reg), w_rdesc_len)
    except OSError as exc:
        print(f"ideapad-comp0001-touchpad-bridge: init failed on {i2c_path}: {exc}", file=sys.stderr)
        os.close(i2c_fd)
        return 0

    uhid_path = os.path.join(dev_root, "uhid")
    try:
        uhid_fd = os.open(uhid_path, os.O_RDWR | os.O_NONBLOCK)
    except OSError as exc:
        print(f"ideapad-comp0001-touchpad-bridge: cannot open {uhid_path}: {exc}", file=sys.stderr)
        os.close(i2c_fd)
        return 0

    name = f"ELAN06FA:00 {vid:04X}:{pid:04X} Touchpad".encode()[:127]
    phys = f"{i2c_path}/0x{ELAN_ADDR:02x}".encode()[:63]
    create_hdr = struct.pack(
        "<I128s64s64sHHIIII",
        UHID_CREATE2, name, phys, b"", w_rdesc_len, BUS_I2C, vid, pid, ver, 0
    )
    os.write(uhid_fd, pad_event(create_hdr + rdesc))

    running = True

    def stop(_sig, _frame):
        nonlocal running
        running = False

    signal.signal(signal.SIGINT, stop)
    signal.signal(signal.SIGTERM, stop)

    poller = select.poll()
    poller.register(uhid_fd, select.POLLIN)
    last_active = 0.0
    err_streak = 0

    try:
        while running:
            timeout_ms = 4 if (time.monotonic() - last_active) < 0.3 else 15
            for _fd, _ev in poller.poll(timeout_ms):
                while True:
                    try:
                        ev = os.read(uhid_fd, UHID_EVENT_SIZE)
                    except BlockingIOError:
                        break
                    if len(ev) < 4:
                        break
                    ev_type = struct.unpack_from("<I", ev, 0)[0]
                    if ev_type == UHID_GET_REPORT:
                        req_id, rnum, rtype = struct.unpack_from("<IBB", ev, 4)
                        cmd = build_report_cmd(w_cmd_reg, CMD_GET_REPORT, rtype, rnum)
                        cmd += struct.pack("<H", w_data_reg)
                        try:
                            rbuf = i2c_write_read(i2c_fd, ELAN_ADDR, cmd, 512)
                            plen = struct.unpack_from("<H", rbuf, 0)[0]
                            data = rbuf[2:plen] if 2 <= plen <= len(rbuf) else b""
                            err = 0 if data or plen == 2 else 5
                        except OSError as exc:
                            data = b""
                            err = exc.errno or 5
                        reply = struct.pack("<IIHH", UHID_GET_REPORT_REPLY, req_id, err, len(data)) + data
                        os.write(uhid_fd, pad_event(reply))
                    elif ev_type == UHID_SET_REPORT:
                        req_id, rnum, rtype, dsize = struct.unpack_from("<IBBH", ev, 4)
                        dsize = min(dsize, UHID_DATA_MAX)
                        data = ev[12:12 + dsize]
                        cmd = build_report_cmd(w_cmd_reg, CMD_SET_REPORT, rtype, rnum)
                        cmd += struct.pack("<HH", w_data_reg, 2 + dsize) + data
                        try:
                            i2c_write(i2c_fd, ELAN_ADDR, cmd)
                            err = 0
                        except OSError as exc:
                            err = exc.errno or 5
                        reply = struct.pack("<IIH", UHID_SET_REPORT_REPLY, req_id, err)
                        os.write(uhid_fd, pad_event(reply))

            try:
                inbuf = i2c_read(i2c_fd, ELAN_ADDR, w_max_in)
                err_streak = 0
            except OSError:
                err_streak += 1
                if err_streak == 5 or err_streak % 50 == 0:
                    try:
                        i2c_write(i2c_fd, ELAN_ADDR, struct.pack("<HBB", w_cmd_reg, PWR_ON, CMD_SET_POWER))
                    except OSError:
                        pass
                time.sleep(0.02)
                continue

            plen = struct.unpack_from("<H", inbuf, 0)[0]
            if 2 < plen <= w_max_in:
                payload = inbuf[2:plen]
                os.write(uhid_fd, pad_event(struct.pack("<IH", UHID_INPUT2, len(payload)) + payload))
                last_active = time.monotonic()
    finally:
        try:
            os.write(uhid_fd, pad_event(struct.pack("<I", UHID_DESTROY)))
        except OSError:
            pass
        os.close(uhid_fd)
        os.close(i2c_fd)

    return 0


if __name__ == "__main__":
    sys.exit(main())
