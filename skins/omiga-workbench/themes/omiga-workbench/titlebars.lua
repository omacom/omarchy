-- Read by default/hypr/workspace-modes.lua. Images are in titlebar/. The two
-- on the right send a window behind the others and bring it in front.
return {
  height = 20,
  bar_image = "bar",
  bar_image_inactive = "bar-inactive",
  config = {
    bar_color = "rgb(ffffff)",
    bar_text_plate = "rgb(ffffff)",
    bar_text_plate_padding = 6,
    col = { text = "rgb(0055aa)" },
    bar_text_font = "MicroKnight",
    bar_text_size = 16,
    bar_padding = 0,
    bar_button_padding = 0,
  },
  buttons = {
    { shape = "close", image = "close", size = 20, align = "left" },
    { shape = "front", image = "front", size = 20 },
    { shape = "back", image = "back", size = 20 },
  },
}
