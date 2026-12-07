#!/usr/bin/env python3
"""DPB mod 1.0.2: 16 runas cripticas (runes.png, tira vertical de 32x32, blancas con halo) para el ojo de la invocacion.
Cada runa: un palo vertical (a veces) y 2-4 trazos entre los nodos de una rejilla 3x4, con algun punto.
Uso: python3 tools/gen_runes.py <salida.png>"""
import sys, math, random, zlib, struct

S, N = 32, 16
random.seed(1337)
NODES = [(8 + 8 * i, 5 + 7.3 * j) for j in range(4) for i in range(3)]

def seg_d(px, py, a, b):
    (x1, y1), (x2, y2) = a, b
    dx, dy = x2 - x1, y2 - y1
    t = max(0, min(1, ((px - x1) * dx + (py - y1) * dy) / (dx * dx + dy * dy + 1e-9)))
    return math.hypot(px - x1 - t * dx, py - y1 - t * dy)

def glyph():
    segs, dots = [], []
    if random.random() < 0.7: segs.append((NODES[1], NODES[10]))
    for _ in range(random.randint(2, 4)):
        a, b = random.sample(NODES, 2)
        if a != b: segs.append((a, b))
    if random.random() < 0.5: dots.append(random.choice(NODES))
    return segs, dots

rows = []
for g in range(N):
    segs, dots = glyph()
    for y in range(S):
        row = []
        for x in range(S):
            px, py = x + 0.5, y + 0.5
            d = min([seg_d(px, py, a, b) for a, b in segs] + [math.hypot(px - c[0], py - c[1]) - 1.2 for c in dots])
            core = max(0, min(1, 1.6 - d))            # trazo de ~2 px
            halo = max(0, 1 - d / 5) ** 2 * 0.45       # brillo alrededor
            a = max(core, halo)
            row.append((255, 255, 255, int(255 * a)))
        rows.append(row)

raw = b''.join(b'\x00' + bytes(v for p in r for v in p) for r in rows)
c = lambda t, d: struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
open(sys.argv[1], 'wb').write(b'\x89PNG\r\n\x1a\n' + c(b'IHDR', struct.pack('>IIBBBBB', S, S * N, 8, 6, 0, 0, 0)) + c(b'IDAT', zlib.compress(raw, 9)) + c(b'IEND', b''))
