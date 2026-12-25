local active_border_color = "rgb(bbbbbb)"
local inactive_border_color = "rgb(dddddd)"

hl.config({
  general = {
    border_size = 2,
    gaps_in = 4,
    gaps_out = 8,
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  decoration = {
    rounding = 0,
    shadow = { enabled = true, range = 2, render_power = 4, offset = { 2, 2 }, color = "rgba(00000066)" },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})
