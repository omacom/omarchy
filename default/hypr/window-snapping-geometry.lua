-- The geometry of window snapping (window-snapping.lua):
-- pure functions, no Hyprland calls, so every rule can be checked on its own
-- (test/shell.d/hyprland-floating-workspaces-test.sh). Coordinates are logical
-- pixels.
--
-- A tile is one of: "left", "right", "top-left", "top-right", "bottom-left",
-- "bottom-right", or "max". Internally it is a horizontal part (left/right)
-- and a vertical part (top/bottom/none).

local G = {}

-- KWin's quick-tile zones, measured against the usable area (below the bar).
local SIDE = 20      -- px from a side edge: a half
local TOP = 5        -- px from the top edge: maximize
local CORNER = 0.25  -- of the height, at the top or bottom of a side edge: a quarter

local function round(v)
  return math.floor(v + 0.5)
end

local function parts(tile)
  if not tile or tile == "max" then
    return nil, nil
  end
  local h = tile:match("left") or tile:match("right")
  local v = tile:match("top") or tile:match("bottom")
  return h, v
end

-- A monitor's place in the layout: its logical size, scale and rotation
-- applied. monitor: Hyprland's, or { x, y, width, height, scale, transform,
-- reserved = { left, top, right, bottom } }.
function G.box(monitor)
  local w, h = monitor.width / monitor.scale, monitor.height / monitor.scale
  if monitor.transform % 2 == 1 then
    w, h = h, w
  end
  return { x = monitor.x, y = monitor.y, w = w, h = h }
end

-- The part of a monitor windows may use: all but what the bar and other
-- panels reserve.
function G.usable(monitor)
  local box, r = G.box(monitor), monitor.reserved
  return { x = box.x + r.left, y = box.y + r.top, w = box.w - r.left - r.right, h = box.h - r.top - r.bottom }
end

-- The box a tile fills, outer edges included (border, titlebar), with gaps like
-- tiled windows: `outer` from the usable area's edges, twice `inner` between
-- two tiles. "max" is the whole usable area, as Hyprland maximizes. Edges are
-- rounded, not sizes, so neighbours meet exactly, and a usable area need not
-- be whole pixels (1366 px at scale 1.25).
-- gaps: { outer = { left, top, right, bottom }, inner = number }
function G.tile_box(area, tile, gaps)
  local left, right, top, bottom = area.x, area.x + area.w, area.y, area.y + area.h
  if tile ~= "max" then
    local go, gi = gaps.outer, gaps.inner
    left, right, top, bottom = left + go.left, right - go.right, top + go.top, bottom - go.bottom
    local h, v = parts(tile)
    local xm, ym = (left + right) / 2, (top + bottom) / 2
    if h == "left" then right = xm - gi elseif h == "right" then left = xm + gi end
    if v == "top" then bottom = ym - gi elseif v == "bottom" then top = ym + gi end
  end
  left, right, top, bottom = round(left), round(right), round(top), round(bottom)
  return { x = left, y = top, w = right - left, h = bottom - top }
end

-- The client area inside an outer box. extents: what decorations and the
-- border add on each side ({ left, top, right, bottom }).
function G.client_box(box, e)
  return { x = box.x + e.left, y = box.y + e.top, w = box.w - e.left - e.right, h = box.h - e.top - e.bottom }
end

