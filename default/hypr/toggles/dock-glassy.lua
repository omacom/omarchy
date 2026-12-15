-- The dock's shelf: the shell draws it see-through, and Hyprland blurs what
-- is behind it.
require("default.hypr.glass")({ popups = false })

hl.layer_rule({
  match = { namespace = "^omarchy-dock$" },
  blur = true,
  ignore_alpha = 0.3,
})
