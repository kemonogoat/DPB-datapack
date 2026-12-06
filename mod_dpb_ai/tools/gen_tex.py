# DPB AI 2.0: genera las texturas propias de efectos (blancas; el color lo pone el mod). Uso: python3 tools/gen_tex.py
import math, random, os
from PIL import Image
D = os.path.join(os.path.dirname(__file__), '..', 'src/main/resources/assets/dpb_ai/textures/vfx')
def save(name, w, h, f):
    im = Image.new('RGBA', (w, h))
    px = im.load()
    for y in range(h):
        for x in range(w):
            a = max(0.0, min(1.0, f(x, y)))
            px[x, y] = (255, 255, 255, int(a * 255))
    im.save(os.path.join(D, name))
# brillo redondo: nucleo fuerte y halo suave
save('glow.png', 64, 64, lambda x, y: (lambda r: math.exp(-r * r * 9) * 0.85 + max(0, 1 - r) ** 3 * 0.4)(math.hypot(x - 31.5, y - 31.5) / 32))
# estela: degradado a lo ancho (v), bordes suaves
save('trail.png', 16, 32, lambda x, y: (lambda v: math.exp(-v * v * 5) * 0.9 + max(0, 1 - abs(v)) * 0.25)((y - 15.5) / 16))
# anillo
save('ring.png', 128, 128, lambda x, y: (lambda r: math.exp(-((r - 0.82) / 0.07) ** 2) + math.exp(-((r - 0.82) / 0.2) ** 2) * 0.35)(math.hypot(x - 63.5, y - 63.5) / 64))
# humo: mancha con ruido
random.seed(7)
blobs = [(random.uniform(18, 46), random.uniform(18, 46), random.uniform(8, 16)) for _ in range(9)]
def smoke(x, y):
    v = sum(math.exp(-((x - bx) ** 2 + (y - by) ** 2) / (2 * r * r)) for bx, by, r in blobs) * 0.55
    edge = max(0, 1 - math.hypot(x - 31.5, y - 31.5) / 32)
    return min(1, v) * edge ** 0.6 * (0.85 + random.random() * 0.15)
save('smoke.png', 64, 64, smoke)
print('ok')
