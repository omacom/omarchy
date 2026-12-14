-- Fcitx5 XWayland/XIM popups (preedit, candidate list, layout indicator)
-- should float without stealing focus or inheriting borders and animations.
o.window({ class = "^fcitx$", xwayland = true }, {
  float = true,
  no_focus = true,
  no_initial_focus = true,
  no_anim = true,
  border_size = 0,
  no_shadow = true,
})
