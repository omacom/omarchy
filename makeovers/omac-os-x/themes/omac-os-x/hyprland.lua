local active_border_color = "rgb(b0b0b0)"
local inactive_border_color = "rgb(c8c8c8)"

hl.config({
  general = {
    border_size = 1,
    gaps_in = 6,
    gaps_out = 12,
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  decoration = {
    rounding = 8,
    shadow = { enabled = true, range = 24, render_power = 3, offset = { 0, 8 }, color = "rgba(00000059)" },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})
