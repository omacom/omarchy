-- The keyboard layout picked at install time. The installer and first-boot
-- setup persist it to /etc/vconsole.conf, so Hyprland reads it from there
-- instead of rewriting every user's config.

local keyboard = {}

local function read_values(path)
  local values = {}
  local file = io.open(path, "r")
  if not file then
    return values
  end

  for line in file:lines() do
    local key, value = line:match("^%s*([%w_]+)%s*=%s*(.-)%s*$")
    if key and value then
      value = value:gsub("%s+#.*$", "")
      value = value:gsub('^"(.*)"$', "%1")
      value = value:gsub("^'(.*)'$", "%1")
      values[key] = value
    end
  end

  file:close()
  return values
end

function keyboard.selected()
  local paths = require("default.hypr.paths")
  local values = read_values(paths.config_home .. "/omarchy/keyboard-layouts")
  if values.XKBLAYOUT then return values end
  return keyboard.installed()
end

function keyboard.vconsole()
  return read_values("/etc/vconsole.conf")
end

-- Choices whose console keymap is plain US but whose desktop layout is not:
-- Korean keeps US letters, and Lao is non-Latin, so US still leads. Korean
-- installs take kr104, which adds Right Alt and Right Ctrl as 한/영 and 한자;
-- plain kr is what earlier installs saved.
local desktop_overrides = { kr = true, ["kr:kr104"] = true, la = true }

function keyboard.installed()
  local values = keyboard.vconsole()
  local override = read_values("/etc/omarchy/input-method").XKB_LAYOUT
  if desktop_overrides[override]
    and (values.XKBLAYOUT or "us") == "us"
    and (values.XKBVARIANT or "") == "" then
    values.XKBLAYOUT, values.XKBVARIANT = override:match("^([^:]*):?(.*)$")
  end
  return values
end

-- Japanese (JIS) keyboards put +, ^, and the Henkan/Muhenkan keys where US
-- keyboards don't, so a few defaults only apply when that layout leads.
function keyboard.jis()
  local layout = keyboard.selected().XKBLAYOUT or "us"
  return layout:match("^[^,]*") == "jp"
end

-- Hyprland matches a keysym bind against what a key types without Shift, so a
-- bind on / never fires on the layouts below, which type / only with Shift.
-- They put punctuation on the key US types / on, so bind that key instead.
-- Period has the same problem on the French-derived layouts.
local needs_shift = {
  SLASH = { code = 61, layouts = " at az ba be cd ch cz de dk dz ee es fi fo fr hr hu it latam me ml no pt rs se si sk sn tg tr " },
  PERIOD = { code = 60, layouts = " be cd dz fr ml sn tg " },
}

-- Variants that move the letters around can put one on that key: F on bépo.
local function moves_letters(variant)
  return variant:find("dvorak") or variant:find("bepo") or variant:find("colemak") or variant:find("neo") or variant:find("workman")
end

function keyboard.key(keysym)
  local selected = keyboard.selected()
  local layout = (selected.XKBLAYOUT or "us"):match("^[^,]*")
  local variant = (selected.XKBVARIANT or ""):match("^[^,]*")
  local symbol = needs_shift[keysym]

  if symbol and symbol.layouts:find(" " .. layout .. " ", 1, true) and not moves_letters(variant)
    and (layout ~= "rs" or (variant:match("^latin") and not variant:match("^latinunicode"))) then
    return "code:" .. symbol.code
  end

  return keysym
end

