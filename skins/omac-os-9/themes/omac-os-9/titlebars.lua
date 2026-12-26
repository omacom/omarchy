-- Read by default/hypr/workspace-modes.lua. Images are in titlebar/.
return {
  height = 22,
  bar_image = "bar",
  bar_image_inactive = "bar-inactive",
  config = {
    bar_color = "rgb(cccccc)",
    bar_text_plate = "rgb(cccccc)",
    bar_text_plate_padding = 8,
    col = { text = "rgb(000000)", text_inactive = "rgb(777777)" },
    bar_text_font = "ChicagoFLF",
    bar_text_size = 12,
    bar_text_align = "center",
    bar_padding = 5,
    bar_button_padding = 5,
  },
  buttons = {
    { shape = "close", image = "close", size = 13, align = "left" },
    { shape = "minimize", image = "shade", size = 13 },
    { shape = "maximize", image = "zoom", size = 13 },
  },
}
