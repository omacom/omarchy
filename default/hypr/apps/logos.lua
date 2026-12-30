-- Logos Bible Study under Wine. Its menus and dialogs are XWayland windows that
-- draw their own soft shadow, so blurring behind them frames each in a dark box.
-- popups_ignorealpha in glass.lua only covers native Wayland popups.
o.window("^logos\\.exe$", { no_blur = true })
