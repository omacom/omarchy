-- The Copilot key (Super+Shift+F23) approves a face scan. Bound here it reaches
-- no window, so it never ends up in a password field, locked or not, and the
-- polkit dialog hears it through the shell. Root reads the key from the
-- keyboard itself (omarchy-face-key), so this binding only drives the dialog.
o.rebind("SUPER + SHIFT + code:201", "Confirm with your face", { ipc = "polkit.faceKey" }, { locked = true })

-- A tap still opens the Omarchy menu, as the key comes back up. The shell's
-- global shortcut acts on a press only, so a release runs the command. Not
-- when the press answered a face prompt (omarchy-face-key keeps its pressed
-- mark until a moment after the release), when a polkit dialog is up, or when
-- the key was held for another key, as in Super + Shift + 6, which Hyprland
-- tells by skipping a release bind that isn't transparent. Not while locked,
-- so the menu never waits behind the lock screen.
local function menu_after_tap()
  local pressed = io.open("/run/omarchy-face-key/pressed", "r")
  if pressed then
    pressed:close()
    return
  end
  for _, layer in ipairs(hl.get_layers() or {}) do
    if layer.namespace == "omarchy-polkit" then
      return
    end
  end
  hl.exec_cmd("omarchy-menu toggle root")
end

o.bind_commands[menu_after_tap] = "omarchy-menu toggle root"
o.bind("SUPER + SHIFT + code:201", "Omarchy menu", menu_after_tap, { release = true, ignore_mods = true, non_consuming = true })
