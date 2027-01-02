#!/usr/bin/python3
"""Connect only the dedicated virtual output to the paired display."""
import asyncio
import contextlib
import os
from pathlib import Path
import ssl
import struct

BASE = Path("/usr/local/lib/touchpad-omarchy")
PAIR = Path("/etc/touchpad-omarchy")
ADDRESSES = tuple(dict.fromkeys(filter(None, (
    os.environ["TABLET_ADDRESS"], os.environ.get("TABLET_TAILNET_ADDRESS"),
))))


async def copy_stream(reader, writer):
    while data := await reader.read(65536):
        writer.write(data)
        await writer.drain()


async def session(context, address):
    remote, target = await asyncio.wait_for(asyncio.open_connection(
        address, 49754, ssl=context, server_hostname="touchpad-receiver"
    ), timeout=5)
    process = None
    local = None
    listener = None
    tasks = []
    try:
        # A closed tablet app also closes the tunnel. Wait for its greeting
        # before allocating an encoder. Forward that greeting exactly once.
        header = await asyncio.wait_for(remote.readexactly(4), 5)
        size, = struct.unpack(">I", header)
        if not 0 < size < 32768:
            raise ValueError("invalid OpenDisplay greeting size")
        hello = await asyncio.wait_for(remote.readexactly(size), 5)
        accepted = asyncio.get_running_loop().create_future()

        def on_connect(reader, writer):
            if accepted.done():
                writer.close()
            else:
                accepted.set_result((reader, writer))

        listener = await asyncio.start_server(on_connect, "127.0.0.1", 0)
        port = listener.sockets[0].getsockname()[1]
        process = await asyncio.create_subprocess_exec(
            BASE / "od-sender", "run", "--backend", "adopt", "--output", "Virtual-1",
            "--to", f"127.0.0.1:{port}", "--no-reconnect", "--max-fps", "20",
            "--bitrate-mbps", "3", "--threads", "2", "--encoder", "x264",
            "--cursor", "off",
        )
        source, local = await asyncio.wait_for(accepted, 8)
        listener.close()
        local.write(header + hello)
        await local.drain()
        tasks = [asyncio.create_task(copy_stream(source, target)),
                 asyncio.create_task(copy_stream(remote, local))]
        done, _ = await asyncio.wait(tasks, return_when=asyncio.FIRST_COMPLETED)
        for task in done:
            task.result()
    finally:
        for task in tasks:
            task.cancel()
        await asyncio.gather(*tasks, return_exceptions=True)
        if local:
            local.close()
        if listener:
            listener.close()
        target.close()
        if process is not None and process.returncode is None:
            try:
                await asyncio.wait_for(process.wait(), 2)
            except TimeoutError:
                with contextlib.suppress(ProcessLookupError):
                    process.kill()
                await process.wait()


async def main():
    context = ssl.create_default_context(cafile=PAIR / "touchpad-receiver.pem")
    context.minimum_version = ssl.TLSVersion.TLSv1_2
    context.load_cert_chain(PAIR / "touchpad-sender.pem", PAIR / "touchpad-sender.key")
    errors = {}
    while True:
        for address in ADDRESSES:
            try:
                await session(context, address)
                errors.pop(address, None)
                break
            except (OSError, EOFError, TimeoutError, ValueError) as error:
                status = type(error).__name__
                if status != errors.get(address):
                    print(f"Waiting for paired display at {address} ({status})", flush=True)
                errors[address] = status
        await asyncio.sleep(8)


if __name__ == "__main__":
    asyncio.run(main())
