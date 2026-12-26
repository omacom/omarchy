"""Render a cursor set as a freedesktop Xcursor theme."""

import hashlib
import io
import os
from pathlib import Path
import re
import shutil
import struct
import subprocess
import tempfile
import tomllib
import xml.etree.ElementTree as ET

import cairo
import gi
gi.require_version("Rsvg", "2.0")
from gi.repository import GLib, Rsvg

INVALID = (ValueError, OSError, ET.ParseError, GLib.Error, RecursionError, subprocess.CalledProcessError)

HOME = Path.home()
CURRENT = HOME / ".local/state/omarchy/current"
ICONS = Path(os.getenv("XDG_DATA_HOME") or HOME / ".local/share") / "icons"
STOCK = Path(__file__).parent / "sets"
USER = HOME / ".config/omarchy/cursors"
ADWAITA = Path("/usr/share/icons/Adwaita/cursors")
SIZES = (24, 32, 48, 64, 96)
IMAGE = 0xfffd0002
SCALED = ".omarchy-scaled"
# CSS / cursor-shape-v1 names, X11 cursorfont names and toolkit aliases.
ALIASES = {
  "default": "left_ptr arrow top_left_arrow right_ptr draft_large draft_small",
  "pointer": "hand hand1 hand2 pointing_hand 9d800788f1b08800ae810202380a0822 e29285e634086352946a0e7090d73106",
  "text": "xterm ibeam",
  "vertical-text": "vertical_text",
  "crosshair": "cross cross_reverse diamond_cross tcross plus target",
  "cell": "",
  "move": "fleur all-resize size_all dnd-move 4498f0e0c1937ffe01fd06f973665830 9081237383d90e509aa00f00170e968f",
  "all-scroll": "",
  "grab": "openhand open_hand 9141b49c8149039304290b508d208c40",
  "grabbing": "closedhand closed_hand 05e88622050804100c20044060000000",
  "wait": "watch clock",
  "progress": "left_ptr_watch half-busy 08e8e1c95fe2fc01f976f1e063a24ccd 3ecb610c1bf2410f44200f48c40d3599",
  "not-allowed": "X_cursor forbidden crossed_circle circle 03b6e0fcb3499374a867c041f52298f0",
  "no-drop": "dnd-none dnd-no-drop",
  "copy": "dnd-copy 1081e37283d90000800003c07f3ef6bf 6407b0e94181790501fd1e167b474872",
  "alias": "dnd-link link 3085a0e285430894940527032f8b26df 640fb0e74195791501fd1ed57b41487f",
  "help": "question_arrow whats_this left_ptr_help dnd-ask 5c6cd98b3f3ebcb1f9c7f1c204630408",
  "context-menu": "",
  "zoom-in": "zoom_in",
  "zoom-out": "zoom_out",
  "ew-resize": "sb_h_double_arrow h_double_arrow size_hor 028006030e0e7ebffc7f7070c0600140",
  "ns-resize": "sb_v_double_arrow v_double_arrow size_ver 00008160000006810000408080010102",
  "nwse-resize": "bd_double_arrow size_fdiag c7088f0f3e6c8088236ef8e1e3e70000",
  "nesw-resize": "fd_double_arrow size_bdiag fcf1c3c7cd4491d801f1e1c78f100000",
  "col-resize": "split_h",
  "row-resize": "split_v",
  "n-resize": "top_side sb_up_arrow",
  "s-resize": "bottom_side sb_down_arrow",
  "w-resize": "left_side sb_left_arrow",
  "e-resize": "right_side sb_right_arrow",
  "nw-resize": "top_left_corner",
  "ne-resize": "top_right_corner",
  "sw-resize": "bottom_left_corner",
  "se-resize": "bottom_right_corner",
}

def require(ok, reason):
  if not ok:
    raise ValueError(reason)

