-- Run outside Hyprland so compiling a personal keymap cannot block a reload.
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local request, layout, variant, options = ...
local altgr, reassigned = require("default.hypr.keyboard").right_alt_roles({
  XKBLAYOUT = layout, XKBVARIANT = variant, XKBOPTIONS = options,
})

-- Only the numeric request and two booleans cross back into compositor Lua.
os.execute(("hyprctl eval 'if o.apply_right_alt then o.apply_right_alt(%d, %s, %s) end'"):format(request, altgr, reassigned))
