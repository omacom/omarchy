#!/usr/bin/env python3
"""Collector publication boundaries using private, real SQLite/CLI fixtures."""
import importlib.util
import os
from pathlib import Path
import stat
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT / "default/agents/local-stats.py"
spec = importlib.util.spec_from_file_location("local_stats_boundaries", SOURCE)
assert spec is not None and spec.loader is not None
c = importlib.util.module_from_spec(spec)
spec.loader.exec_module(c)


class PublicationTests(unittest.TestCase):
  def setUp(self):
    self.tmp = tempfile.TemporaryDirectory(prefix="ls-boundary-")
    self.addCleanup(self.tmp.cleanup)
    self.root = Path(self.tmp.name)

  def check_alias(self, name, *, relative=False, hardlink=False):
    case = self.root / (name.replace(".", "-") + str(relative) + str(hardlink))
    case.mkdir(mode=0o700)
    state = case / "state"
    state.mkdir(mode=0o700)
    ledger = c.Ledger(state / "tokens.sqlite3")
    ledger.observe("fixture", "fixture-worker", (10, 2), 1791417600)
    ledger.observe("fixture", "fixture-worker", (20, 4), 1791417605)
    ledger.db.close()
    (state / "collector.lock").write_bytes(b"original lock inode\n")
    for p in state.iterdir():
      p.chmod(0o600)
    output = state / name
    if hardlink:
      output = case / "alias.json"
      os.link(state / name, output)
    elif relative:
      output = Path("state") / name
    def snapshot():
      return {p.name: (p.read_bytes(), p.stat().st_ino, stat.S_IMODE(p.stat().st_mode))
              for p in state.iterdir()}
    before = snapshot()
    home = case / "home"
    home.mkdir(mode=0o700)
    argv = ["/usr/bin/python3", "-I", "-B", str(SOURCE), "--render-only",
            "--state-dir", str(state), "--output", str(output)]
    env = {"PATH": "/usr/bin:/bin", "HOME": str(home), "XDG_STATE_HOME": str(home / "state"),
           "PYTHONDONTWRITEBYTECODE": "1", "LANG": "C.UTF-8"}
    result = subprocess.run(argv, cwd=case, env=env, capture_output=True, text=True, timeout=5)
    self.assertEqual(result.returncode, 2, result.stderr)
    self.assertIn("publication path aliases protected storage", result.stderr)
    self.assertEqual(snapshot(), before, "refusal must precede lock/SQLite/publication changes")

  def test_reserved_output_paths_are_refused_before_state_changes(self):
    for name in ("tokens.sqlite3", "tokens.sqlite3-wal", "tokens.sqlite3-shm",
                 "tokens.sqlite3-journal", "collector.lock"):
      with self.subTest(name=name):
        self.check_alias(name)
    with self.subTest(relative=True):
      self.check_alias("tokens.sqlite3", relative=True)

  def test_existing_inode_aliases_are_refused_before_state_changes(self):
    for name in ("tokens.sqlite3", "collector.lock"):
      with self.subTest(hardlink=name):
        self.check_alias(name, hardlink=True)


class DirectoryTests(unittest.TestCase):
  def setUp(self):
    self.tmp = tempfile.TemporaryDirectory(prefix="ls-directory-")
    self.addCleanup(self.tmp.cleanup)
    self.root = Path(self.tmp.name)

  def test_writable_nonsticky_ancestor_is_refused_before_creation(self):
    ancestor = self.root / "shared"
    ancestor.mkdir(mode=0o700)
    ancestor.chmod(0o777)
    existing = ancestor / "private"
    existing.mkdir(mode=0o700)
    for target, create in ((existing, False), (ancestor / "new", True)):
      with self.subTest(create=create):
        with self.assertRaisesRegex(ValueError, "ancestor"):
          c.safe_directory(target, create=create)
        if create:
          self.assertFalse(target.exists(), "refuse before creating below an unsafe ancestor")

  def test_foreign_owned_ancestor_is_refused_even_without_write_bits(self):
    from unittest.mock import patch
    ancestor = self.root / "foreign"
    ancestor.mkdir(mode=0o700)
    leaf = ancestor / "private"
    leaf.mkdir(mode=0o700)
    actual_lstat = Path.lstat
    def lstat(path, *args, **kwargs):
      info = actual_lstat(path, *args, **kwargs)
      if path == ancestor:
        values = list(info)
        values[stat.ST_UID] = os.getuid() + 1
        return os.stat_result(values)
      return info
    with patch.object(Path, "lstat", lstat):
      with self.assertRaisesRegex(ValueError, "ancestor"):
        c.safe_directory(leaf)

  def test_sticky_ancestor_preserves_private_leaf_support(self):
    ancestor = self.root / "sticky"
    ancestor.mkdir(mode=0o700)
    ancestor.chmod(0o1777)
    leaf = ancestor / "private"
    leaf.mkdir(mode=0o700)
    self.assertEqual(c.safe_directory(leaf), leaf)
    created = leaf / "new"
    self.assertEqual(c.safe_directory(created, create=True), created)
    self.assertEqual(stat.S_IMODE(created.stat().st_mode), 0o700)


if __name__ == "__main__":
  unittest.main()
