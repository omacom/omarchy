-- Define terminal tag so themes and bindings can single terminals out. Omarchy
-- launches TUIs and its own terminal windows under dedicated app-ids
-- (org.omarchy.btop, org.omarchy.terminal, TUI.float, ...), so match those too.
-- The class is matched in full, so foot's other app-id needs spelling out.
o.window(
  "(Alacritty|kitty|com.mitchellh.ghostty|foot|org\\.codeberg\\.dnkl\\.foot|wezterm|org\\.omarchy\\..*|TUI\\..*)",
  { tag = "+terminal" }
)

-- Apps whose embedded terminal shares a window with editor or chat fields.
-- Zed's Linux keymap binds Ctrl+Insert and Shift+Insert in the editor, project
-- panel, and terminal, and its Wayland app IDs come from
-- ReleaseChannel::app_id, with a Development suffix for dev builds. T3 Code
-- accepts them in its terminal and chat. Add other verified classes with
-- o.window("<class>", { tag = "+embedded-terminal" }).
o.window(
  "^(dev\\.zed\\.Zed(-(Dev|Nightly|Preview))?|com\\.t3tools\\.T3Code(\\.Development)?)$",
  { tag = "+embedded-terminal" }
)
