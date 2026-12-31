-- Logos Bible Study under Wine. Its menus are untitled XWayland windows that
-- draw their own soft shadow, so blurring behind them frames each in a dark box.
-- popups_ignorealpha in glass.lua only covers native Wayland popups.
-- The main window has a title and keeps its blur.
o.window({ class = "^logos\\.exe$", title = "^$" }, { no_blur = true })
