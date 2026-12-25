-- Read by default/hypr/workspace-modes.lua. Images are in titlebar/.
return {
  height = 20,
  bar_image = "bar",
  bar_image_inactive = "bar-inactive",
  config = {
    bar_color = "rgb(000080)",
    col = { text = "rgb(ffffff)", text_inactive = "rgb(c0c0c0)" },
    bar_text_font = "Liberation Sans",
    bar_text_size = 12,
    bar_text_weight = "bold",
    bar_padding = 3,
    bar_button_padding = 0,
  },
  buttons = {
    { shape = "close", image = "close", size = 16 },
    { shape = "maximize", image = "maximize", size = 16 },
    { shape = "minimize", image = "minimize", size = 16 },
  },
}
