-- Avoid overly wide single-window layouts on wide screens.
-- special:qconsole pins layout = "scrolling" in qconsole.lua so this clamp,
-- which Hyprland 0.57.2 applies in the shared target layer to any layout that
-- leaves a window's visual box empty, cannot reshape its 2:1 panel into a
-- square.
hl.config({
  layout = {
    single_window_aspect_ratio = { 1, 1 },
  },
})
