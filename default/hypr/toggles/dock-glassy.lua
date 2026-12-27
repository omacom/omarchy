-- The dock's shelf: the shell draws it see-through and asks Hyprland to blur
-- behind it while it shows. This turns blur on and cuts it to what is drawn.
require("default.hypr.glass")()

hl.layer_rule({
  match = { namespace = "^omarchy-dock$" },
  ignore_alpha = 0.3,
})
