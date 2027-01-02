"""Render the four original LCARS instrument loops with pycairo."""
import math
from pathlib import Path

import cairo

WIDTH, HEIGHT, FRAMES = 192, 112, 12
AMBER = "#ffc18e"
VIOLET = "#c5a8ed"
BLUE = "#98c6ed"
ROSE = "#eea3b5"
DIM = "#625c77"
LIGHT = "#ffe5be"


def ink(ctx, color, alpha=1):
    ctx.set_source_rgba(*(int(color[i:i+2], 16) / 255 for i in (1, 3, 5)), alpha)


def stroke(ctx, color, points, width=2, alpha=1):
    ink(ctx, color, alpha)
    ctx.set_line_width(width)
    ctx.move_to(*points[0])
    for point in points[1:]:
        ctx.line_to(*point)
    ctx.stroke()


def ellipse(ctx, x, y, rx, ry, color, width=2, fill=False):
    ctx.save()
    ctx.translate(x, y)
    ctx.scale(rx, ry)
    ctx.arc(0, 0, 1, 0, math.tau)
    ctx.restore()
    ink(ctx, color)
    if fill:
        ctx.fill()
    else:
        ctx.set_line_width(width)
        ctx.stroke()


def power(ctx, frame):
    for left, direction in ((28, 1), (164, -1)):
        stroke(ctx, DIM, [(left, 88), (left, 69), (left + 16*direction, 55),
                          (left + 35*direction, 55)], 5)
        stroke(ctx, AMBER, [(left + 3*direction, 88), (left + 12*direction, 88)], 3)
    for direction in (-1, 1):
        for level in range(5):
            y = 56 + direction * (15 + level * 8)
            edge = 19 + level * 2
            glow = ((frame + level * 2) % FRAMES) / FRAMES
            stroke(ctx, AMBER, [(96-edge, y), (96, y+direction*3), (96+edge, y)], 4, .38+.62*glow)
        stroke(ctx, DIM, [(64, 56+direction*48), (67, 56+direction*13), (77, 56+direction*8)], 2)
        stroke(ctx, DIM, [(128, 56+direction*48), (125, 56+direction*13), (115, 56+direction*8)], 2)
    ellipse(ctx, 96, 56, 25, 10, AMBER, 3)
    ellipse(ctx, 96, 56, 11 + 3*math.cos(frame*math.tau/FRAMES), 5, LIGHT, fill=True)


def engineering(ctx, frame):
    for side in (-1, 1):
        x = 96 + side*45
        stroke(ctx, DIM, [(96+side*6, 68), (x-side*6, 80), (x-side*6, 73)], 5)
        stroke(ctx, VIOLET, [(x, 42), (x, 95)], 9)
        stroke(ctx, DIM, [(x, 49), (x, 91)], 5)
        stroke(ctx, BLUE, [(x, 51+frame*3), (x, 58+frame*3)], 3)
        ellipse(ctx, x, 43, 4, 6, ROSE, fill=True)
    stroke(ctx, VIOLET, [(88, 49), (88, 72), (94, 90), (98, 90), (104, 72), (104, 49)], 3)
    ellipse(ctx, 96, 35, 36, 26, VIOLET, 3)
    ellipse(ctx, 96, 35, 29, 19, DIM)
    for i in range(12):
        a = i*math.tau/12
        stroke(ctx, DIM, [(96+17*math.cos(a),35+11*math.sin(a)),
                          (96+27*math.cos(a),35+17*math.sin(a))], 1.5)
    ellipse(ctx, 96, 35, 10, 7, BLUE, 2)
    ellipse(ctx, 96, 35, 4, 3, LIGHT, fill=True)


def devices(ctx, frame):
    cx, cy = 96, 56
    for radius in (18, 32, 46):
        ellipse(ctx, cx, cy, radius, radius, DIM, 1.6)
    for i in range(24):
        a = i*math.tau/24
        inner = 39 if i % 6 == 0 else 44
        stroke(ctx, BLUE, [(cx+inner*math.cos(a), cy+inner*math.sin(a)),
                           (cx+47*math.cos(a), cy+47*math.sin(a))], 2)
    end = frame*math.tau/FRAMES
    for i in range(9):
        a = end - i*math.pi/40
        ctx.move_to(cx, cy)
        ctx.arc(cx, cy, 42, a-math.pi/40, a)
        ctx.close_path()
        ink(ctx, BLUE, .40-i*.04)
        ctx.fill()
    stroke(ctx, BLUE, [(cx, cy), (cx+44*math.cos(end), cy+44*math.sin(end))], 3)
    ellipse(ctx, cx, cy, 3, 3, LIGHT, fill=True)


def operations(ctx, frame):
    ctx.move_to(70, 90)
    ctx.curve_to(73, 65, 83, 32, 99, 9)
    ctx.curve_to(107, 37, 121, 68, 127, 91)
    ctx.curve_to(109, 76, 101, 66, 95, 62)
    ctx.curve_to(85, 70, 76, 83, 70, 90)
    ink(ctx, ROSE)
    ctx.set_line_width(3)
    ctx.close_path()
    ctx.stroke()
    stroke(ctx, AMBER, [(87, 61), (96, 39), (97, 51), (105, 53), (97, 55), (91, 67)], 2)
    for i in range(4):
        a = i*math.pi/2 + frame*math.pi/24
        ctx.save()
        ctx.translate(97, 58)
        ctx.scale(59, 42)
        ctx.arc(0, 0, 1, a, a+.44)
        ctx.restore()
        ink(ctx, ROSE, .8)
        ctx.set_line_width(3)
        ctx.stroke()


def render(name, draw):
    surface = cairo.ImageSurface(cairo.FORMAT_ARGB32, WIDTH * FRAMES, HEIGHT)
    ctx = cairo.Context(surface)
    ctx.set_line_join(cairo.LINE_JOIN_ROUND)
    ctx.set_line_cap(cairo.LINE_CAP_ROUND)
    for frame in range(FRAMES):
        ctx.save()
        ctx.translate(WIDTH*frame, 0)
        ctx.rectangle(0, 0, WIDTH, HEIGHT)
        ctx.clip()
        draw(ctx, frame)
        ctx.restore()
    surface.write_to_png(str(Path(__file__).with_name(name + ".png")))


if __name__ == "__main__":
    for instrument in (power, engineering, devices, operations):
        render(instrument.__name__, instrument)