def luminance(color):
  channels = [int(color[i:i+2], 16) / 255 for i in (1, 3, 5)]
  linear = [c/12.92 if c <= .04045 else ((c+.055)/1.055)**2.4 for c in channels]
  return sum(c*w for c, w in zip(linear, (.2126, .7152, .0722)))

def contrast(first, second):
  low, high = sorted((luminance(first), luminance(second)))
  return (high+.05) / (low+.05)

def palette(theme):
  rows = subprocess.check_output(["omarchy-theme-color", "--file", theme / "colors.toml", "--all"], text=True)
  colors = dict(row.split("\t", 1) for row in rows.splitlines())
  body, edge, accent = (colors.get(k, "") for k in ("foreground", "background", "accent"))
  for color in (body, edge, accent):
    require(re.fullmatch("#[0-9a-fA-F]{6}", color), "Missing cursor colors")
  # At least one side of the boundary stays visible even on a matching surface.
  if contrast(body, edge) < 7:
    body, edge = ("#ffffff", "#101018") if luminance(body) >= luminance(edge) else ("#101018", "#ffffff")
  # Keep the small marks inside copy, alias and help readable, too.
  while contrast(accent, edge) < 4.5:
    pairs = zip(bytes.fromhex(accent[1:]), bytes.fromhex(body[1:]))
    accent = "#" + bytes((a + b) // 2 for a, b in pairs).hex()
  return {"body": body, "edge": edge, "accent": accent}

# Rebuild a new document from a small drawing vocabulary. The XML parser
# never sees declarations, entities, processing instructions or non-ASCII.
def drawing(raw, colors):
  require(raw.isascii() and not any(c in raw for c in (b"<!", b"<?", b"&", b"\0")), "Unsafe SVG")
  svg = ET.fromstring(raw)
  require(not any((node.text or "").strip() or (node.tail or "").strip() for node in svg.iter()), "Unexpected SVG text")
  ns = "{http://www.w3.org/2000/svg}"
  require(svg.tag == ns+"svg" and svg.attrib == {"viewBox": "0 0 24 24"} and 0 < len(svg) <= 32, "Invalid canvas")
  out = ET.Element("svg", xmlns=ns[1:-1], viewBox="0 0 24 24")
  paints = {"{{ " + role + " }}": color for role, color in colors.items()}
  arity = {"M": 2, "L": 2, "H": 1, "V": 1, "Q": 4, "C": 6, "Z": 0}
  for path in svg:
    attrs = path.attrib
    require(path.tag == ns+"path" and not len(path) and
            attrs.keys() <= {"d", "fill", "stroke", "stroke-width", "transform", "shape-rendering"}, "Invalid SVG element")
    d = attrs.get("d", "")
    require(re.fullmatch(r"M[MLHVQCZ0-9 .-]+", d) and len(d) <= 4096, "Invalid path")
    for command, coords in re.findall(r"([A-Z])([^A-Z]*)", d):
      values = coords.split()
      require(len(values) == arity[command] and
              all(re.fullmatch(r"-?\d{1,2}(?:\.\d{1,2})?", v) for v in values), "Invalid coordinates")
    for key in ("stroke", "fill"):
      if key in attrs and attrs[key] != "none":
        require(attrs[key] in paints, "Invalid paint")
        attrs[key] = paints[attrs[key]]
    require("fill" in attrs and re.fullmatch(r"[1-6](\.5)?", attrs.get("stroke-width", "1")), "Invalid paint")
    require(re.fullmatch(r"rotate\([0-9]{1,3} 12 12\)", attrs.get("transform", "rotate(0 12 12)")), "Invalid rotation")
    require(attrs.get("shape-rendering", "crispEdges") == "crispEdges", "Invalid shape rendering")
    ET.SubElement(out, "path", attrs, **{"stroke-linejoin":"round", "stroke-linecap":"round"})
  return Rsvg.Handle.new_from_data(ET.tostring(out))

def sources(folder, colors):
  require(not folder.is_symlink() and folder.is_dir(), "Missing or linked cursor set")
  files = {}
  for index, path in enumerate(folder.iterdir()):
    require(index < 68 and not path.is_symlink() and path.is_file() and path.stat().st_size <= 16384,
            "Too many files, oversized file or link")
    if path.name in ("README.md", "LICENSE", "LICENSE.md"):
      continue
    files[path.name] = path.read_bytes()
  spec = tomllib.loads(files.pop("cursors.toml", b"").decode())
  require("default" in spec and spec.keys() <= ALIASES.keys(), "Unknown shape or missing default")
  digest = hashlib.sha256(Path(__file__).read_bytes())
  digest.update(str(colors).encode())
  frames = {}
  count = 0
  for name, values in spec.items():
    require(type(values) is list and len(values) in (2,4) and all(type(n) is int for n in values), "Invalid metadata")
    x, y, delay, total = values if len(values) == 4 else [*values, 50, 1]
    count += total
    require(0 <= x < 24 and 0 <= y < 24 and 40 <= delay <= 1000 and 1 <= total <= 16 and count <= 64, "Invalid hotspot or animation")
    images = []
    digest.update(str((name, values)).encode())
    for i in range(total):
      filename = f"{name}-{i}.svg.tpl" if total > 1 else f"{name}.svg.tpl"
      raw = files.pop(filename, None)
      require(raw, f"Missing {filename}")
      digest.update(hashlib.sha256(raw).digest())
      images.append(raw)
    frames[name] = x, y, delay, images
  require(not files, "Unexpected cursor files")
  return frames, "Omarchy-" + digest.hexdigest()[:20]

def raster(handle, size):
  surface = cairo.ImageSurface(cairo.FORMAT_ARGB32, size, size)
  ctx = cairo.Context(surface)
  ctx.scale(size/24, size/24)
  viewport = Rsvg.Rectangle()
  viewport.width = viewport.height = 24
  handle.render_document(ctx, viewport)
  surface.flush()
  pixels = bytes(surface.get_data())
  require(size not in SIZES or pixels[3::4].count(255) >= 8, "Empty cursor frame")
  return pixels

# libXcursor's little-endian TOC followed by premultiplied ARGB32 chunks.
def pack(pictures):
  header = bytearray(struct.pack("<4sIII", b"Xcur", 16, 0x10000, len(pictures)))
  data = bytearray()
  for size, w, h, x, y, delay, pixels in pictures:
    header.extend(struct.pack("<III", IMAGE, size, 16 + 12*len(pictures) + len(data)))
    data.extend(struct.pack("<9I", 36, IMAGE, size, 1, w, h, x, y, delay))
    data.extend(pixels)
  return header + data

def encode(x, y, delay, images, colors, sizes):
  images = [drawing(raw, colors) for raw in images]
  return pack([(size, size, size, round(x*size/24), round(y*size/24), delay, raster(image, size))
               for size in sizes for image in images])

# Only retire our own completed copies, leaving recently used ones available
# to processes which still have an older name.
def retire(marker, keep, target):
  cached = [d for d in ICONS.glob("Omarchy-*") if re.fullmatch("Omarchy-[0-9a-f]{20}", d.name)
            and not d.is_symlink() and (d/marker).is_file()]
  for old in sorted(cached, key=lambda d: d.stat().st_mtime_ns, reverse=True)[keep:]:
    if old != target:
      shutil.rmtree(old, ignore_errors=True)

def both_scales(size):
  return {size, 2*size}

def render(folder, colors, size=24):
  frames, name = sources(folder, colors)
  extra = both_scales(size) - set(SIZES)
  if extra:
    name = "Omarchy-" + hashlib.sha256(f"{name} {size}".encode()).hexdigest()[:20]
  sizes = sorted(extra.union(SIZES))
  target = ICONS / name
  if not target.exists():
    ICONS.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=ICONS) as tmp:
      stage = Path(tmp) / name
      dest = stage / "cursors"
      dest.mkdir(parents=True)
      for shape, aliases in ALIASES.items():
        path = dest / shape
        if shape in frames:
          path.write_bytes(encode(*frames[shape], colors, sizes))
        else:
          fallback = ADWAITA / shape
          if fallback.is_file() and extra:
            path.write_bytes(resize(fallback, sizes))
          elif fallback.is_file():
            shutil.copyfile(fallback, path)
          else:
            path.symlink_to("default")
        for alias in aliases.split():
          (dest / alias).symlink_to(shape)
      (stage / "index.theme").write_text(f"[Icon Theme]\nName={name}\nInherits=Adwaita\n")
      (stage / ".omarchy-cursor").touch()
      stage.rename(target)
  require(not target.is_symlink() and (target / ".omarchy-cursor").is_file() and
          all((target / "cursors" / shape).is_file() for shape in ALIASES), "Invalid cursor cache")
  target.touch()
  retire(".omarchy-cursor", 16, target)
  return name

