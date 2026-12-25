-- Read by default/hypr/workspace-modes.lua. Images are in titlebar/.
return {
  height = 26,
  bar_image = "bar",
  bar_image_inactive = "bar-inactive",
  config = {
    bar_color = "rgb(9a90ec)",
    col = { text = "rgb(2d2173)" },
    bar_text_font = "Omadore 64",
    bar_text_size = 16,
    bar_text_align = "left",
    bar_padding = 5,
    bar_button_padding = 6,
  },
  buttons = {
    { shape = "close", image = "close", size = 18 },
    { shape = "maximize", image = "maximize", size = 18 },
    { shape = "minimize", image = "minimize", size = 18 },
  },
}
