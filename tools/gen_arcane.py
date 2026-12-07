#!/usr/bin/env python3
"""DPB mod 1.0.2d: texturas del circulo arcano de la invocacion (solo Python, sin numpy).
- letters.png: 32 letras cripticas (32x32, tira vertical) para las bandas de texto de los circulos.
- spark4.png: estrellita de 4 puntas (32x32) para los brillos alrededor del circulo.
- void_eye.png: ojo redondo (no almendrado) con pupila de estrella de 4 puntas, iris de fibras moradas y corona que se
  degrada suave hasta el borde (128x128, 8 fotogramas).
Uso: python3 tools/gen_arcane.py <carpeta textures/vfx>"""
import sys, math, random, zlib, struct

def png(path, w, h, px):
    raw = b''.join(b'\x00' + bytes(v for p in px[y * w:(y + 1) * w] for v in p) for y in range(h))
    c = lambda t, d: struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    open(path, 'wb').write(b'\x89PNG\r\n\x1a\n' + c(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0)) + c(b'IDAT', zlib.compress(raw, 9)) + c(b'IEND', b''))

def seg_d(px, py, a, b):
    (x1, y1), (x2, y2) = a, b
    dx, dy = x2 - x1, y2 - y1
    t = max(0, min(1, ((px - x1) * dx + (py - y1) * dy) / (dx * dx + dy * dy + 1e-9)))
    return math.hypot(px - x1 - t * dx, py - y1 - t * dy)

def arc_d(px, py, c, r, a0, a1):
    a = math.atan2(py - c[1], px - c[0])
    lo, hi = min(a0, a1), max(a0, a1)
    if lo <= a <= hi or lo <= a + 2 * math.pi <= hi or lo <= a - 2 * math.pi <= hi:
        return abs(math.hypot(px - c[0], py - c[1]) - r)
    return min(math.hypot(px - c[0] - r * math.cos(t), py - c[1] - r * math.sin(t)) for t in (a0, a1))

def raster(S, prims, width, halo=0.0):
    out = []
    for y in range(S):
        for x in range(S):
            px, py = x + 0.5, y + 0.5
            d = min(p(px, py) for p in prims) if prims else 99
            a = max(0, min(1, width + 0.5 - d))
            if halo: a = max(a, max(0, 1 - d / halo) ** 2 * 0.3)
            out.append((255, 255, 255, int(255 * a)))
    return out

def sheet(n, S, make):
    px = []
    for i in range(n): px += make(i)
    return px

random.seed(7)
# ---------------- letras: trazos de 1 px en rejilla 3x4 con arcos (aspecto de escritura)
def letter(i):
    S = 32; P = []
    nodes = [(9 + 7 * i_, 6 + 6.5 * j) for j in range(4) for i_ in range(3)]
    for _ in range(random.randint(2, 3)):
        a, b = random.sample(nodes, 2); P.append(lambda x, y, a=a, b=b: seg_d(x, y, a, b))
    if random.random() < 0.7:
        c = random.choice(nodes); r = random.choice((4, 5.5, 7)); a0 = random.uniform(0, 6.28)
        P.append(lambda x, y, c=c, r=r, a0=a0: arc_d(x, y, c, r, a0, a0 + random.choice((1.6, 3.1))))
    if random.random() < 0.4:
        c = random.choice(nodes); P.append(lambda x, y, c=c: math.hypot(x - c[0], y - c[1]) - 1.3)
    return raster(S, P, 0.9, 3.5)

# ---------------- estrellita de 4 puntas (como el logo de Gemini): lados concavos + brillo central
def spark4(_):
    S, out = 32, []
    for y in range(S):
        for x in range(S):
            u, v = abs((x + 0.5) / S * 2 - 1), abs((y + 0.5) / S * 2 - 1)
            d = (u ** 0.5 + v ** 0.5) ** 2          # astroide: 1 en el borde de la estrella
            a = max(0, min(1, (1 - d) * 3)) + max(0, 1 - math.hypot(u, v) / 0.5) ** 2 * 0.5
            out.append((255, 255, 255, int(255 * min(1, a))))
    return out

# ---------------- ojo
def vnoise(x, y):
    xi, yi = math.floor(x), math.floor(y); xf, yf = x - xi, y - yi
    def h(a, b):
        n = (a * 374761393 + b * 668265263) & 0xffffffff; n = (n ^ (n >> 13)) * 1274126177 & 0xffffffff
        return (n & 0xffff) / 65535
    u, v = xf * xf * (3 - 2 * xf), yf * yf * (3 - 2 * yf)
    return (h(xi, yi) * (1 - u) + h(xi + 1, yi) * u) * (1 - v) + (h(xi, yi + 1) * (1 - u) + h(xi + 1, yi + 1) * u) * v
def fbm(x, y): return 0.55 * vnoise(x, y) + 0.3 * vnoise(x * 2.1, y * 2.1) + 0.15 * vnoise(x * 4.3, y * 4.3)
def ramp(t):
    st = [(0, (20, 0, 40)), (0.3, (90, 15, 170)), (0.55, (170, 50, 255)), (0.78, (240, 130, 255)), (1, (255, 240, 255))]
    t = max(0, min(1, t))
    for (a, ca), (b, cb) in zip(st, st[1:]):
        if t <= b:
            f = (t - a) / (b - a); return tuple(int(ca[i] + (cb[i] - ca[i]) * f) for i in range(3))
    return st[-1][1]
def eye(f):
    S, out, ph = 128, [], f / 8 * 2 * math.pi
    for y in range(S):
        for x in range(S):
            u, v = (x + 0.5) / S * 2 - 1, (y + 0.5) / S * 2 - 1
            r, a = math.hypot(u, v), math.atan2(v, u)
            star = (abs(u / 0.08) ** 0.6 + abs(v / 0.29) ** 0.6 < 1) or (abs(u / 0.2) ** 0.6 + abs(v / 0.065) ** 0.6 < 1)
            rim = (abs(u / 0.1) ** 0.6 + abs(v / 0.33) ** 0.6 < 1) or (abs(u / 0.235) ** 0.6 + abs(v / 0.085) ** 0.6 < 1)
            if star: out.append((6, 0, 12, 255)); continue
            if rim: out.append(ramp(1) + (255,)); continue
            if r < 0.36:
                fib = 0.6 * fbm(a * 9 + 10, r * 3 - ph * 0.5) + 0.4 * fbm(a * 23 + 3, r * 5 - ph)
                heat = 1.0 - r * 1.6 + (fib - 0.5) * 0.9
                if 0.3 < r: heat -= (r - 0.3) * 6   # anillo oscuro del borde del iris
                out.append(ramp(heat) + (255,)); continue
            # corona: rayos suaves que se degradan hasta 0 en el borde (sin corte)
            ray = fbm(a * 7 + 40, r * 2 - ph * 0.8)
            fall = max(0, 1 - (r - 0.36) / 0.64) ** 2.2
            al = fall * (0.55 + 0.45 * ray)
            out.append(ramp(0.45 + 0.4 * fall * ray) + (int(255 * max(0, min(1, al))),))
    return out

d = sys.argv[1]
png(d + '/letters.png', 32, 32 * 32, sheet(32, 32, letter))
png(d + '/spark4.png', 32, 32, spark4(0))
png(d + '/void_eye.png', 128, 128 * 8, sheet(8, 128, eye))