# Xcursor files from installed themes are someone else's data: bound every read.
def table(f):
  head = f.read(16)
  require(len(head) == 16 and head[:4] == b"Xcur", "Invalid Xcursor file")
  header, _, count = struct.unpack_from("<III", head, 4)
  require(16 <= header and count <= 4096, "Invalid Xcursor table")
  f.seek(header)
  rows = f.read(12*count)
  require(len(rows) == 12*count, "Invalid Xcursor table")
  images = [(size, offset) for kind, size, offset in struct.iter_unpack("<III", rows) if kind == IMAGE]
  require(images and all(size for size, _ in images), "No cursor images")
  return images

def picture(f, offset):
  f.seek(offset)
  head = f.read(36)
  require(len(head) == 36, "Invalid cursor image")
  w, h, x, y, delay = struct.unpack_from("<5I", head, 16)
  require(0 < w <= 1024 and 0 < h <= 1024 and x <= w and y <= h, "Invalid cursor image")
  pixels = bytearray(f.read(4*w*h))
  require(len(pixels) == 4*w*h, "Invalid cursor image")
  return w, h, x, y, delay, pixels

def xcursor(path, size):
  with path.open("rb") as f:
    _, offset = min(table(f), key=lambda image: abs(image[0]-size))
    w, h, _, _, _, pixels = picture(f, offset)
  return w, h, pixels