-- A client area for a tile that an app's size limits allow: the tile's own
-- (`client`) when they allow it, else the nearest size they do, kept against
-- the tile's outer edges, so a window too wide for a half still sits against
-- that side and reaches into the other. One that would cross the edge of
-- `bounds`, the client area of the whole usable area on whole pixels, gives
-- up as much of the outer gap as that takes; nil only when it is larger than
-- `bounds`. limits: { min = { x, y }, max = { x, y } }, either side optional.
function G.fit(client, tile, limits, bounds)
  local min, max = limits.min or {}, limits.max or {}
  -- Limits can be fractional (an X11 app's, scaled), and a window must land
  -- on whole pixels: a minimum rounds up and a maximum down, so both still hold.
  local function clamp(v, lo, hi)
    if lo and v < lo then v = math.ceil(lo) end
    if hi and v > hi then v = math.floor(hi) end
    return v
  end
  local w, h = clamp(client.w, min.x, max.x), clamp(client.h, min.y, max.y)
  local hp, vp = parts(tile)
  local x = hp == "right" and client.x + client.w - w or client.x
  local y = vp == "bottom" and client.y + client.h - h or client.y
  if w > bounds.w + 1 or h > bounds.h + 1 then
    return nil
  end
  x = math.max(bounds.x, math.min(x, bounds.x + bounds.w - w))
  y = math.max(bounds.y, math.min(y, bounds.y + bounds.h - h))
  return { x = x, y = y, w = w, h = h }
end

local TILES = { "left", "right", "top-left", "top-right", "bottom-left", "bottom-right" }
G.TILES = TILES

-- The tile a client area fills, within a pixel, or nil. `slack` lets the top
-- be that far off, for a window whose titlebar is not the one in `e`.
function G.tile_of(client, e, area, gaps, slack)
  for _, tile in ipairs(TILES) do
    local t = G.client_box(G.tile_box(area, tile, gaps), e)
    if math.abs(t.x - client.x) <= 1 and math.abs(t.w - client.w) <= 1 and math.abs(t.y + t.h - client.y - client.h) <= 1
      and math.abs(t.y - client.y) <= 1 + (slack or 0) then
      return tile
    end
  end
end

-- Whether tiles, and `extra` when given, fill the screen exactly: every
-- quarter covered once, so no two windows are stacked.
function G.full(tiles, extra)
  for _, quarter in ipairs({ "top-left", "top-right", "bottom-left", "bottom-right" }) do
    local qh, qv = parts(quarter)
    local covering = 0
    for i = 1, #tiles + 1 do
      local h, v = parts(tiles[i] or extra)
      if h == qh and (not v or v == qv) then
        covering = covering + 1
      end
    end
    if covering ~= 1 then
      return false
    end
  end
  return true
end

-- The one tile snapped windows leave free, for a new window to open into: the
-- right half beside a left half, the last quarter beside three. Nil when what
-- is free is no single tile.
function G.free(tiles)
  for _, tile in ipairs(TILES) do
    if G.full(tiles, tile) then
      return tile
    end
  end
end

-- The half a window that is not snapped goes to as another opens beside it:
-- the left one, unless its centre is well to the right, by an eighth of the
-- width and never less than CASCADE_REACH. A window where it opened, in the
-- middle or cascaded a few steps to the right of it, goes left, also on a
-- narrow screen.
local CASCADE_REACH = 120 -- px; floating workspaces cascade up to 108 px right of the middle

function G.nearer(client, area)
  local past = math.max(area.w / 8, CASCADE_REACH)
  return client.x + client.w / 2 > area.x + area.w / 2 + past and "right" or "left"
end

-- What a window closing on a quarter leaves to the others: the quarter that
-- shares its half, and the half it grows back into. Nil unless exactly one
-- window holds that quarter and nothing else is stacked on the half.
function G.merge(closed, remaining)
  local h, v = parts(closed)
  if not v then
    return nil
  end
  local quarter, holders = (v == "top" and "bottom" or "top") .. "-" .. h, 0
  for _, tile in ipairs(remaining) do
    if tile == quarter then
      holders = holders + 1
    elseif tile == h or tile == closed then
      return nil
    end
  end
  if holders == 1 then
    return quarter, h
  end
end

-- The tile an arrow key ("left", "right", "up", "down") takes a window to,
-- from the tile it fills (nil for none). Close to KWin's quick tiling, but with
-- no top or bottom half, and an edge already reached maximizes:
--   towards an edge it is against already   maximize (left + Left, top-left + Up)
--   sideways                                that side, keeping top or bottom
--   up or down on a half                    that quarter (left + Up = top-left)
--   back out of a quarter                   its half (top-left + Down = left)
-- There is no top or bottom half, so Up and Down take a window that is on
-- neither side nowhere: nil.
function G.press(tile, direction)
  local h, v = parts(tile)
  if direction == "left" or direction == "right" then
    if h == direction then return "max" end
    return v and v .. "-" .. direction or direction
  end
  local towards = direction == "up" and "top" or "bottom"
  if v == towards then return "max" end
  if not h then return nil end
  return v and h or towards .. "-" .. h
end

-- The drag zone under the pointer: a tile, "max", or nil.
function G.zone(cursor, area)
  local h
  if cursor.x <= area.x + SIDE then
    h = "left"
  elseif cursor.x >= area.x + area.w - SIDE then
    h = "right"
  end
  if h then
    if cursor.y < area.y + area.h * CORNER then
      return "top-" .. h
    elseif cursor.y > area.y + area.h * (1 - CORNER) then
      return "bottom-" .. h
    end
    return h
  end
  if cursor.y <= area.y + TOP then
    return "max"
  end
  return nil
end

-- Whether the pointer, in a zone, is on a part of its monitor's edge that
-- touches another monitor: there a drag only snaps after a pause, so a window
-- can still be dragged across. Monitors of different sizes share only part of
-- an edge, so it is the spot just across from the pointer that counts.
-- boxes: every monitor's box (G.box) by name; name: the pointer's monitor.
function G.shared_side(zone, boxes, name, cursor)
  local h, v = parts(zone)
  local b = boxes[name]
  if not b then
    return false
  end
  local probes = {}
  if h == "left" then probes[#probes + 1] = { x = b.x - 1, y = cursor.y } end
  if h == "right" then probes[#probes + 1] = { x = b.x + b.w, y = cursor.y } end
  if zone == "max" or v == "top" then probes[#probes + 1] = { x = cursor.x, y = b.y - 1 } end
  if v == "bottom" then probes[#probes + 1] = { x = cursor.x, y = b.y + b.h } end
  for _, p in ipairs(probes) do
    for other, o in pairs(boxes) do
      if other ~= name and p.x >= o.x and p.x < o.x + o.w and p.y >= o.y and p.y < o.y + o.h then
        return true
      end
    end
  end
  return false
end

-- Restore tag: the size to return to, and the size the window was snapped to.
-- The titlebars plugin reads it too, to give the size back on pickup.
local TAG = "snap-restore:"

function G.tag(restore_w, restore_h, snapped_w, snapped_h)
  return string.format("%s%dx%d/%dx%d", TAG, round(restore_w), round(restore_h), round(snapped_w), round(snapped_h))
end

function G.parse_tag(tag)
  local w, h, sw, sh = tag:sub(#TAG + 1):match("^(%d+)x(%d+)/(%d+)x(%d+)$")
  if w and tag:sub(1, #TAG) == TAG then
    return { w = tonumber(w), h = tonumber(h), snapped_w = tonumber(sw), snapped_h = tonumber(sh) }
  end
end

return G
