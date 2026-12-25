"""Exercise the same unprivileged staging path used by both installers."""
import subprocess
import tarfile
import io
import os
import tempfile
import unittest
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def source_archive(path, prefix, files):
    with tarfile.open(path, 'w:gz') as archive:
        for name, data in files.items():
            info = tarfile.TarInfo((prefix + '/' if prefix else '') + name)
            info.size = len(data)
            info.mode = 0o755 if name == 'Makefile' else 0o644
            archive.addfile(info, io.BytesIO(data))



class NoticeStaging(unittest.TestCase):
    def test_base_and_tailnet(self):
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            sender, keyboard, out = (work / name for name in ('sender', 'keyboard', 'notices'))
            for folder, names in [(sender, ['LICENSE', 'THIRD-PARTY-LICENSES.txt']),
                                  (keyboard, ['COPYING', 'COPYING_WESTON', 'LICENSE'])]:
                folder.mkdir()
                for name in names:
                    (folder / name).write_text(folder.name + name)
            archive = work / 'install.zip'
            args = [ROOT / 'stage-notices', 'base', out, archive, sender, keyboard]
            with zipfile.ZipFile(archive, 'w') as z:
                z.writestr('OpenDisplay-webOS-0.1.4/LICENSE', 'receiver license')
            self.assertNotEqual(subprocess.run(args, capture_output=True).returncode, 0)
            with zipfile.ZipFile(archive, 'a') as z:
                z.writestr('OpenDisplay-webOS-0.1.4/NOTICE', 'receiver notice')
            subprocess.run(args, check=True)
            for folder, dest in [(sender, 'od-sender'), (keyboard, 'wvkbd')]:
                for source in folder.iterdir():
                    self.assertEqual((out / dest / source.name).read_bytes(), source.read_bytes())
            for name in ['license', 'notice']:
                self.assertEqual((out / 'receiver' / name.upper()).read_text(), 'receiver ' + name)
            subprocess.run([ROOT / 'stage-notices', 'tailnet', out], check=True)
            for component in ['musl', 'openssl', 'stunnel', 'tailscale']:
                files = list((ROOT / 'notices' / component).iterdir())
                self.assertTrue(files)
                for source in files:
                    self.assertEqual((out / component / source.name).read_bytes(), source.read_bytes())


class ComponentFetch(unittest.TestCase):
    def test_pinned_build_stages_all_notices_from_local_fixtures(self):
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            cache = work / 'cache'
            cache.mkdir()
            sender = 'od-sender-x86_64-unknown-linux-gnu'
            source_archive(cache / 'sender.tar.gz', sender, {
                'od-sender': b'sender', 'LICENSE': b'sender license', 'THIRD-PARTY-LICENSES.txt': b'deps'})
            source_archive(cache / 'keyboard.tar.gz', 'wvkbd-a7a1d7fd0af0a0bb0bb5e193eb849078ad9095a6', {
                'COPYING': b'copying', 'COPYING_WESTON': b'weston', 'LICENSE': b'keyboard license',
                'Makefile': b'all: wvkbd-deskintl\nwvkbd-deskintl:\n\tprintf keyboard > $@\n'})
            ipk = 'com.codex.touchpad.opendisplay_0.1.4_armv7.ipk'
            with zipfile.ZipFile(cache / 'install.zip', 'w') as archive:
                archive.writestr('OpenDisplay-webOS-0.1.4/LICENSE', 'receiver license')
                archive.writestr('OpenDisplay-webOS-0.1.4/NOTICE', 'receiver notice')
                archive.writestr('OpenDisplay-webOS-0.1.4/webos-app/dist/' + ipk, b'ipk')
            for pkg, member in [('musl-1.2.5-r13', 'lib/ld-musl-armhf.so.1'),
                                ('libssl3-3.5.10-r0', 'usr/lib/libssl.so.3'),
                                ('libcrypto3-3.5.10-r0', 'usr/lib/libcrypto.so.3'),
                                ('stunnel-5.75-r0', 'usr/bin/stunnel')]:
                source_archive(cache / (pkg + '.apk'), '', {member: pkg.encode()})
            tools = work / 'bin'
            tools.mkdir()
            checksum = tools / 'sha256sum'
            checksum.write_text('#!/bin/sh\nexit 0\n')  # Content is synthetic; production pins are unchanged.
            checksum.chmod(0o700)
            out = work / 'out'
            subprocess.run([ROOT / 'fetch-components', out], check=True,
                           env=dict(os.environ, PATH=str(tools) + ':/usr/bin:/bin', TOUCHPAD_CACHE=str(cache)))
            with tarfile.open(out / 'tablet-notices.tar') as archive:
                names = archive.getnames()
            self.assertEqual(set(names), {'receiver', 'receiver/LICENSE', 'receiver/NOTICE', 'musl',
                                     'musl/COPYRIGHT', 'openssl', 'openssl/LICENSE.txt', 'openssl/AUTHORS.md',
                                     'stunnel', 'stunnel/COPYING.md', 'stunnel/COPYRIGHT.md', 'stunnel/AUTHORS.md'})
            for component in ['od-sender', 'receiver', 'wvkbd', 'musl', 'openssl', 'stunnel']:
                self.assertTrue(any((out / 'notices' / component).iterdir()))
