"""Publication boundary checks; no privileged operations or live services."""
import io
from pathlib import Path
import stat
import sys
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import Mock, patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'host'))
import ha_publish as pub


def inode(mode, uid=0, links=1):
    return SimpleNamespace(st_mode=mode, st_uid=uid, st_nlink=links)


class PathChecks(unittest.TestCase):
    def test_untrusted_directory(self):
        for info in (inode(stat.S_IFDIR | 0o770), inode(stat.S_IFDIR | 0o755, 1000), inode(stat.S_IFLNK)):
            with self.subTest(info=info), self.assertRaises(ValueError):
                pub.check_dir(Mock(lstat=Mock(return_value=info)))

    def test_migrate_only_known_root_owned_link(self):
        path = Mock(parents=(Path('/var/lib'), Path('/var'), Path('/')))
        for migrate, uid, target, ok in [(True, 0, pub.LEGACY, True), (False, 0, pub.LEGACY, False),
                                          (True, 1, pub.LEGACY, False), (True, 0, 'elsewhere', False)]:
            path.reset_mock()
            path.lstat.return_value = inode(stat.S_IFLNK, uid)
            with patch.object(pub, 'check_dir') as check, patch.object(pub.os, 'readlink', return_value=target):
                if ok:
                    pub.check_destination(path, migrate=migrate)
                    path.unlink.assert_called_once_with()
                else:
                    with self.assertRaises(ValueError):
                        pub.check_destination(path, migrate=migrate)
                    path.unlink.assert_not_called()
                self.assertEqual([c.args[0] for c in check.call_args_list], list(reversed(path.parents)))

    def test_reject_existing_unsafe_snapshot(self):
        for info in (inode(stat.S_IFIFO), inode(stat.S_IFREG | 0o660), inode(stat.S_IFREG | 0o644),
                     inode(stat.S_IFREG, 1000),
                     inode(stat.S_IFREG, links=2)):
            path = Mock(parents=(), lstat=Mock(return_value=info))
            with self.subTest(info=info), self.assertRaises(ValueError):
                pub.check_destination(path, migrate=True)
            path.unlink.assert_not_called()


class Publisher(unittest.TestCase):
    def test_worker_credentials_and_bounded_output(self):
        account = SimpleNamespace(pw_uid=501, pw_gid=502)
        with patch.object(pub.subprocess, 'Popen') as popen, patch.object(pub, 'LIMIT', 16):
            proc = popen.return_value.__enter__.return_value
            for data, code, ok in [(b'{}', 0, True), (b'{}', 1, False), (b'', 0, False), (b'x'*17, 0, False)]:
                proc.stdout = io.BytesIO(data)
                proc.wait.return_value = code
                if ok:
                    self.assertEqual(pub.collect_bytes(account), data)
                else:
                    with self.assertRaises(ValueError):
                        pub.collect_bytes(account)
                self.assertEqual((popen.call_args.kwargs['user'], popen.call_args.kwargs['group'],
                                  popen.call_args.kwargs['extra_groups']), (501, 502, []))
            popen.reset_mock()
            with self.assertRaises(ValueError):
                pub.collect_bytes(SimpleNamespace(pw_uid=0, pw_gid=502))
            popen.assert_not_called()

    def test_replace_and_preserve_previous_on_acl_failure(self):
        with TemporaryDirectory() as directory, patch.object(pub, 'check_destination') as check, \
                patch.object(pub.os, 'fchown') as chown, patch.object(pub.subprocess, 'run') as acl:
            target = Path(directory) / 'ha-devices.json'
            pub.publish(target, b'first', 123, 456)
            check.assert_called_once_with(target)
            self.assertEqual(chown.call_args.args[1:], (-1, 456))
            self.assertEqual(acl.call_args.args[0][:4], ['/usr/bin/setfacl', '--set',
                             'u::rw-,u:123:r--,g::r--,m::r--,o::---', '--'])
            self.assertTrue(acl.call_args.kwargs['check'])
            acl.side_effect = OSError('no ACL support')
            with self.assertRaises(OSError):
                pub.publish(target, b'next', 123, 456)
            self.assertEqual(target.read_bytes(), b'first')
            self.assertEqual(list(target.parent.iterdir()), [target])
