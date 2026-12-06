-- The Copilot key (Super+Shift+F23) approves a face scan. Bound here it reaches
-- no window, so it never ends up in a password field, locked or not, and the
-- polkit dialog hears it through the shell. Root reads the key from the
-- keyboard itself (omarchy-face-key), so this binding only drives the dialog.
o.rebind("SUPER + SHIFT + code:201", "Confirm with your face", { ipc = "polkit.faceKey" }, { locked = true })

-- The key still opens the Omarchy menu, now as it comes back up, unless the
-- press answered a face prompt (omarchy-face-key keeps its pressed mark until
-- a moment after the release) or a polkit dialog is up. Not while locked, so
-- the menu never waits behind the lock screen.
o.bind("SUPER + SHIFT + code:201", "Omarchy menu",
  '[ -e /run/omarchy-face-key/pressed ] || hyprctl layers | grep -q "namespace: omarchy-polkit" || omarchy-menu toggle root',
  { release = true, transparent = true, ignore_mods = true, non_consuming = true })
