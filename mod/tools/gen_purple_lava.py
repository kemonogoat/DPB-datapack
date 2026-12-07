"""Textura animada de dpb:block/purple_lava (16x16, 32 fotogramas): ruido de valor periodico que fluye lento, en morados.
Uso: python3 tools/gen_purple_lava.py  (escribe src/main/resources/assets/dpb/textures/block/purple_lava.png + .mcmeta)"""
import math, os, random, struct, zlib

N, F = 16, 32
random.seed(7)
G = 8  # rejilla del ruido (periodica en 16 px)
grid = [[random.random() for _ in range(G)] for _ in range(G)]

def noise(x, y):
    x %= G; y %= G
    x0, y0 = int(x), int(y); fx, fy = x - x0, y - y0; x0 %= G; y0 %= G
    sx, sy = fx * fx * (3 - 2 * fx), fy * fy * (3 - 2 * fy)
    a = grid[y0][x0]; b = grid[y0][(x0 + 1) % G]; c = grid[(y0 + 1) % G][x0]; d = grid[(y0 + 1) % G][(x0 + 1) % G]
    return (a + (b - a) * sx) + ((c + (d - c) * sx) - (a + (b - a) * sx)) * sy

PAL = [(38, 6, 64), (78, 14, 120), (128, 34, 190), (176, 80, 236), (222, 150, 255), (250, 222, 255)]

def color(v):
    v = max(0.0, min(0.999, v)) * (len(PAL) - 1)
    i = int(v); t = v - i
    return tuple(round(PAL[i][k] + (PAL[i + 1][k] - PAL[i][k]) * t) for k in range(3))

rows = []
for f in range(F):
    ph = f / F * 2 * math.pi
    for y in range(N):
        row = bytearray([0])
        for x in range(N):
            u, v = x / N * G, y / N * G
            n1 = noise(u + 2 * math.cos(ph), v + 2 * math.sin(ph))
            n2 = noise(u * 2 - 3 * math.sin(ph), v * 2 + 3 * math.cos(ph))
            val = 0.65 * n1 + 0.35 * n2
            val = val ** 1.6 * 1.25  # vetas claras finas sobre fondo oscuro
            row += bytes(color(val)) + b'\xff'
        rows.append(bytes(row))

def chunk(t, d):
    return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)

png = b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', N, N * F, 8, 6, 0, 0, 0)) \
      + chunk(b'IDAT', zlib.compress(b''.join(rows), 9)) + chunk(b'IEND', b'')
out = os.path.join(os.path.dirname(__file__), '..', 'src/main/resources/assets/dpb/textures/block/purple_lava.png')
open(out, 'wb').write(png)
open(out + '.mcmeta', 'w').write('{"animation": {"frametime": 3, "interpolate": true}}\n')
print('ok', out)
