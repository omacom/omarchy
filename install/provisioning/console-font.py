#!/usr/bin/python
"""Terminus for the setup console, plus the half blocks the Omarchy progress icon
needs, drawn in the slots of ŉ and ₧, and the Braille glyphs the Omarchy logo
uses, appended as new glyphs.

Usage: console-font.py <terminus .psf[.gz]> <output .psf>
"""

from __future__ import annotations

import gzip
import struct
import sys
from pathlib import Path

PSF1_MAGIC = b"\x36\x04"
PSF2_MAGIC = b"\x72\xb5\x4a\x86"

UPPER_HALF, LOWER_HALF = 0x2580, 0x2584
# Braille codepoints the Omarchy logo actually uses (from logo.txt).
BRAILLE_USED = {
0x2801,
    0x2803,
    0x2807,
    0x2809,
    0x280B,
    0x280F,
    0x2818,
    0x2819,
    0x281B,
    0x283F,
    0x2840,
    0x2844,
    0x2847,
    0x284F,
    0x285F,
    0x287F,
    0x2880,
    0x28A0,
    0x28B0,
    0x28B8,
    0x28B9,
    0x28BB,
    0x28BF,
    0x28C0,
    0x28C4,
    0x28C7,
    0x28E0,
    0x28E4,
    0x28E7,
    0x28F4,
    0x28F6,
    0x28F7,
    0x28F8,
    0x28FC,
    0x28FE,
    0x28FF
}

# Characters setup and gum print, drawn with Terminus's closest glyph.
ALIASES = {
    0x256D: 0x250C,  # ╭ ┌  gum's rounded borders
    0x256E: 0x2510,  # ╮ ┐
    0x256F: 0x2518,  # ╯ ┘
    0x2570: 0x2514,  # ╰ └
    0x2501: 0x2500,  # ━ ─
    0x2503: 0x2502,  # ┃ │
    0x2593: 0x2592,  # ▓ ▒  gum's pulse spinner
    0x2713: 0x221A,  # ✓ √
    0x02BB: 0x2018,  # ʻ ‘  Uzbek's oʻ and gʻ
}


# Terminus draws в at capital height, д with one descender (the Bulgarian
# forms) and и like u, so "Иван" reads as "ИВан" and "и" as "u" to Russian
# readers. These are Terminus's own alternates for them, alt/dv1.diff and
# alt/ij1.diff in the 4.49.1 source (ter-u16b, ter-u32b), plus the Ф of Debian's
# console-setup build (Uni2-TerminusBold16, Uni2-TerminusBold32x16), which keeps
# the stem on both sides of the bowl.
RUSSIAN_FORMS = {
    (8, 16): {
        0x0432: "0000000000fcc6c6fcc6c6fc00000000",  # в
        0x0434: "00000000003e6666666666ffc3000000",  # д
        0x0438: "0000000000c6c6cedef6e6c600000000",  # и
        0x0439: "00006c3800c6c6cedef6e6c600000000",  # й
        0x045D: "0000301800c6c6cedef6e6c600000000",  # ѝ
        0x04E3: "0000007c00c6c6cedef6e6c600000000",  # ӣ
        0x0424: "0000107cd6d6d6d6d6d67c1000000000",  # Ф
    },
    (16, 32): {
        0x0432: "0000000000000000000000000000000000000000000000007fe07ff070787038"  # в
                "703870387ff07ff8703c701c701c703c7ff87ff0000000000000000000000000",
        0x0434: "00000000000000000000000000000000000000000000000007fc0ffc1e1c1c1c"  # д
                "1c1c1c1c1c1c1c1c1c1c1c1c1c1c1c1c3ffc7ffe700e700e700e700e00000000",
        0x0438: "000000000000000000000000000000000000000000000000701c701c701c703c"  # и
                "707c70fc71dc739c771c7e1c7c1c781c701c701c000000000000000000000000",
        0x0439: "0000000000000000000000001c701c700fe007c000000000701c701c701c703c"  # й
                "707c70fc71dc739c771c7e1c7c1c781c701c701c000000000000000000000000",
        0x045D: "0000000000000000000000001c000e000700038000000000701c701c701c703c"  # ѝ
                "707c70fc71dc739c771c7e1c7c1c781c701c701c000000000000000000000000",
        0x04E3: "000000000000000000000000000000001ff01ff000000000701c701c701c703c"  # ӣ
                "707c70fc71dc739c771c7e1c7c1c781c701c701c000000000000000000000000",
        0x0424: "000000000000000000000000038003801ff03ff87bbc739c739c739c739c739c"  # Ф
                "739c739c739c739c739c7bbc3ff81ff003800380000000000000000000000000",
    },
}


