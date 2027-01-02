import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch


ROOT = Path(os.environ["OMARCHY_PATH"])
sys.path.insert(0, str(ROOT / "default/input-methods"))
import configure as setup


class InputMethodTest(unittest.TestCase):
  def test_pinyin_defaults_suppress_cloud_prompt(self):
    setup.defaults(self.config / "fcitx5", fresh=True)
    pinyin = setup.values((self.config / "fcitx5/conf/pinyin.conf").read_text())
    self.assertEqual(pinyin["FirstRun"], "False")
    self.assertEqual(pinyin["CloudPinyinEnabled"], "False")

  def test_pinyin_prompt_suppression_preserves_existing_preferences(self):
    pinyin = self.config / "fcitx5/conf/pinyin.conf"
    pinyin.parent.mkdir(parents=True)
    pinyin.write_text("FirstRun=True\nCloudPinyinEnabled=True\nPageSize=7\n")
    setup.defaults(self.config / "fcitx5")
    self.assertEqual(pinyin.read_text(), "FirstRun=False\nCloudPinyinEnabled=True\nPageSize=7\n")

  def setUp(self):
    self.temporary = tempfile.TemporaryDirectory()
    self.addCleanup(self.temporary.cleanup)
    self.home = Path(self.temporary.name)
    self.config = self.home / "config"
    self.vconsole = self.home / "vconsole"
    self.preference = self.home / "preference"
    self.vconsole.write_text("XKBLAYOUT=us\n")
    self.preference.write_text("INPUT_METHOD=none\n")
    env = {"XDG_CONFIG_HOME": str(self.config), "XDG_DATA_HOME": str(self.home / "data"), "OMARCHY_VCONSOLE": str(self.vconsole), "OMARCHY_INPUT_SELECTION": str(self.preference)}
    self.environment = patch.dict(os.environ, env)
    self.environment.start()
    os.environ.pop("FCITX_CONFIG_HOME", None)
    self.enterContext(patch.object(setup.indicator.Gio, "bus_get_sync"))
    self.owner = self.enterContext(patch.object(setup.indicator, "owner_environment", return_value=None))
    self.addCleanup(self.environment.stop)
    self.process = patch.object(setup.subprocess, "run", return_value=subprocess.CompletedProcess([], 1, stdout="", stderr=""))
    self.process.start()
    self.addCleanup(self.process.stop)

  def seed(self, method=None):
    if method:
      self.preference.write_text(f"INPUT_METHOD={method}\n")
    setup.configure(argparse.Namespace(seed=True, defaults=False))

  def test_every_installer_engine_is_seeded_and_inactive(self):
    for method in ("mozc", "hangul", "pinyin", "chewing"):
      with self.subTest(method=method):
        profile = self.config / "fcitx5/profile"
        profile.unlink(missing_ok=True)
        self.preference.write_text(f"INPUT_METHOD={method}\nXKB_LAYOUT={'kr' if method == 'hangul' else ''}\n")
        self.seed()
        data = setup.sections(profile.read_text())
        self.assertEqual(data["Groups/0"]["DefaultIM"], method)
        self.assertEqual(data["Groups/0/Items/1"]["Name"], method)
        self.assertEqual(data["Groups/0/Items/0"]["Name"], "keyboard-kr" if method == "hangul" else "keyboard-us")
        keys = setup.sections((self.config / "fcitx5/config").read_text())
        self.assertEqual(keys["Behavior"]["ActiveByDefault"], "False")
        self.assertNotIn("Control+space", keys["Hotkey/TriggerKeys"].values())
        self.assertEqual(set(keys["Hotkey/TriggerKeys"].values()), {"Zenkaku_Hankaku", "Hangul"})
        self.assertEqual(keys["Hotkey/AltTriggerKeys"], {"0": "Shift_L"})

  def assert_japanese_keys(self):
    keys = setup.sections((self.config / "fcitx5/config").read_text())
    self.assertEqual(keys["Hotkey/TriggerKeys"], {"0": "Zenkaku_Hankaku"})
    self.assertEqual(keys["Hotkey/ActivateKeys"], {"0": "Henkan", "1": "Hangul"})
    self.assertEqual(keys["Hotkey/DeactivateKeys"], {"0": "Muhenkan", "1": "Hangul_Hanja"})

  def test_jis_mozc_seed_and_updates_use_explicit_mode_keys(self):
    self.vconsole.write_text("XKBLAYOUT=jp\n")
    self.seed("mozc")
    self.assert_japanese_keys()
    path = self.config / "fcitx5/config"
    shipped = (ROOT / "config/fcitx5/config").read_text()
    stock = "[Hotkey/TriggerKeys]\n0=Control+space\n1=Zenkaku_Hankaku\n2=Hangul\n\n[Hotkey/ActivateKeys]\n0=Hangul_Hanja\n\n[Hotkey/DeactivateKeys]\n0=Hangul_Romaja\n"
    for original in (stock, shipped, ""):
      with self.subTest(original=original):
        path.write_text(original + "\n[Behavior]\nActiveByDefault=True\n")
        setup.configure(argparse.Namespace(seed=False, defaults=True))
        self.assert_japanese_keys()
        updated = path.read_text()
        self.assertIn("ActiveByDefault=True", updated)
        setup.configure(argparse.Namespace(seed=False, defaults=True))
        self.assertEqual(path.read_text(), updated)

  def test_mode_key_migration_keeps_ctrl_space_and_unrelated_settings(self):
    self.vconsole.write_text("XKBLAYOUT=jp\n")
    self.seed("mozc")
    path = self.config / "fcitx5/config"
    path.write_text("[Behavior]\nActiveByDefault=True\n")
    with patch.object(sys, "argv", ["configure.py", "mode-keys"]), patch.object(setup, "fcitx_running", return_value=True), patch.object(setup, "reload_config") as reload:
      setup.main()
      setup.main()
      reload.assert_called_once()
    keys = setup.sections(path.read_text())
    self.assertEqual(keys["Hotkey/TriggerKeys"], {"0": "Control+space", "1": "Zenkaku_Hankaku"})
    self.assertEqual(keys["Hotkey/DeactivateKeys"], {"0": "Muhenkan", "1": "Hangul_Hanja"})
    self.assertEqual(keys["Behavior"], {"ActiveByDefault": "True"})

  def test_mode_keys_follow_fcitx_config_home(self):
    self.seed("none")
    inactive = self.config / "fcitx5/config"
    original = inactive.read_bytes()
    for running in (False, True):
      alternate = self.home / ("daemon" if running else "offline")
      setup.atomic_write(alternate / "profile", setup.profile_text("jp", "mozc"))
      override = {"FCITX_CONFIG_HOME": str(alternate)}
      if running:
        self.owner.return_value = (override, str(self.home))
      with patch.dict(os.environ, {} if running else override), patch.object(sys, "argv", ["configure.py", "mode-keys"]), patch.object(setup, "fcitx_running", return_value=running):
        setup.main()
      self.assertEqual(inactive.read_bytes(), original)
      keys = setup.sections(setup.read(alternate / "config"))
      self.assertEqual(keys.get("Hotkey/DeactivateKeys"), {"0": "Muhenkan", "1": "Hangul_Hanja"})

  def test_jis_migration_respects_installed_korean_layouts_and_empty_lists(self):
    path = self.config / "fcitx5/config"
    self.vconsole.write_text("XKBLAYOUT=jp,kr\n")
    self.seed("mozc")
    original = path.read_text()
    self.assertEqual(setup.sections(original)["Hotkey/TriggerKeys"], {"0": "Zenkaku_Hankaku", "1": "Hangul"})
    self.vconsole.write_text("XKBLAYOUT=us\n")
    self.preference.write_text("INPUT_METHOD=hangul\nXKB_LAYOUT=kr:kr104\n")
    with patch.object(sys, "argv", ["configure.py", "mode-keys"]):
      setup.main()
    self.assertEqual(path.read_text(), original)
    self.vconsole.write_text("XKBLAYOUT=jp\n")
    (self.config / "fcitx5/profile").unlink()
    path.write_text(original.replace("0=Henkan", ""))
    self.seed("mozc")
    self.assertEqual(path.read_text(), original.replace("0=Henkan", ""))

  def test_jis_mozc_preserves_custom_or_empty_mode_keys_as_a_set(self):
    self.vconsole.write_text("XKBLAYOUT=jp\n")
    self.seed("mozc")
    path = self.config / "fcitx5/config"
    shipped = (ROOT / "config/fcitx5/config").read_text()
    for key in ("0=Henkan", "0=Muhenkan", "1=Hangul"):
      for replacement in ("", "0=Alt+space" if key.startswith("0") else "1=Alt+space"):
        original = shipped.replace(key, replacement)
        path.write_text(original)
        setup.configure(argparse.Namespace(seed=False, defaults=True))
        self.assertEqual(path.read_text(), original)

  def test_jis_mozc_leaves_korean_and_mixed_profiles_alone(self):
    self.seed("mozc")
    profile = self.config / "fcitx5/profile"
    path = self.config / "fcitx5/config"
    original = path.read_text()
    jp = setup.profile_text("jp", "mozc")
    for text in (setup.profile_text("kr-kr104", "hangul"), setup.profile_text("jp", "hangul"),
                 jp + "\n[Groups/0/Items/2]\nName=hangul\n", jp + "\n[Groups/1]\nDefault Layout=kr\n"):
      profile.write_text(text)
      setup.configure(argparse.Namespace(seed=False, defaults=True))
      self.assertEqual(path.read_text(), original)

  def test_positional_engines_stay_on_qwerty_under_other_latin_layouts(self):
    self.assertEqual(setup.engine_layout("hangul", "us-dvorak"), "us")
    self.assertEqual(setup.engine_layout("chewing", "fr"), "us")
    self.assertEqual(setup.engine_layout("hangul", "us"), "")
    self.assertEqual(setup.engine_layout("hangul", "kr"), "")
    self.assertEqual(setup.engine_layout("chewing", "jp"), "")
    self.assertEqual(setup.engine_layout("pinyin", "us-dvorak"), "")
    self.assertEqual(setup.engine_layout("mozc", "de"), "")
    self.vconsole.write_text("XKBLAYOUT=de\n")
    self.seed("hangul")
    data = setup.sections((self.config / "fcitx5/profile").read_text())
    self.assertEqual(data["Groups/0/Items/1"], {"Name": "hangul", "Layout": "us"})

  def test_vconsole_variants_quotes_and_japanese_without_preference(self):
    self.preference.unlink()
    self.vconsole.write_text('XKBLAYOUT="jp" # JIS\n')
    self.assertEqual(setup.selection(), ("mozc", "jp"))
    self.vconsole.write_text("XKBLAYOUT='de'\nXKBVARIANT=nodeadkeys\n")
    self.seed()
    self.assertIn("Default Layout=de-nodeadkeys", (self.config / "fcitx5/profile").read_text())
    self.vconsole.write_text("XKBLAYOUT=ru\nXKBVARIANT=phonetic\n")
    self.assertEqual(setup.selection(), ("none", "us"))
    self.vconsole.write_text("XKBLAYOUT=rs\nXKBVARIANT=latin\n")
    self.assertEqual(setup.selection(), ("none", "rs-latin"))
    self.vconsole.write_text("XKBLAYOUT=rs\nXKBVARIANT=latinunicode\n")
    self.assertEqual(setup.selection(), ("none", "us"))
    self.vconsole.write_text("XKBLAYOUT=rs\n")
    self.assertEqual(setup.selection(), ("none", "us"))

  def test_rerun_preserves_custom_multilingual_profile(self):
    self.seed("mozc")
    profile = self.config / "fcitx5/profile"
    original = profile.read_bytes() + b"\n# custom configuration\n"
    profile.write_bytes(original)
    self.seed("hangul")
    self.assertEqual(profile.read_bytes(), original)

  def test_stock_profile_is_repaired_but_custom_single_keyboard_is_not(self):
    self.seed()
    self.vconsole.write_text("XKBLAYOUT=fr\n")
    self.seed()
    profile = self.config / "fcitx5/profile"
    self.assertIn("keyboard-fr", profile.read_text())
    self.seed("mozc")
    self.assertNotIn("Name=mozc", profile.read_text())

  def test_existing_shortcuts_and_addon_options_are_preserved(self):
    path = self.config / "fcitx5/config"
    setup.atomic_write(path, "# user's keys\n[Hotkey/TriggerKeys]\n0=Alt+space\n\n[Behavior]\nActiveByDefault=True\n")
    quickphrase = self.config / "fcitx5/conf/quickphrase.conf"
    setup.atomic_write(quickphrase, "[TriggerKey]\n\n")
    setup.defaults(self.config / "fcitx5", fresh=True)
    config = setup.sections(path.read_text())
    self.assertEqual(config["Hotkey/TriggerKeys"], {"0": "Alt+space"})
    self.assertEqual(config["Behavior"], {"ActiveByDefault": "True"})
    self.assertEqual(quickphrase.read_text(), "[TriggerKey]\n\n")

  def test_ctrl_space_is_removed_from_every_trigger_list(self):
    path = self.config / "fcitx5/config"
    setup.atomic_write(path, "[Hotkey/TriggerKeys]\n0=Alt+space\n1=Control+space\n2=Hangul\n\n[Behavior]\nActiveByDefault=True\n")
    setup.defaults(self.config / "fcitx5")
    config = setup.sections(path.read_text())
    self.assertEqual(config["Hotkey/TriggerKeys"], {"0": "Alt+space", "1": "Hangul"})
    self.assertEqual(config["Behavior"], {"ActiveByDefault": "True"})

  def test_generated_stock_shortcuts_are_repaired(self):
    path = self.config / "fcitx5/config"
    setup.atomic_write(path, "[Hotkey/TriggerKeys]\n0=Control+space\n1=Zenkaku_Hankaku\n2=Hangul\n\n[Hotkey/EnumerateGroupForwardKeys]\n0=Super+space\n")
    setup.defaults(self.config / "fcitx5", fresh=True)
    config = setup.sections(path.read_text())
    self.assertEqual(config["Hotkey/EnumerateGroupForwardKeys"], {})
    self.assertNotIn("Control+space", config["Hotkey/TriggerKeys"].values())

  def test_inherited_hotkeys_keep_fcitx_defaults_except_the_ctrl_space_toggle(self):
    path = self.config / "fcitx5/config"
    setup.atomic_write(path, "[Behavior]\nActiveByDefault=True\n")
    setup.defaults(self.config / "fcitx5", fresh=False)
    self.assertEqual(path.read_text(), "[Behavior]\nActiveByDefault=True\n\n[Hotkey/TriggerKeys]\n0=Zenkaku_Hankaku\n1=Hangul\n")
    self.assertFalse(setup.defaults(self.config / "fcitx5", fresh=False))

  def test_korean_right_alt_preference_reaches_fcitx_with_its_variant(self):
    self.preference.write_text("INPUT_METHOD=hangul\nXKB_LAYOUT=kr:kr104\n")
    self.assertEqual(setup.selection(), ("hangul", "kr-kr104"))
    self.seed()
    data = setup.sections((self.config / "fcitx5/profile").read_text())
    self.assertEqual(data["Groups/0/Items/0"]["Name"], "keyboard-kr-kr104")
    # Hangul must keep Right Alt as 한/영 to switch back, so no US override.
    self.assertEqual(data["Groups/0/Items/1"], {"Name": "hangul", "Layout": ""})

  def test_lao_preference_keeps_a_latin_fcitx_keyboard(self):
    self.preference.write_text("INPUT_METHOD=none\nXKB_LAYOUT=la\n")
    self.assertEqual(setup.selection(), ("none", "us"))

  def test_korean_preference_yields_to_a_later_keyboard_change(self):
    self.preference.write_text("INPUT_METHOD=hangul\nXKB_LAYOUT=kr\n")
    self.assertEqual(setup.selection(), ("hangul", "kr"))
    for layout, variant, expected in [("de", "nodeadkeys", "de-nodeadkeys"), ("us", "intl", "us-intl")]:
      self.vconsole.write_text(f"XKBLAYOUT={layout}\nXKBVARIANT={variant}\n")
      self.assertEqual(setup.selection(), ("hangul", expected))

  def test_seed_in_a_live_desktop_is_a_harmless_retry(self):
    self.seed()
    profile = self.config / "fcitx5/profile"
    original = profile.read_bytes()
    with patch.object(setup.subprocess, "run", return_value=subprocess.CompletedProcess([], 0)):
      self.seed("mozc")
    self.assertEqual(profile.read_bytes(), original)

  def test_failed_seed_rolls_back_so_it_can_be_retried(self):
    with patch.object(setup, "defaults", side_effect=OSError("disk full")):
      with self.assertRaises(OSError):
        self.seed("mozc")
    self.assertFalse((self.config / "fcitx5/profile").exists())
    self.seed("mozc")
    self.assertIn("Name=mozc", (self.config / "fcitx5/profile").read_text())

  def test_readiness_checks_the_dbus_array_payload_and_group(self):
    available = json.dumps({"data": [[["mozc", "Mozc", "", "", "", "ja", False]]]})
    with patch.object(setup, "run", return_value=available), patch.object(setup, "live_group", return_value=("Default", "us", [["keyboard-us", ""]])):
      setup.wait_ready("mozc")

  def test_migration_without_a_bus_keeps_written_activation_and_defaults(self):
    self.seed()
    with patch.object(setup, "run", side_effect=subprocess.CalledProcessError(1, "busctl")):
      setup.configure(argparse.Namespace(seed=False, defaults=True))
    self.assertTrue((self.home / "data/dbus-1/services/org.fcitx.Fcitx5.service").exists())

  def test_live_migration_without_a_bus_does_not_restart_or_rewrite_profile(self):
    self.seed()
    profile = self.config / "fcitx5/profile"
    original = profile.read_bytes()
    with patch.object(setup.subprocess, "run", return_value=subprocess.CompletedProcess([], 0)), patch.object(setup, "run", side_effect=subprocess.CalledProcessError(1, "busctl")) as calls:
      setup.configure(argparse.Namespace(seed=False, defaults=True))
    self.assertEqual(profile.read_bytes(), original)
    self.assertFalse(any(call.args[0] == ["omarchy-restart-xcompose"] for call in calls.call_args_list))

  def test_migration_does_not_add_an_engine_the_old_daemon_cannot_load(self):
    self.seed()
    self.vconsole.write_text("XKBLAYOUT=jp\n")
    self.preference.write_text("INPUT_METHOD=mozc\n")
    old = ("Default", "us", [["keyboard-us", ""]])
    new = ("Default", "jp", [["keyboard-jp", ""]])
    with patch.object(setup.subprocess, "run", return_value=subprocess.CompletedProcess([], 0)), patch.object(setup, "live_group", side_effect=[old, new]), patch.object(setup, "available_methods", return_value=[]), patch.object(setup, "live_set") as setter:
      setup.configure(argparse.Namespace(seed=False, defaults=True))
    self.assertEqual(setter.call_args.args, new)

  def test_custom_keyboard_overrides_are_not_stock(self):
    self.assertFalse(setup.stock_profile(setup.profile_text("de", "none").replace("keyboard-de", "keyboard-us")))
    self.assertFalse(setup.stock_profile(setup.profile_text("us", "none").replace("Layout=\n", "Layout=ru\n")))

  def test_atomic_updates_keep_symlinks_and_modes(self):
    target = self.home / "real-config"
    target.write_text("before")
    target.chmod(0o600)
    link = self.home / "link"
    link.symlink_to(target)
    setup.atomic_write(link, "after")
    self.assertTrue(link.is_symlink())
    self.assertEqual(target.read_text(), "after")
    self.assertEqual(target.stat().st_mode & 0o777, 0o600)

  def test_input_preferences_are_data_and_invalid_values_fail(self):
    self.preference.write_text("INPUT_METHOD=$(touch /tmp/should-not-exist)\n")
    with self.assertRaises(ValueError):
      self.seed()

  def test_font_fallback_does_not_replace_existing_preference(self):
    setup.font_default(self.config, "mozc")
    font = self.config / "fontconfig/conf.d/50-omarchy-input-method.conf"
    self.assertIn("Noto Sans CJK JP", font.read_text())
    self.assertIn("Noto Sans Mono CJK JP", font.read_text())
    original = font.read_bytes()
    setup.font_default(self.config, "hangul")
    self.assertEqual(font.read_bytes(), original)

  def test_hong_kong_cangjie_reaches_the_hong_kong_glyphs(self):
    setup.font_default(self.config, "cangjie5")
    font = (self.config / "fontconfig/conf.d/50-omarchy-input-method.conf").read_text()
    self.assertIn("Noto Sans CJK HK", font)
    self.assertIn("Noto Sans Mono CJK HK", font)

  def test_a_chosen_cjk_variant_replaces_the_seeded_one(self):
    setup.font_default(self.config, "mozc")
    setup.font_set(self.config, "HK")
    font = (self.config / "fontconfig/conf.d/50-omarchy-input-method.conf").read_text()
    self.assertNotIn("CJK JP", font)
    for family, face in [("Liberation Sans", "Sans"), ("Liberation Serif", "Serif"), ("JetBrainsMono Nerd Font", "Sans Mono")]:
      self.assertIn(f"<alias><family>{family}</family><accept><family>Noto {face} CJK HK</family></accept></alias>", font)
    with self.assertRaises(ValueError):
      setup.font_set(self.config, "XX")

  def test_font_command_sets_seeds_and_clears_the_variant(self):
    font = self.config / "fontconfig/conf.d/50-omarchy-input-method.conf"
    def command(*args):
      with patch.object(sys, "argv", ["configure.py", "font", *args]):
        setup.main()
    command("--seed", "kr")
    self.assertIn("Noto Sans CJK KR", font.read_text())
    command("--seed", "jp")
    self.assertIn("Noto Sans CJK KR", font.read_text())
    command("sc")
    self.assertIn("Noto Sans CJK SC", font.read_text())
    command("default")
    self.assertNotIn("CJK", font.read_text())
    command("--seed", "kr")
    self.assertNotIn("CJK", font.read_text())
    with self.assertRaises(SystemExit), patch("sys.stderr"):
      command("cn")


if __name__ == "__main__":
  unittest.main()
