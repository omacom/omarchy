local active_border_color = "rgb(ffffff)"
local inactive_border_color = "rgb(ffffff)"

hl.config({
  general = {
    border_size = 2,
    gaps_in = 2,
    gaps_out = 4,
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  decoration = {
    rounding = 0,
    shadow = { enabled = false },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})
