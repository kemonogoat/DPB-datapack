# DPB AI 2.2: texturas de color propias (no copiadas de ninguna imagen).
#  shockwave.png: onda expansiva de disparo de fuego (8 fotogramas 256x256 en tira vertical): anillo doble naranja con nucleo
#                 blanco, destellos radiales, 2 llamaradas y chispas que salen. El mod la escala (sprite) y la desvanece.
#  shockwave_ice.png (2.3.0): la misma en azul.
#  impact.png / snowflake.png (2.3.0): ver tools/gen_fx_hit.py.
#  shell.png:     casquillo (rectangulo con borde suave), blanco; el color lo pone el mod.
# Uso: python3 tools/gen_fx.py
import os, math
import numpy as np
from PIL import Image
D = os.path.join(os.path.dirname(__file__), '..', 'src/main/resources/assets/dpb_ai/textures/vfx')
S, N = 256, 8
rng = np.random.default_rng(11)
yy, xx = np.mgrid[0:S, 0:S].astype(np.float32)
cx = cy = (S - 1) / 2
dx, dy = (xx - cx) / (S / 2), (yy - cy) / (S / 2)
R = np.hypot(dx, dy); A = np.arctan2(dy, dx)
ORANGE = np.array([1.0, 0.45, 0.06]); HOT = np.array([1.0, 0.7, 0.3]); WHITE = np.array([1.0, 1.0, 1.0])
streaks = [(i * 2 * math.pi / 12 + rng.uniform(-0.2, 0.2), rng.uniform(0.3, 0.44), rng.uniform(0.012, 0.022)) for i in range(12)]
flares = [rng.uniform(0, 2 * math.pi) for _ in range(2)]
sparks = [(rng.uniform(0, 2 * math.pi), rng.uniform(0.5, 0.62), rng.uniform(0.1, 0.45)) for _ in range(70)]
def g(x, s): return np.exp(-(x / s) ** 2)
def shock(name, ORANGE, HOT):
    frames = []
    for f in range(N):
        t = f / (N - 1)
        img = np.zeros((S, S, 3), np.float32)
        def add(mask, col): img[:] += mask[..., None] * col
        fade = (1 - t) ** 1.2
        # anillo doble (ligeramente desplazados como en un trazo de luz)
        r0 = 0.56
        w = 0.012 + 0.02 * t
        ring1 = g(R - r0, w)
        ring2 = g(np.hypot(dx - 0.02, dy + 0.015) - (r0 - 0.035), w * 0.8) * 0.7
        halo = g(R - r0, 0.09 + 0.05 * t) * 0.35
        add((ring1 + ring2) * fade, HOT)
        add(g(R - r0, w * 0.4) * fade * 0.7, WHITE)
        add(halo * fade, ORANGE)
        # arcos exteriores tenues
        arc = g(R - (r0 + 0.12 + 0.1 * t), 0.012) * np.clip(np.cos(A - 0.9), 0, 1) ** 2 * 0.5
        arc += g(R - (r0 + 0.08 + 0.08 * t), 0.01) * np.clip(np.cos(A + 2.4), 0, 1) ** 2 * 0.45
        add(arc * fade, ORANGE)
        # destellos radiales: salen del anillo y se alargan
        for a, ln, wd in streaks:
            da = np.angle(np.exp(1j * (A - a)))
            st = r0 - 0.12 + 0.18 * t                       # el destello sale hacia fuera
            L = ln * (0.6 + 0.4 * t)
            u = (R - st) / L                                 # 0..1 a lo largo
            m = g(da * R, wd * (1.6 - u)) * np.clip(u / 0.15, 0, 1) * np.clip(1 - u, 0, 1) ** 1.2
            m *= (da * R > -1)                               # un solo lado
            add(m * fade * 2.0, ORANGE)
            add(g(da * R, wd * 0.35) * m * fade * 0.8, WHITE)
        # llamaradas sobre el anillo
        for a in flares:
            px, py = math.cos(a) * r0, math.sin(a) * r0
            d = np.hypot(dx - px, dy - py)
            m = g(d, 0.06) * 1.2 + g(d, 0.15) * 0.4
            add(m * (1 - t) ** 2, HOT)
            add(g(d, 0.03) * (1 - t) ** 2, WHITE)
        # chispas que se alejan
        for a, r, sp in sparks:
            rr = r + sp * t * 0.8
            px, py = math.cos(a) * rr, math.sin(a) * rr
            d = np.hypot(dx - px, dy - py)
            add(g(d, 0.008) * fade * 1.4, HOT)
        # nucleo del primer fotograma (fogonazo)
        add(g(R, 0.3) * max(0, 1 - t * 4) * 0.5, ORANGE)
        img *= np.clip((1 - R) / 0.08, 0, 1)[..., None]       # nada toca el borde
        img = np.clip(img, 0, 1)
        a = np.clip(img.max(axis=2) * 1.1, 0, 1)
        rgb = np.where(a[..., None] > 0, img / np.maximum(a[..., None], 1e-4), 0)
        frames.append(np.dstack([np.clip(rgb, 0, 1), a]))
    sheet = (np.vstack(frames) * 255).astype(np.uint8)
    Image.fromarray(sheet, 'RGBA').save(os.path.join(D, name + '.png'))

shock('shockwave', ORANGE, HOT)
# 2.3.0: misma onda en azul hielo (ice breeze)
shock('shockwave_ice', np.array([0.2, 0.6, 1.0]), np.array([0.6, 0.88, 1.0]))
# casquillo 32x8
h, w = 8, 32
y2, x2 = np.mgrid[0:h, 0:w].astype(np.float32)
a = np.clip(np.minimum(np.minimum(x2 + 0.5, w - 0.5 - x2), np.minimum(y2 + 0.5, h - 0.5 - y2)) / 1.5, 0, 1)
shade = 0.75 + 0.25 * (1 - np.abs(y2 - 3.5) / 3.5)
im = np.dstack([shade, shade, shade, a]) * 255
Image.fromarray(im.astype(np.uint8), 'RGBA').save(os.path.join(D, 'shell.png'))
exec(open(os.path.join(os.path.dirname(__file__), 'gen_fx_hit.py')).read())
print('ok')
