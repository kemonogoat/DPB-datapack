"""Textura dpb_ai:textures/vfx/fire_wall.png: lenguas de fuego altas y estiradas, en blanco con alfa (el color lo pone el
vertice al dibujar), 8 fotogramas de 32x128 en vertical, que se repiten de lado (u periodico).
Uso: python3 tools/gen_fire_wall.py"""
import math, os, random, struct, zlib

W, H, F = 32, 128, 8
random.seed(11)
waves = [(random.uniform(0.6, 1.0), k, random.uniform(0, 6.28)) for k in (1, 2, 3, 5)]

def tongue(x, t):
    """altura (0..1) de la llama en la columna x, fotograma t (periodico en x y en t)"""
    u = x / W * 2 * math.pi; ph = t / F * 2 * math.pi
    h = 0.55
    for amp, k, p in waves:
        h += 0.11 * amp * math.sin(k * u + p + ph * (1 if k % 2 else -1))
    return max(0.15, min(0.98, h))

rows = []
for f in range(F):
    for y in range(H):
        row = bytearray([0])
        hy = 1 - y / (H - 1)                      # 0 abajo, 1 arriba
        for x in range(W):
            top = tongue(x, f)
            if hy > top:
                a = 0.0
            else:
                d = hy / top                      # 0 base .. 1 punta
                a = (1 - d ** 2.2) * (0.55 + 0.45 * math.sin(math.pi * min(1, hy * 6)))  # base suave, cuerpo lleno, punta fina
                a *= 0.85 + 0.15 * math.sin(x * 1.7 + f * 0.8 + y * 0.21)
            core = max(0.0, 1 - abs(x / W * 2 * math.pi % (2 * math.pi / 3) - math.pi / 3) * 1.2)  # vetas mas claras
            v = int(255 * min(1, 0.75 + 0.25 * core))
            row += bytes((v, v, v, int(255 * max(0, min(1, a)))))
        rows.append(bytes(row))

def chunk(t, d):
    return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)

png = b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', W, H * F, 8, 6, 0, 0, 0)) \
      + chunk(b'IDAT', zlib.compress(b''.join(rows), 9)) + chunk(b'IEND', b'')
out = os.path.join(os.path.dirname(__file__), '..', 'src/main/resources/assets/dpb_ai/textures/vfx/fire_wall.png')
open(out, 'wb').write(png)
print('ok', out)