-- Whether Right Alt is AltGr on any layout the user types with: one in
-- Hyprland's list, or a Fcitx 5 keyboard-* entry, which switches layouts while
-- Hyprland stays on its first. XKB itself says what each layout puts on Right
-- Alt, so no list of AltGr layouts has to be kept up to date.
function keyboard.altgr()
  local paths = require("default.hypr.paths")
  local selected = keyboard.selected()
  local variants, layouts = {}, {}
  for variant in ((selected.XKBVARIANT or "") .. ","):gmatch("([^,]*),") do
    variants[#variants + 1] = variant
  end
  for layout in ((selected.XKBLAYOUT or "us") .. ","):gmatch("([^,]*),") do
    layouts[#layouts + 1] = { layout, variants[#layouts + 1] or "" }
  end

  local profile = io.open(paths.config_home .. "/fcitx5/profile", "r")
  if profile then
    for name in profile:read("a"):gmatch("Name%s*=%s*keyboard%-(%S+)") do
      layouts[#layouts + 1] = { name:match("^([^-]*)%-?(.*)$") }
    end
    profile:close()
  end

  -- Only names XKB could know pass, since they end up on a command line.
  -- Plain US never maps Right Alt to AltGr, so skip xkbcli when nothing else
  -- is configured, and deduplicate entries shared between Hyprland and Fcitx.
  local commands, seen = {}, {}
  for _, entry in ipairs(layouts) do
    local key = entry[1] .. "\0" .. entry[2]
    if not seen[key] and not (entry[1] == "us" and entry[2] == "") and entry[1]:match("^[%w_]+$") and entry[2]:match("^[%w_-]*$") then
      seen[key] = true
      table.insert(commands, "xkbcli compile-keymap --layout " .. entry[1] .. " --variant '" .. entry[2] .. "' </dev/null 2>/dev/null")
    end
  end
  if #commands == 0 then
    return false
  end
  local pipe = io.popen(table.concat(commands, "; "), "r")
  local keymaps = pipe and pipe:read("a") or ""
  if pipe then
    pipe:close()
  end
  return keymaps:find("key <RALT>%s*{[^}]*ISO_Level3_Shift") ~= nil
end

-- X11 keycodes are evdev codes plus 8. Plain US uses this built-in table with
-- no subprocess; other layouts compile once via xkbcli and cache the result.
local us_keycode_keysyms = {
  [10] = "1", [11] = "2", [12] = "3", [13] = "4", [14] = "5",
  [15] = "6", [16] = "7", [17] = "8", [18] = "9", [19] = "0",
  [9] = "ESCAPE", [22] = "BACKSPACE", [23] = "TAB", [36] = "RETURN",
  [65] = "SPACE", [66] = "CAPS_LOCK",
  [24] = "Q", [25] = "W", [26] = "E", [27] = "R", [28] = "T", [29] = "Y", [30] = "U", [31] = "I", [32] = "O", [33] = "P",
  [38] = "A", [39] = "S", [40] = "D", [41] = "F", [42] = "G", [43] = "H", [44] = "J", [45] = "K", [46] = "L",
  [52] = "Z", [53] = "X", [54] = "C", [55] = "V", [56] = "B", [57] = "N", [58] = "M",
  [20] = "MINUS", [21] = "EQUAL",
  [34] = "BRACKETLEFT", [35] = "BRACKETRIGHT",
  [47] = "SEMICOLON", [48] = "APOSTROPHE", [49] = "GRAVE", [51] = "BACKSLASH",
  [59] = "COMMA", [60] = "PERIOD", [61] = "SLASH",
}

local keycode_keysym_cache = {}

function keyboard.keycode_keysyms(layout, variant, options)
  layout = (type(layout) == "string" and layout or ""):match("^%s*([^,%s]*)") or ""
  variant = (type(variant) == "string" and variant or ""):match("^%s*([^,%s]*)") or ""
  if layout == "" then
    layout = "us"
  end

  options = type(options) == "string" and options or ""

  if layout == "us" and variant == "" and options == "" then
    return us_keycode_keysyms
  end

  local cache_key = layout .. "\0" .. variant .. "\0" .. options
  if keycode_keysym_cache[cache_key] then
    return keycode_keysym_cache[cache_key]
  end

  local map = {}
  keycode_keysym_cache[cache_key] = map

  if not layout:match("^[%w_]+$") or not variant:match("^[%w_-]*$") or not options:match("^[%w_:,%-]*$") then
    return map
  end

  local pipe = io.popen("xkbcli compile-keymap --layout " .. layout .. " --variant '" .. variant .. "' --options '" .. options .. "' </dev/null 2>/dev/null", "r")
  if not pipe then
    return map
  end
  local keymap = pipe:read("a") or ""
  pipe:close()

  local keycodes_block = keymap:match("xkb_keycodes[^{]*{(.-)\n};")
  local symbols_block = keymap:match("xkb_symbols[^{]*{(.-)\n};")
  if not keycodes_block or not symbols_block then
    return map
  end

  local name_to_code = {}
  for name, code in keycodes_block:gmatch("<([^>]+)>%s*=%s*(%d+)%s*;") do
    name_to_code[name] = tonumber(code)
  end
  for alias, target in keycodes_block:gmatch("alias%s+<([^>]+)>%s*=%s*<([^>]+)>%s*;") do
    if name_to_code[target] and not name_to_code[alias] then
      name_to_code[alias] = name_to_code[target]
    end
  end

  for name, body in symbols_block:gmatch("key%s+<([^>]+)>%s*(%b{})") do
    local code = name_to_code[name]
    if code then
      local first_sym = body:match("symbols%[Group1%]%s*=%s*%[%s*([^,%]%s]+)")
        or body:match("symbols%[1%]%s*=%s*%[%s*([^,%]%s]+)")
        or body:match("%[%s*([^,%]%s]+)")
      if first_sym and first_sym ~= "NoSymbol" then
        map[code] = first_sym:upper()
      end
    end
  end

  return map
end

return keyboard
