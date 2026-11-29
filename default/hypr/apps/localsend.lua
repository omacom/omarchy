-- Float LocalSend and fzf file picker.
local localsend = "(org\\.localsend\\.)?localsend(_app)?"
o.window("Share", { float = true, center = true })
o.window(localsend, { float = true, center = true, size = { "min(1100,monitor_w*0.64)", "min(700,monitor_h*0.68)" } })
o.transparent_window(localsend)
