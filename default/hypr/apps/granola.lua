-- Granola's floating meeting indicator (Nub) manages its own frameless geometry.
o.window({ class = "^(granola|Granola)$", title = "^Nub$" }, {
  float = true,
  pin = true,
  border_size = 0,
  no_initial_focus = true,
  no_blur = true,
  no_shadow = true,
  no_dim = true,
})
