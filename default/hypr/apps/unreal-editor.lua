-- Unreal Editor's untitled floating XWayland notification popups (e.g. Fab
-- download progress toasts) raise all open notifications on every FOCUS_GAINED
-- event, looping with Hyprland's focus_on_activate and freezing both the editor
-- and compositor.
o.window({
  class = "^UnrealEditor$",
  title = "^$",
  xwayland = true,
  float = true,
}, {
  no_initial_focus = true,
  focus_on_activate = false,
})
