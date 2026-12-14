-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/

-- Hyprland reports every app as maximized and takes any maximize request as a
-- toggle, so a browser asking to return to "maximized" after leaving fullscreen
-- would maximize a normal window. Suppress it only for the browsers that do
-- this: every other app keeps its own maximize button and header double-click.
o.window(o.chromium_browsers, { suppress_event = "maximize" })

-- Fix some dragging issues with XWayland.
o.window(
  {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },
  { no_focus = true }
)

-- App-specific tweaks and terminal tags.
require("default.hypr.apps")

-- Terminals (including TUIs) and these desktop apps opt in to transparency.
o.transparent_window({ tag = "terminal" })
o.transparent_window("(omawrite|1[pP]assword|com\\.onepassword\\.OnePassword|org\\.gnome\\.Nautilus|folio)")

-- The transparency hotkey opts otherwise opaque windows in with this tag.
o.transparent_window({ tag = "transparent" })
