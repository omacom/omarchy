-- Hermes Desktop's frameless HUD manages its own geometry. The packaged build
-- reports the class "Hermes", and builds that set a desktop name report the
-- reverse-DNS app id, so match both to keep the HUD bare either way.
o.window({ class = "^(Hermes|com\\.nousresearch\\.hermes)$", title = "^Hermes HUD$" }, {
  float = true,
  border_size = 0,
})
