import importlib.util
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
spec = importlib.util.spec_from_file_location("typing_setup", ROOT / "default/input-methods/typing_setup.py")
typing = importlib.util.module_from_spec(spec)
spec.loader.exec_module(typing)


class TypingSetupTest(unittest.TestCase):
  def test_variants_and_installer_binding_safety(self):
    self.assertEqual(typing.keyboard_values(["us:intl", "fr"]), ("us,fr", "intl,"))
    self.assertEqual(typing.keyboard_values(["ru:phonetic"]), ("us,ru", ",phonetic"))
    self.assertEqual(typing.keyboard_values(["ru:phonetic", "us"]), ("us,ru", ",phonetic"))
    self.assertEqual(typing.keyboard_values(["rs:latin"]), ("rs", "latin"))
    self.assertEqual(typing.keyboard_values(["rs:latin", "us"]), ("rs,us", "latin,"))
    self.assertEqual(typing.keyboard_values(["rs"]), ("us,rs", ","))
    self.assertEqual(typing.keyboard_values(["rs:latinunicode"]), ("us,rs", ",latinunicode"))
    with self.assertRaises(ValueError):
      typing.keyboard_values([])

  def test_keyboard_catalog_uses_installer_choices(self):
    catalog = typing.keyboard_catalog()
    self.assertEqual(catalog["us"], "English (US)")
    self.assertEqual(catalog["gb"], "English (UK)")
    self.assertEqual(catalog["us:colemak"], "English (US, Colemak)")
    self.assertEqual(catalog["ch"], "German (Switzerland)")
    self.assertEqual(catalog["la"], "Lao")
    self.assertEqual(catalog["kr:kr104"], "Korean")
    self.assertNotIn("kr", catalog)
    # Converted as the installer does.
    self.assertEqual(catalog["fr"], "French")
    self.assertEqual(catalog["bg:phonetic"], "Bulgarian")
    self.assertEqual(catalog["cz:qwerty"], "Czech")
    self.assertNotIn("az", catalog)
    self.assertEqual(catalog["latam"], "Spanish (Latin American)")
    self.assertNotIn("us:intl", catalog)
    self.assertLess(len(catalog), 60)

  def test_readding_input_keeps_its_original_override(self):
    self.assertEqual(typing.input_items([["keyboard-us", ""]], ["mozc"], {"mozc": "jp"}),
                     [["keyboard-us", ""], ["mozc", "jp"]])
    self.assertEqual(typing.input_items([["keyboard-us", ""], ["mozc", "us"]], ["mozc"], {"mozc": "jp"}),
                     [["keyboard-us", ""], ["mozc", "us"]])

  def test_positional_engines_added_under_dvorak_keep_qwerty_positions(self):
    self.assertEqual(typing.input_items([["keyboard-us-dvorak", ""]], ["hangul", "pinyin"], {}, "us-dvorak"),
                     [["keyboard-us-dvorak", ""], ["hangul", "us"], ["pinyin", ""]])

  def test_a_new_leading_layout_redecides_only_omarchys_engine_overrides(self):
    with tempfile.TemporaryDirectory() as temporary:
      before = ("Default", "us", [["keyboard-us", ""], ["hangul", ""], ["chewing", "de"]])
      after = ("Default", "us-dvorak", [["keyboard-us-dvorak", ""], ["hangul", "us"], ["chewing", "de"]])
      with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", side_effect=[before, after]), patch.object(typing.setup, "run", return_value=""), patch.object(typing, "keyboard_selection", return_value=["us:dvorak"]), patch.object(typing.setup, "live_set") as setter:
        typing.save_keyboard(["us:dvorak"])
      setter.assert_called_once_with(*after)

  def test_input_deselection_keeps_keyboard_and_selected_overrides(self):
    items = [["keyboard-us", ""], ["mozc", "jp"], ["hangul", ""], ["custom", "de"]]
    self.assertEqual(typing.input_items(items, ["custom", "mozc"]), [["keyboard-us", ""], ["mozc", "jp"], ["custom", "de"]])
    self.assertEqual(typing.input_items(items, []), [["keyboard-us", ""]])

  def test_input_changes_keep_the_switching_order(self):
    items = [["keyboard-us", ""], ["mozc", ""], ["keyboard-fr", ""], ["hangul", ""]]
    self.assertEqual(typing.input_items(items, ["mozc"]), [["keyboard-us", ""], ["mozc", ""], ["keyboard-fr", ""]])
    self.assertEqual(typing.input_items(items, ["pinyin", "hangul", "mozc"]), items + [["pinyin", ""]])

  def test_failed_input_save_leaves_fonts_alone(self):
    with tempfile.TemporaryDirectory() as temporary:
      before = ("Default", "us", [["keyboard-us", ""]])
      with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", return_value=before), patch.object(typing.setup, "available_methods", return_value=[["mozc", "Mozc"]]), patch.object(typing, "set_inputs", side_effect=RuntimeError("rejected")):
        with self.assertRaises(RuntimeError):
          typing.save_inputs(["mozc"])
      self.assertFalse((Path(temporary) / "fontconfig/conf.d/50-omarchy-input-method.conf").exists())

  def test_an_engine_installed_after_fcitx_started_loads_on_selection(self):
    group = ("Default", "us", [["keyboard-us", ""]])
    present = subprocess.CompletedProcess([], 0)
    with patch.object(typing.setup, "live_group", return_value=group), patch.object(typing.setup, "available_methods", return_value=[]), patch.object(typing.subprocess, "run", return_value=present), patch.object(typing.setup, "run") as run, patch.object(typing.setup, "wait_ready") as ready, patch.object(typing, "set_inputs") as save, patch.object(typing.setup, "font_default"):
      typing.save_inputs(["mozc"])
    run.assert_called_once_with(["omarchy-restart-xcompose"])
    ready.assert_called_once_with("mozc")
    self.assertEqual(save.call_args.args[3], [["keyboard-us", ""], ["mozc", ""]])

  def test_an_uninstalled_engine_names_its_package_without_restarting(self):
    real_run = subprocess.run
    absent = lambda command, *args, **kwargs: subprocess.CompletedProcess(command, 1) if command[0] == "omarchy-pkg-present" else real_run(command, *args, **kwargs)
    with patch.object(typing.setup, "live_group", return_value=("Default", "us", [["keyboard-us", ""]])), patch.object(typing.setup, "available_methods", return_value=[]), patch.object(typing.subprocess, "run", side_effect=absent), patch.object(typing.setup, "run") as run, patch.object(typing, "set_inputs") as save:
      with self.assertRaisesRegex(RuntimeError, "Install fcitx5-mozc to use Japanese"):
        typing.save_inputs(["mozc"])
    run.assert_not_called()
    save.assert_not_called()

  def test_command_line_addition_appends_once(self):
    group = ("Default", "us", [["keyboard-us", ""], ["hangul", ""]])
    with patch.object(typing.setup, "live_group", return_value=group), patch.object(typing, "save_inputs") as save:
      typing.add_input("mozc")
      save.assert_called_once_with(["hangul", "mozc"])
      typing.add_input("hangul")
      save.assert_called_once()

  def test_a_cjk_language_adds_its_engine_only_to_a_keyboard_only_group(self):
    with tempfile.TemporaryDirectory() as temporary, patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}):
      with patch.object(typing.setup, "live_group", return_value=("Default", "us", [["keyboard-us", ""]])), patch.object(typing, "save_inputs") as save:
        typing.seed_language("mozc")
      save.assert_called_once_with(["mozc"])
      self.assertIn("Noto Sans CJK JP", (Path(temporary) / "fontconfig/conf.d/50-omarchy-input-method.conf").read_text())
    with tempfile.TemporaryDirectory() as temporary, patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}):
      with patch.object(typing.setup, "live_group", return_value=("Default", "us", [["keyboard-us", ""], ["hangul", ""]])), patch.object(typing, "save_inputs") as save:
        typing.seed_language("mozc")
      save.assert_not_called()

  def test_a_cjk_language_without_fcitx_still_seeds_its_glyph_forms(self):
    with tempfile.TemporaryDirectory() as temporary, patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}):
      with patch.object(typing.setup, "live_group", side_effect=subprocess.CalledProcessError(1, "busctl")), patch("sys.stderr") as error:
        typing.seed_language("pinyin")
      self.assertIn("Setup > Keyboard > Input Methods", "".join(call.args[0] for call in error.write.call_args_list))
      self.assertIn("Noto Sans CJK SC", (Path(temporary) / "fontconfig/conf.d/50-omarchy-input-method.conf").read_text())

  def test_failed_font_write_restores_the_input_group(self):
    before = [["keyboard-us", ""]]
    with patch.object(typing.setup, "live_group", return_value=("Default", "us", before)), patch.object(typing.setup, "available_methods", return_value=[["mozc", "Mozc"]]), patch.object(typing, "set_inputs"), patch.object(typing.setup, "font_default", side_effect=OSError("read-only")), patch.object(typing.setup, "live_set") as setter:
      with self.assertRaises(OSError):
        typing.save_inputs(["mozc"])
    setter.assert_called_once_with("Default", "us", before)

  def test_cancellation_does_not_change_input_settings(self):
    with patch.object(typing.setup, "live_group", return_value=("Default", "us", [["keyboard-us", ""]])), patch.object(typing, "input_catalog", return_value=({"mozc": "Japanese"}, {"mozc": "Japanese"})), patch.object(typing, "choose", return_value=None), patch.object(typing.setup, "live_set") as setter:
      self.assertFalse(typing.configure_inputs())
      setter.assert_not_called()

  def test_failed_input_save_restores_the_original_group(self):
    before = [["keyboard-us", ""], ["mozc", "jp"]]
    after = [["keyboard-us", ""]]
    with patch.object(typing.setup, "run"), patch.object(typing.setup, "live_set") as setter, patch.object(typing.setup, "live_group", return_value=("Default", "us", before)):
      with self.assertRaises(RuntimeError):
        typing.set_inputs("Default", "us", before, after)
      self.assertEqual(setter.call_args_list[-1].args, ("Default", "us", before))

  def test_picker_preselects_current_entries_and_returns_empty_selection(self):
    result = subprocess.CompletedProcess([], 0, stdout="[]")
    with patch.object(typing.subprocess, "run", return_value=result) as process:
      self.assertIsNone(typing.choose("Inputs", {"mozc": "Japanese", "hangul": "Korean"}, ["hangul"], "input"))
      args = process.call_args.args[0]
      self.assertEqual(args[2], "\tKorean")
      self.assertIn("--multiple", args)
      self.assertEqual(args[args.index("--change-key") + 1], "typing:input")
      self.assertEqual(args[-2:], ["--selected", "Korean"])

  def test_apply_rejects_unknown_values(self):
    with self.assertRaises(ValueError):
      typing.apply_selection("input", {"catalog": {"mozc": "Japanese"}}, ["unknown"])

  def test_immediate_selection_removes_an_input_and_accepts_keyboard_only(self):
    with patch.object(typing, "save_inputs") as save, patch("builtins.print"):
      typing.apply_selection("input", {"catalog": {"mozc": "Japanese", "hangul": "Korean"}}, ["Japanese"])
      save.assert_called_once_with(["mozc"], None)
      typing.apply_selection("input", {"catalog": {"mozc": "Japanese"}}, [])
      self.assertEqual(save.call_args.args, ([], None))

  def test_keyboard_checks_reflect_normalized_selection(self):
    with patch.object(typing, "save_keyboard"), patch.object(typing, "keyboard_selection", return_value=["us", "ru"]), patch("builtins.print") as output:
      typing.apply_selection("keyboard", {"catalog": {"us": "English", "ru": "Russian"}}, ["Russian"])
      self.assertEqual(json.loads(output.call_args.args[0]), ["English", "Russian"])

  def test_keyboard_override_failure_preserves_symlink_and_restores_settings(self):
    with tempfile.TemporaryDirectory() as temporary:
      config = Path(temporary)
      target = config / "actual-layouts"
      target.write_text("XKBLAYOUT=de\n")
      target.chmod(0o600)
      path = config / "omarchy/keyboard-layouts"
      path.parent.mkdir()
      path.symlink_to(target)
      before = ("Default", "us", [["keyboard-us", ""], ["mozc", "jp"]])
      with patch.dict(os.environ, {"XDG_CONFIG_HOME": str(config)}), patch.object(typing.setup, "live_group", return_value=before), patch.object(typing.setup, "run", return_value=""), patch.object(typing, "keyboard_selection", return_value=["de"]), patch.object(typing.setup, "live_set") as setter:
        with self.assertRaisesRegex(RuntimeError, "override"):
          typing.save_keyboard(["us", "fr"])
      self.assertTrue(path.is_symlink())
      self.assertEqual(target.read_text(), "XKBLAYOUT=de\n")
      self.assertEqual(target.stat().st_mode & 0o777, 0o600)
      setter.assert_not_called()

  def test_keyboard_save_aligns_fcitx_and_preserves_language_overrides(self):
    with tempfile.TemporaryDirectory() as temporary:
      before = ("Default", "us", [["keyboard-us", ""], ["mozc", "jp"]])
      after = ("Default", "fr", [["keyboard-fr", ""], ["mozc", "jp"]])
      with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", side_effect=[before, after]), patch.object(typing.setup, "run", return_value=""), patch.object(typing, "keyboard_selection", return_value=["fr", "us:intl"]), patch.object(typing.setup, "live_set") as setter:
        typing.save_keyboard(["fr", "us:intl"])
      self.assertEqual(setter.call_args.args, after)
      self.assertEqual((Path(temporary) / "omarchy/keyboard-layouts").read_text(), "XKBLAYOUT=fr,us\nXKBVARIANT=,intl\n")

  def test_keyboard_save_refreshes_both_alts_for_altgr_before_reload(self):
    with tempfile.TemporaryDirectory() as temporary:
      config = Path(temporary)
      switch_path = config / "omarchy/keyboard-switch"
      switch_path.parent.mkdir(parents=True)
      switch_path.write_text("both-alts\n")
      before = ("Default", "us", [["keyboard-us", ""]])
      after_pl = ("Default", "pl", [["keyboard-pl", ""]])
      seen_during_reload = []

      def fake_run(args, **kwargs):
        if args == ["hyprctl", "reload"]:
          seen_during_reload.append(switch_path.read_text().strip())
        return ""

      with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", side_effect=[before, after_pl]), patch.object(typing.setup, "run", side_effect=fake_run), patch.object(typing, "keyboard_selection", return_value=["pl", "ru"]), patch.object(typing.setup, "live_set"):
        typing.save_keyboard(["pl", "ru"])
      self.assertEqual(seen_during_reload, ["both-alts-altgr"])
      self.assertEqual(switch_path.read_text(), "both-alts-altgr\n")

      after_us = ("Default", "us", [["keyboard-us", ""]])
      with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", side_effect=[after_pl, after_us]), patch.object(typing.setup, "run", side_effect=fake_run), patch.object(typing, "keyboard_selection", return_value=["us", "ru"]), patch.object(typing.setup, "live_set"):
        typing.save_keyboard(["us", "ru"])
      self.assertEqual(seen_during_reload, ["both-alts-altgr", "both-alts"])
      self.assertEqual(switch_path.read_text(), "both-alts\n")

  def test_keyboard_save_leaves_other_switch_modes_and_missing_file_alone(self):
    for initial in (None, "alt-shift\n", "caps\n", "none\n"):
      with self.subTest(initial=initial), tempfile.TemporaryDirectory() as temporary:
        config = Path(temporary)
        switch_path = config / "omarchy/keyboard-switch"
        if initial is not None:
          switch_path.parent.mkdir(parents=True)
          switch_path.write_text(initial)
        before = ("Default", "us", [["keyboard-us", ""]])
        after = ("Default", "pl", [["keyboard-pl", ""]])
        with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", side_effect=[before, after]), patch.object(typing.setup, "run", return_value=""), patch.object(typing, "keyboard_selection", return_value=["pl", "ru"]), patch.object(typing.setup, "live_set"):
          typing.save_keyboard(["pl", "ru"])
        if initial is None:
          self.assertFalse(switch_path.exists())
        else:
          self.assertEqual(switch_path.read_text(), initial)

  def test_keyboard_save_failure_restores_keyboard_switch(self):
    with tempfile.TemporaryDirectory() as temporary:
      config = Path(temporary)
      switch_path = config / "omarchy/keyboard-switch"
      switch_path.parent.mkdir(parents=True)
      switch_path.write_text("both-alts\n")
      before = ("Default", "us", [["keyboard-us", ""]])
      expected_override = json.loads((ROOT / "default/i18n/en/cli.json").read_text())["input.keyboardLayoutOverride"]
      with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", return_value=before), patch.object(typing.setup, "run", return_value=""), patch.object(typing, "keyboard_selection", return_value=["us"]):
        with self.assertRaises(RuntimeError) as ctx:
          typing.save_keyboard(["pl", "ru"])
      self.assertEqual(str(ctx.exception), expected_override)
      self.assertEqual(switch_path.read_text(), "both-alts\n")

  def test_other_fcitx_group_altgr_is_preserved_when_saving_keyboard_or_inputs(self):
    with tempfile.TemporaryDirectory() as temporary:
      config = Path(temporary)
      switch_path = config / "omarchy/keyboard-switch"
      switch_path.parent.mkdir(parents=True)
      switch_path.write_text("both-alts-altgr\n")
      profile_path = config / "fcitx5/profile"
      profile_path.parent.mkdir(parents=True)
      profile_path.write_text(
        "[Groups/0]\nName=Default\nDefault Layout=us\nDefaultIM=keyboard-us\n\n"
        "[Groups/0/Items/0]\nName=keyboard-us\nLayout=\n\n"
        "[Groups/1]\nName=German\nDefault Layout=de\nDefaultIM=keyboard-de\n\n"
        "[Groups/1/Items/0]\nName=keyboard-de\nLayout=\n\n"
        "[GroupOrder]\n0=Default\n1=German\n"
      )
      before = ("Default", "us", [["keyboard-us", ""]])
      after = ("Default", "us", [["keyboard-us", ""]])
      with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", side_effect=[before, after]), patch.object(typing.setup, "run", return_value=""), patch.object(typing, "keyboard_selection", return_value=["us", "ru"]), patch.object(typing.setup, "live_set"):
        typing.save_keyboard(["us", "ru"])
      self.assertEqual(switch_path.read_text(), "both-alts-altgr\n")

      with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", return_value=before), patch.object(typing.setup, "available_methods", return_value=[["mozc", "Mozc"]]), patch.object(typing, "set_inputs"), patch.object(typing.setup, "font_default"), patch.object(typing.setup, "run") as run:
        typing.save_inputs(["mozc"])
      self.assertEqual(switch_path.read_text(), "both-alts-altgr\n")
      run.assert_not_called()

  def test_removing_altgr_from_current_group_does_not_leak_stale_profile_entry(self):
    with tempfile.TemporaryDirectory() as temporary:
      config = Path(temporary)
      switch_path = config / "omarchy/keyboard-switch"
      switch_path.parent.mkdir(parents=True)
      switch_path.write_text("both-alts-altgr\n")
      profile_path = config / "fcitx5/profile"
      profile_path.parent.mkdir(parents=True)
      profile_path.write_text(
        "[Groups/0]\nName=Default\nDefault Layout=de\nDefaultIM=keyboard-de\n\n"
        "[Groups/0/Items/0]\nName=keyboard-de\nLayout=\n\n"
        "[Groups/1]\nName=Plain\nDefault Layout=us\nDefaultIM=keyboard-us\n\n"
        "[Groups/1/Items/0]\nName=keyboard-us\nLayout=\n\n"
        "[GroupOrder]\n0=Default\n1=Plain\n"
      )
      before = ("Default", "de", [["keyboard-de", ""]])
      after = ("Default", "us", [["keyboard-us", ""]])
      with patch.dict(os.environ, {"XDG_CONFIG_HOME": temporary}), patch.object(typing.setup, "live_group", side_effect=[before, after]), patch.object(typing.setup, "run", return_value=""), patch.object(typing, "keyboard_selection", return_value=["us", "ru"]), patch.object(typing.setup, "live_set"):
        typing.save_keyboard(["us", "ru"])
      self.assertEqual(switch_path.read_text(), "both-alts\n")


if __name__ == "__main__":
  unittest.main()
