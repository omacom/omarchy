-- Floating windows.
o.window({ tag = "floating-window" }, { float = true })
o.window({ tag = "floating-window" }, { center = true })
o.window({ tag = "floating-window" }, { size = { 875, 600 } })

o.window(
  "(org.omarchy.btop|org.omarchy.terminal|org.omarchy.bash|org.codeberg.dnkl.foot|org.gnome.NautilusPreviewer|org.gnome.Papers|Omarchy|About|TUI.float)",
  {
    tag = "+floating-window",
  }
)

-- The portal only ever shows dialogs — file pickers, screen shares, permission
-- prompts — so every one of its windows belongs in the floating treatment,
-- whatever the app that asked for it titled it.
o.window("xdg-desktop-portal-gtk", { tag = "+floating-window" })
o.window({
  class = "(sublime_text|DesktopEditors|org.gnome.Nautilus)",
  title = "^(Open.*Files?|Open [F|f]older.*|Save.*Files?|Save.*As|Save|All Files|.*wants to [open|save].*|[C|c]hoose.*)",
}, { tag = "+floating-window" })

-- The About fastfetch layout needs more columns than the standard float provides.
-- This size only covers the first launch: omarchy-launch-about measures the
-- rendered content, remembers the size that hugs it, and applies that as its own
-- rule before every later launch.
o.window("org.omarchy.about", { float = true })
o.window("org.omarchy.about", { center = true })
o.window("org.omarchy.about", { size = { 920, 480 } })

-- Files' Space preview floats over the file manager, at the size it picks
-- to fit the screen.
o.window("folio-preview", { float = true })

-- Files is the file chooser other apps get through the portal (see
-- hyprland-portals.conf), and its dialogs float as the GTK ones did.
o.window("folio-chooser", { tag = "+floating-window" })
-- Choosers must also sit ABOVE popped (pinned) floating windows: Hyprland
-- stacks pinned floats above unpinned ones regardless of focus, so an
-- unpinned chooser maps invisible behind the popped browser that asked for
-- it, even while it holds keyboard focus. stay_focused + focus_on_activate
-- keep keyboard focus against the caller re-activating itself after the
-- async portal round-trip.
o.window("folio-chooser", { pin = true, stay_focused = true, focus_on_activate = true })
o.window("xdg-desktop-portal-gtk", { pin = true, stay_focused = true, focus_on_activate = true })

o.window("omacalc", { float = true })

-- A screensaver being looked at (omarchy agent look screensaver) stays out of
-- the way of whoever is working.
o.window("org.omarchy.screensaver-look", { float = true })
o.window("org.omarchy.screensaver-look", { no_initial_focus = true })

-- Omaview sizes its window to the picture or video it opens, so it floats and
-- centers without the standard float's fixed size.
o.window("omaview", { float = true })
o.window("omaview", { center = true })
o.window("omaview", { no_anim = true })

-- Popped window rounding.
o.window({ tag = "pop" }, { rounding = 8 })

-- Prevent idle while open.
o.window({ tag = "noidle" }, { idle_inhibit = "always" })
