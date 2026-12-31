"""Exercise the privileged sudo configuration helper against temporary PAM files."""
from pathlib import Path
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[4] / "default/fingerprint"))
import sudo_pam


class SetupTest(unittest.TestCase):
  def test_sudo_opt_in_round_trip_keeps_other_methods_and_password_fallback(self):
    original = (b"#%PAM-1.0\nauth sufficient pam_u2f.so cue authfile=/etc/fido2/fido2\n"
                b"auth\tinclude\tsystem-auth\naccount include system-auth\nsession include system-auth\n")
    with tempfile.TemporaryDirectory() as tmp:
      path = Path(tmp) / "sudo"
      path.write_bytes(original)
      self.assertFalse(sudo_pam.enabled(path))
      sudo_pam.configure(path, True)
      active = path.read_bytes()
      self.assertTrue(sudo_pam.enabled(path))
      self.assertIn(sudo_pam.GATE + b"\n" + sudo_pam.FINGERPRINT + b"\nauth\tinclude", active)
      sudo_pam.configure(path, True)
      self.assertEqual(path.read_bytes(), active)
      sudo_pam.configure(path, False)
      self.assertEqual(path.read_bytes(), original.replace(b"auth\tinclude", sudo_pam.POSITION + b"\nauth\tinclude"))
      sudo_pam.configure(path, True)
      self.assertEqual(path.read_bytes(), active)

      # Older Omarchy puts the same two rules ahead of the PAM header.
      fingerprint_first = sudo_pam.GATE + b"\n" + sudo_pam.FINGERPRINT + b"\n" + original
      path.write_bytes(fingerprint_first)
      self.assertTrue(sudo_pam.enabled(path))
      sudo_pam.configure(path, False)
      self.assertFalse(sudo_pam.enabled(path))
      self.assertNotIn(b"pam_fprintd.so", path.read_bytes())
      sudo_pam.configure(path, True)
      self.assertEqual(path.read_bytes(), fingerprint_first)
      custom = original + b"Auth required pam_access.so\n"
      path.write_bytes(custom)
      self.assertIsNone(sudo_pam.enabled(path))
      with self.assertRaises(ValueError):
        sudo_pam.configure(path, True)
      sudo_pam.configure(path, True, initial=True)
      self.assertEqual(path.read_bytes(), custom)

  def test_system_prompt_recovery_checks_vendor_and_local_policy(self):
    standard = b"# auth sufficient pam_fprintd.so\nauth include system-auth\n"
    custom = b"auth required pam_access.so\n" + standard
    with tempfile.TemporaryDirectory() as tmp:
      local = Path(tmp) / "polkit-1"
      vendor = Path(tmp) / "vendor"
      vendor.write_bytes(custom)
      self.assertIsNone(sudo_pam.enabled(local, vendor))
      with self.assertRaises(ValueError):
        sudo_pam.configure(local, True, vendor)
      self.assertFalse(local.exists())
      vendor.write_bytes(standard)
      self.assertFalse(sudo_pam.enabled(local, vendor))
      sudo_pam.configure(local, True, vendor)
      self.assertTrue(sudo_pam.enabled(local, vendor))
      self.assertEqual(vendor.read_bytes(), standard)
      local.write_bytes(custom)
      with self.assertRaises(ValueError):
        sudo_pam.configure(local, True, vendor)
      self.assertEqual(local.read_bytes(), custom)

  def test_mac_password_rearm_survives_toggling_sudo(self):
    password = b"auth include system-auth\n"
    marker = b"# omarchy-mac: a password here re-arms Touch ID; turning Touch ID off removes this\n"
    module = b"-auth      optional                    pam_aurora_touchid.so\n"
    block = marker + module
    with tempfile.TemporaryDirectory() as tmp:
      path = Path(tmp) / "sudo"
      original = password + block + b"account include system-auth\n"
      path.write_bytes(original)
      self.assertIs(sudo_pam.enabled(path), False)
      sudo_pam.configure(path, True)
      self.assertIs(sudo_pam.enabled(path), True)
      sudo_pam.configure(path, False)
      self.assertEqual(path.read_bytes(), sudo_pam.POSITION + b"\n" + original)
      for custom in (block + password, password + module, password + block * 2,
                     password + marker + module.replace(b"optional", b"required")):
        with self.subTest(custom=custom):
          path.write_bytes(custom)
          self.assertIsNone(sudo_pam.enabled(path))
          with self.assertRaises(ValueError):
            sudo_pam.configure(path, True)
          self.assertEqual(path.read_bytes(), custom)


if __name__ == "__main__":
  unittest.main()
