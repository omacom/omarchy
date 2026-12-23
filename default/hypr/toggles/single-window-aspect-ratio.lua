-- Avoid overly wide single-window layouts on wide screens.
-- special:qconsole pins layout = "master" in qconsole.lua so this global
-- dwindle clamp does not reshape its 2:1 panel into a square.
hl.config({
  layout = {
    single_window_aspect_ratio = { 1, 1 },
  },
})