def read_font(data: bytes) -> tuple[int, int, list[bytes], list[list[int]]]:
    if data[:2] == PSF1_MAGIC:
        mode, height = data[2], data[3]
        count, width, offset = (512 if mode & 1 else 256), 8, 4
        if not mode & 2:
            raise ValueError("font has no Unicode table")
        glyphs = [data[offset + i * height : offset + (i + 1) * height] for i in range(count)]
        table: list[list[int]] = [[] for _ in range(count)]
        position, index, in_sequence = offset + count * height, 0, False
        while index < count and position + 1 < len(data):
            value = struct.unpack_from("<H", data, position)[0]
            position += 2
            if value == 0xFFFF:
                index, in_sequence = index + 1, False
            elif value == 0xFFFE:
                in_sequence = True
            elif not in_sequence:
                table[index].append(value)
        return width, height, glyphs, table

    if data[:4] == PSF2_MAGIC:
        _, _, header_size, flags, count, glyph_size, height, width = struct.unpack_from("<8I", data)
        if not flags & 1:
            raise ValueError("font has no Unicode table")
        glyphs = [data[header_size + i * glyph_size : header_size + (i + 1) * glyph_size] for i in range(count)]
        table = [[] for _ in range(count)]
        entries = data[header_size + count * glyph_size :].split(b"\xff")[:count]
        for index, entry in enumerate(entries):
            table[index] = [ord(c) for c in entry.split(b"\xfe")[0].decode("utf-8")]
        return width, height, glyphs, table

    raise ValueError("not a PSF font")


def half_block(width: int, height: int, upper: bool) -> bytes:
    row_bytes = (width + 7) // 8
    full = ((1 << width) - 1) << (row_bytes * 8 - width)
    rows = [full if (row < height // 2) == upper else 0 for row in range(height)]
    return b"".join(row.to_bytes(row_bytes, "big") for row in rows)


def braille_glyph(width: int, height: int, pattern: int) -> bytes:
    dot_w, dot_h = width // 4, height // 8
    x0, y0 = (width - 3 * dot_w) // 2, (height - 7 * dot_h) // 2
    step = 2 * dot_h
    dots = ((0, 0), (0, 1), (0, 2), (1, 0), (1, 1), (1, 2), (0, 3), (1, 3))
    pixels = [[False] * width for _ in range(height)]
    for dot, (col, row) in enumerate(dots):
        if pattern & (1 << dot):
            x = x0 + col * 2 * dot_w
            y = y0 + row * step
            for py in range(y, y + dot_h):
                for px in range(x, x + dot_w):
                    pixels[py][px] = True
    row_bytes = (width + 7) // 8
    out = bytearray()
    for row in pixels:
        value = 0
        for x, on in enumerate(row):
            if on:
                value |= 1 << (row_bytes * 8 - 1 - x)
        out += value.to_bytes(row_bytes, "big")
    return bytes(out)


def patch(width: int, height: int, glyphs: list[bytes], table: list[list[int]]) -> None:
    owner = {codepoint: index for index, codepoints in enumerate(table) for codepoint in codepoints}
    for codepoint, bitmap in RUSSIAN_FORMS.get((width, height), {}).items():
        index = owner.get(codepoint)
        if index is not None and table[index] == [codepoint]:
            glyph = bytes.fromhex(bitmap)
            if len(glyph) != len(glyphs[index]):
                raise ValueError(f"U+{codepoint:04X} is {len(glyph)} bytes, not {len(glyphs[index])}")
            glyphs[index] = glyph
    for codepoint, glyph_of in ALIASES.items():
        if codepoint not in owner and glyph_of in owner:
            table[owner[glyph_of]].append(codepoint)
    # The kernel rejects console fonts with more than 512 glyphs, so the Braille
    # patterns cannot be appended as new slots. Reuse glyph slots that carry no
    # codepoint; Terminus maps all 512, so fall back to its last slots, which
    # hold rarely used symbols, and drop their old codepoints.
    # Keep the euro sign and the characters setup's aliases draw through (such as
    # √ for ✓) in their own slots. Overwrite only the slots actually reused:
    # clearing every candidate up front would drop the mappings of the candidates
    # left over, which is what cost setup its punctuation.
    protected = {0x0149, 0x20A7, 0x20AC} | set(ALIASES.values())
    unused = [index for index, codepoints in enumerate(table) if not codepoints]
    if not unused:
      unused = [index for index in range(len(glyphs) - 64, len(glyphs))
                if not (set(table[index]) & protected)]
    generated = [UPPER_HALF, LOWER_HALF] + sorted(BRAILLE_USED)
    for codepoint in generated:
        if codepoint in owner:
            continue
        if not unused:
            break
        index = unused.pop()
        if codepoint == UPPER_HALF:
            glyphs[index] = half_block(width, height, True)
        elif codepoint == LOWER_HALF:
            glyphs[index] = half_block(width, height, False)
        else:
            glyphs[index] = braille_glyph(width, height, codepoint - 0x2800)
        table[index] = [codepoint]
        owner[codepoint] = index


def write_psf2(width: int, height: int, glyphs: list[bytes], table: list[list[int]]) -> bytes:
    glyph_size = (width + 7) // 8 * height
    header = struct.pack("<8I", 0x864AB572, 0, 32, 1, len(glyphs), glyph_size, height, width)
    unicode = b"".join("".join(map(chr, codepoints)).encode("utf-8") + b"\xff" for codepoints in table)
    return header + b"".join(glyphs) + unicode


def main() -> None:
    source, output = Path(sys.argv[1]), Path(sys.argv[2])
    data = source.read_bytes()
    if source.suffix == ".gz":
        data = gzip.decompress(data)
    width, height, glyphs, table = read_font(data)
    patch(width, height, glyphs, table)
    output.write_bytes(write_psf2(width, height, glyphs, table))


if __name__ == "__main__":
    main()