def best_source(shipped, size):
  larger = [s for s in shipped if s >= size]
  whole_steps = [s for s in shipped if size % s == 0 and 2*s >= max(shipped)]
  return min(larger) if larger else max(whole_steps or shipped)

def stretch(w, h, x, y, delay, pixels, size, source):
  if size == source:
    return size, w, h, x, y, delay, pixels
  to_w, to_h = max(1, round(w*size/source)), max(1, round(h*size/source))
  require(max(to_w, to_h) <= 1024, "Oversized cursor image")
  surface = cairo.ImageSurface(cairo.FORMAT_ARGB32, to_w, to_h)
  ctx = cairo.Context(surface)
  ctx.scale(to_w/w, to_h/h)
  ctx.set_source_surface(cairo.ImageSurface.create_for_data(pixels, cairo.FORMAT_ARGB32, w, h))
  ctx.get_source().set_filter(cairo.FILTER_BEST if size % source else cairo.FILTER_NEAREST)
  ctx.paint()
  surface.flush()
  return size, to_w, to_h, min(to_w-1, round(x*size/source)), min(to_h-1, round(y*size/source)), delay, bytes(surface.get_data())

def resize(path, sizes):
  pictures = []
  budget = 128 << 20
  with path.open("rb") as f:
    images = table(f)
    shipped = {size for size, _ in images}
    for size in sizes:
      source = best_source(shipped, size)
      for offset in (offset for own, offset in images if own == source):
        original = picture(f, offset)
        pictures.append(stretch(*original, size, source))
        budget -= len(original[-1]) + len(pictures[-1][-1])
        require(budget >= 0, "Oversized cursor file")
  return pack(pictures)

