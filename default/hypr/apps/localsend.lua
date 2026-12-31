-- Float LocalSend and fzf file picker.
local localsend = "(org\\.localsend\\.)?localsend(_app)?"
o.window("Share", { float = true, center = true })
-- Keep it on a screen smaller than the size it asks for.
o.window(localsend, { float = true, center = true, size = { "min(1100,monitor_w*0.9)", "min(700,monitor_h*0.9)" } })
o.transparent_window(localsend)
