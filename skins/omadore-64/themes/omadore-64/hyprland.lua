local active_border_color = "rgb(9a90ec)"
local inactive_border_color = "rgb(8c8c8c)"

hl.config({
  general = {
    border_size = 2,
    gaps_in = 4,
    -- Clear of the border around the screen, which has the bar in it below.
    gaps_out = { top = 56, right = 56, bottom = 8, left = 56 },
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  decoration = {
    rounding = 0,
    shadow = { enabled = true, range = 0, render_power = 4, offset = "9 9", color = "rgba(00000073)" },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})
