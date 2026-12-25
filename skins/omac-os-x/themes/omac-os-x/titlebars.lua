-- Read by default/hypr/workspace-modes.lua. Images are in titlebar/.
return {
  height = 22,
  bar_image = "bar",
  bar_image_inactive = "bar-inactive",
  config = {
    bar_color = "rgb(ebebeb)",
    col = { text = "rgb(000000)", text_inactive = "rgb(8a8a8a)" },
    bar_text_font = "Adwaita Sans",
    bar_text_size = 13,
    bar_text_align = "center",
    bar_padding = 8,
    bar_button_padding = 7,
  },
  buttons = {
    { shape = "close", image = "close", image_inactive = "inactive", size = 14, align = "left" },
    { shape = "minimize", image = "minimize", image_inactive = "inactive", size = 14, align = "left" },
    { shape = "maximize", image = "zoom", image_inactive = "inactive", size = 14, align = "left" },
  },
}
