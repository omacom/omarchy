-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/

-- Honor native maximize requests for every app: clients with their own frame
-- (GTK, X11 CSD, Electron) then redraw to the full compositor area instead of
-- leaving a gap inside the compositor border. Only Chromium browsers keep the
-- request suppressed: Hyprland takes any maximize request as a toggle, so
-- Chrome's request to return to "maximized" after leaving fullscreen (F11)
-- would maximize a normal window.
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
