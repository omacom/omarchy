local M = {}

-- Cursor accepts JSON with comments and trailing commas. Parse the whole file
-- so a commented-out rule or a rule in a malformed file cannot enable routing.
local function parse_jsonc(source)
  local pos = source:sub(1, 3) == "\239\187\191" and 4 or 1
  local null = {}
  local escapes = { ['"'] = '"', ['\\'] = '\\', ['/'] = '/', b = '\b', f = '\f', n = '\n', r = '\r', t = '\t' }

  local function skip()
    while true do
      pos = (source:match("^[ \r\n\t]*()", pos))
      local prefix = source:sub(pos, pos + 1)
      if prefix == "//" then
        pos = source:find("[\r\n]", pos + 2) or #source + 1
      elseif prefix == "/*" then
        local close = assert(source:find("*/", pos + 2, true), "unfinished comment")
        pos = close + 2
      else
        return
      end
    end
  end

  local function take(token)
    skip()
    if source:sub(pos, pos + #token - 1) == token then
      pos = pos + #token
      return true
    end
    return false
  end

  local function hex_escape()
    local hex = assert(source:match("^([%da-fA-F][%da-fA-F][%da-fA-F][%da-fA-F])", pos), "invalid Unicode escape")
    pos = pos + 4
    return tonumber(hex, 16)
  end

  local function read_string()
    assert(take('"'), "expected string")
    local parts = {}
    while true do
      local start = pos
      while (source:byte(pos) or 0) >= 32 and source:byte(pos) ~= 34 and source:byte(pos) ~= 92 do
        pos = pos + 1
      end
      parts[#parts + 1] = source:sub(start, pos - 1)
      local char = source:sub(pos, pos)
      pos = pos + 1
      if char == '"' then
        return table.concat(parts)
      end
      assert(char == '\\', "invalid string")
      local escape = source:sub(pos, pos)
      pos = pos + 1
      if escape == "u" then
        local code = hex_escape()
        if code >= 0xD800 and code <= 0xDBFF then
          assert(source:sub(pos, pos + 1) == "\\u", "missing low surrogate")
          pos = pos + 2
          local low = hex_escape()
          assert(low >= 0xDC00 and low <= 0xDFFF, "invalid low surrogate")
          code = 0x10000 + (code - 0xD800) * 1024 + low - 0xDC00
        end
        assert(code < 0xD800 or code > 0xDFFF, "unexpected surrogate")
        parts[#parts + 1] = utf8.char(code)
      else
        parts[#parts + 1] = assert(escapes[escape], "invalid string escape")
      end
    end
  end

  local read_value

  local function read_collection(object, depth)
    local values = {}
    local close = object and "}" or "]"
    while not take(close) do
      if object then
        local key = read_string()
        assert(values[key] == nil and take(":"), "invalid or duplicate object key")
        values[key] = read_value(depth)
      else
        values[#values + 1] = read_value(depth)
      end
      if not take(",") then
        assert(take(close), "expected collection end")
        break
      end
    end
    return values
  end

  function read_value(depth)
    assert(depth < 64, "JSON nesting limit")
    skip()
    if source:sub(pos, pos) == '"' then return read_string() end
    if take("{") then return read_collection(true, depth + 1) end
    if take("[") then return read_collection(false, depth + 1) end
    if take("true") then return true end
    if take("false") then return false end
    if take("null") then return null end

    local integer = assert(source:match("^%-?%d+", pos), "expected JSON value")
    assert(not integer:match("^%-?0%d"), "invalid leading zero")
    pos = pos + #integer
    local fraction = source:match("^%.%d+", pos) or ""
    pos = pos + #fraction
    local exponent = source:match("^[eE][+-]?%d+", pos) or ""
    pos = pos + #exponent
    return assert(tonumber(integer .. fraction .. exponent), "invalid number")
  end

  assert(take("["), "expected keybinding array")
  local bindings = {}
  while not take("]") do
    assert(take("{"), "expected keybinding object")
    bindings[#bindings + 1] = read_collection(true, 1)
    if not take(",") then
      assert(take("]"), "expected array end")
      break
    end
  end
  skip()
  assert(pos > #source, "unexpected trailing input")
  return bindings
end

local function bindings_match(source, rules)
  local ok, bindings = pcall(parse_jsonc, source)
  if not ok then return false end

  local found = {}
  for _, binding in ipairs(bindings) do
    if type(binding.key) == "string" then
      local key = binding.key:lower():match("^%s*(.-)%s*$"):gsub("%s*%+%s*", "+")
      local chord = key:match("^%S+")
      local rule = chord and rules[chord]
      if rule then
        for field, value in pairs(binding) do
          if field ~= "key" and value ~= rule[field] then return false end
        end
        if binding.key ~= rule.key or binding.command ~= rule.command or binding.when ~= rule.when then
          return false
        end
        found[chord] = true
      end
    end
  end
  for key in pairs(rules) do
    if not found[key] then return false end
  end
  return true
end

local function read_file(path)
  local file = io.open(path, "rb")
  if not file then return nil end
  local content = file:read("*a")
  file:close()
  return content
end

function M.validator(keybindings_path, rules_path)
  local rules, last_content, last_result
  return function()
    if not rules then
      local source = read_file(rules_path)
      local ok, parsed = pcall(parse_jsonc, source)
      if not ok or #parsed == 0 then return false end
      rules = {}
      for _, rule in ipairs(parsed) do
        rules[rule.key] = rule
      end
    end

    local content = read_file(keybindings_path)
    if not content then return false end
    if content ~= last_content then
      last_content = content
      last_result = bindings_match(content, rules)
    end
    return last_result
  end
end

return M
