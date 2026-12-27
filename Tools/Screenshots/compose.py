#!/usr/bin/env python3
"""Places two framed screenshots of iPhone 18 Pro side by side, with a line for the keyboard height.

compose.py <measured.json> <system.png> <custom.png> <light|dark> <out.png>
"""
import json
import sys

from PIL import Image, ImageDraw, ImageFont

measured, system, custom, look, out = sys.argv[1:]
heights = json.load(open(measured))
background, ink, secondary, accent = (("#0d1117", "#f5f6fa", "#8b949e", "#f0883e") if look == "dark"
                                      else ("#ffffff", "#14151a", "#6b7280", "#c4601d"))
SCALE = 2  # Drawn at twice the final size, for smooth edges.
WIDTH, HEIGHT = 1872 * SCALE, 1290 * SCALE


def font(size, weight):
    face = ImageFont.truetype("/System/Library/Fonts/SFNS.ttf", size * SCALE)
    face.set_variation_by_axes([100, 28, 400, weight])
    return face


canvas = Image.new("RGB", (WIDTH, HEIGHT), background)
draw = ImageDraw.Draw(canvas)
centers = (560 * SCALE, 1190 * SCALE)
for path, center, caption in zip((system, custom), centers, ("System keyboard", "Your own keyboard")):
    phone = Image.open(path)
    border = (phone.width / 3 - heights["screenWidth"]) / 2  # frame.swift draws 3 pixels for each point.
    points = 1160 * SCALE / (phone.height / 3)
    phone = phone.resize((round(phone.width / 3 * points), 1160 * SCALE), Image.LANCZOS)
    canvas.paste(phone, (center - phone.width // 2, 20 * SCALE), phone)
    draw.text((center, 1232 * SCALE), caption, secondary, font(32, 500), "mm")

bottom = 20 * SCALE + (border + heights["screenHeight"]) * points
top = bottom - heights["noSuggestions"] * points
x, tick, stroke = centers[1] + phone.width // 2 + 40 * SCALE, 11 * SCALE, 3 * SCALE
for line in ((x, top, x, bottom), (x - tick, top, x + tick, top), (x - tick, bottom, x + tick, bottom)):
    draw.line(line, accent, stroke)
middle = (top + bottom) / 2
draw.text((x + 32 * SCALE, middle), f"{heights['noSuggestions']:g}", ink, font(60, 600), "ls")
draw.text((x + 32 * SCALE, middle + 14 * SCALE), "keyboardHeight()", secondary, font(25, 400), "la")
canvas.resize((WIDTH // SCALE, HEIGHT // SCALE), Image.LANCZOS).save(out, optimize=True)
