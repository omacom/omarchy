-- The Copilot key (Super+Shift+F23) approves a face scan. Bound here it reaches
-- no window, so it never ends up in a password field, locked or not, and the
-- polkit dialog hears it through the shell. Root reads the key from the
-- keyboard itself (omarchy-face-key), so this binding only drives the dialog.
o.rebind("SUPER + SHIFT + code:201", "Confirm with your face", { ipc = "polkit.faceKey" }, { locked = true })