def is_xcursor(path):
  with path.open("rb") as f:
    return f.read(4) == b"Xcur"

def shipped_sizes(path):
  with path.open("rb") as f:
    return {size for size, _ in table(f)}

def scale(name, cursors, size):
  sizes = both_scales(size)
  entries = sorted(cursors.iterdir())
  require(len(entries) <= 1024, "Too many cursor files")
  aliases = {e.name: os.readlink(e) for e in entries if e.is_symlink() and "/" not in os.readlink(e)}
  files = {e.name: e.stat() for e in entries if e.name not in aliases and e.is_file()}
  digest = hashlib.sha256(Path(__file__).read_bytes())
  digest.update(repr((str(cursors), size, aliases, [(n, s.st_size, s.st_mtime_ns) for n, s in files.items()])).encode())
  target = ICONS / ("Omarchy-" + digest.hexdigest()[:20])
  if not (target/SCALED).is_file():
    shipped = {n: shipped_sizes(cursors/n) for n in files if is_xcursor(cursors/n)}
    if all(sizes <= own for own in shipped.values()):
      return name
    ICONS.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=ICONS) as tmp:
      stage = Path(tmp) / target.name
      dest = stage / "cursors"
      dest.mkdir(parents=True)
      budget = 256 << 20
      for n, own in shipped.items():
        data = resize(cursors/n, sorted(sizes | own))
        budget -= len(data)
        require(budget >= 0, "Oversized cursor theme")
        (dest/n).write_bytes(data)
      for alias, link in aliases.items():
        (dest/alias).symlink_to(link)
      (stage/"index.theme").write_text(f"[Icon Theme]\nName={target.name}\nInherits={name},Adwaita\n")
      (stage/SCALED).touch()
      stage.rename(target)
  target.touch()
  retire(SCALED, 2, target)
  return target.name

def shape_file(cursors, shape):
  for name in (shape, *ALIASES[shape].split()):
    if (cursors / name).is_file():
      return cursors / name

def preview(folder, colors, output, cursors=ADWAITA):
  # Use the same images applications will see: a set's own drawings, then the
  # theme's files (Adwaita's for a set), then Adwaita's arrow.
  frames = sources(folder, colors)[0] if folder else {}
  sheet = cairo.ImageSurface(cairo.FORMAT_ARGB32, 768, 432)
  ctx = cairo.Context(sheet)
  ctx.set_source_rgb(*(int(colors["edge"][i:i+2], 16)/255 for i in (1, 3, 5)))
  ctx.paint()
  for i, shape in enumerate(("default", "pointer", "text", "grab", "move", "copy", "zoom-in", "wait")):
    if shape in frames:
      w = h = 96
      pixels = bytearray(raster(drawing(frames[shape][3][0], colors), w))
    else:
      path = shape_file(cursors, shape) or shape_file(cursors, "default") or shape_file(ADWAITA, shape) or ADWAITA / "default"
      w, h, pixels = xcursor(path, 96)
    image = cairo.ImageSurface.create_for_data(pixels, cairo.FORMAT_ARGB32, w, h)
    scale = min(1, 112 / max(w, h))
    ctx.save()
    ctx.translate(168+(i%4)*144-w*scale/2, 144+(i//4)*144-h*scale/2)
    ctx.scale(scale, scale)
    ctx.set_source_surface(image, 0, 0)
    ctx.paint()
    ctx.restore()
  # Preserve the file timestamp when unchanged so the picker can reuse its thumbnail.
  png = io.BytesIO()
  sheet.write_to_png(png)
  if output.is_file() and output.read_bytes() == png.getvalue():
    return
  with tempfile.NamedTemporaryFile(dir=output.parent, delete=False) as f:
    f.write(png.getvalue())
  os.replace(f.name, output)
