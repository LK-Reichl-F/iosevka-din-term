"""Erzeugt das Vorschaubild für die README.

Aufruf: python3 scripts/vorschau.py <Ordner mit den TTF-Dateien> <Ausgabe.png>
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ttf_dir, out = Path(sys.argv[1]), sys.argv[2]


def font(style, size):
    return ImageFont.truetype(str(ttf_dir / f"IosevkaDINTerm-{style}.ttf"), size)


INK, GREY, BG = (20, 20, 20), (120, 120, 120), (255, 255, 255)

# (Beschriftung, Schnitt, Größe, Text)
lines = [
    (None, "Bold", 56, "Iosevka DIN Term"),
    (None, "Regular", 24, "Iosevka angelehnt an DIN 1451 Mittelschrift, für Terminal und Editor"),
    ("Regular", "Regular", 40, "ABCDEFGHIJKLMNOPQRSTUVWXYZ ÄÖÜ"),
    ("", "Regular", 40, "abcdefghijklmnopqrstuvwxyz äöüß"),
    ("", "Regular", 40, "0123456789  Il1| O0  {}[]() <= != ->"),
    ("Bold", "Bold", 40, "Straßenverkehrsordnung 1451"),
    ("Italic", "Italic", 40, "Straßenverkehrsordnung 1451"),
    ("Extended", "Extended", 40, "Straßenverkehrsordnung 1451"),
    ("Code", "Regular", 30, 'def schild(text: str) -> str:'),
    ("", "Regular", 30, '    return f"{text.upper():^24}"  # 6 9 0 t'),
]

label_font = font("Regular", 20)
pad, label_w, gap = 40, 150, 22


def layout():
    """Liefert (x, y, Zeile) für jede Zeile; vor jeder neuen Gruppe etwas Abstand."""
    y = pad
    for i, (label, style, size, text) in enumerate(lines):
        if label and i > 0:
            y += gap
        x = pad if label is None else pad + label_w
        yield x, y, (label, style, size, text)
        y += int(size * 1.25)


placed = list(layout())
width = max(x + font(st, sz).getlength(t) for x, _, (_, st, sz, t) in placed) + pad
height = placed[-1][1] + int(lines[-1][2] * 1.25) + pad

img = Image.new("RGB", (int(width), height), BG)
draw = ImageDraw.Draw(img)
for x, y, (label, style, size, text) in placed:
    if label:
        draw.text((pad, y + size * 0.35), label, font=label_font, fill=GREY)
    draw.text((x, y), text, font=font(style, size), fill=INK)

img.save(out)
print(f"Vorschau gespeichert: {out}")
