# DPB AI 2.3.0: texturas de impacto (estilo de las capturas del usuario, dibujadas desde cero; 8 fotogramas 256x256, tira vertical,
# blanco sobre negro: el mod pone el color y se ve con mezcla aditiva; modo dir del sprite = plano de cara al tirador)
#  impact.png:    punta con rayos gruesos que se abren hacia atras + rayitas sueltas (fire blaze)
#  snowflake.png: copo de 8 brazos con horquillas en las puntas, puas en V y rayos cortos interiores (ice breeze)
# Se ejecuta desde gen_fx.py (o solo: python3 tools/gen_fx_hit.py)
import os, math
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
DH = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'src/main/resources/assets/dpb_ai/textures/vfx')
SZ, NF, SS = 256, 8, 4                      # tamano, fotogramas, supermuestreo
rng2 = np.random.default_rng(7)

def poly_line(dr, p0, p1, w0, w1):
    """trazo con ancho w0 en p0 y w1 en p1 (en pixeles del supermuestreo)"""
    dx, dy = p1[0] - p0[0], p1[1] - p0[1]
    L = math.hypot(dx, dy) or 1
    nx, ny = -dy / L, dx / L
    dr.polygon([(p0[0] + nx * w0, p0[1] + ny * w0), (p1[0] + nx * w1, p1[1] + ny * w1),
                (p1[0] - nx * w1, p1[1] - ny * w1), (p0[0] - nx * w0, p0[1] - ny * w0)], fill=255)

def finish(layer):
    im = layer.resize((SZ, SZ), Image.LANCZOS)
    glow = im.filter(ImageFilter.GaussianBlur(6))
    a = np.clip(np.asarray(im, np.float32) / 255 + np.asarray(glow, np.float32) / 255 * 0.55, 0, 1)
    return np.dstack([np.ones_like(a), np.ones_like(a), np.ones_like(a), a])

def ease(t): return 1 - (1 - min(1, max(0, t))) ** 3

def sheet(frames, name):
    Image.fromarray((np.vstack(frames) * 255).astype(np.uint8), 'RGBA').save(os.path.join(DH, name))

# ---------- impacto ----------
W = SZ * SS
tip = (0.86 * W, 0.5 * W)
spikes = [(a, l, w) for a, l, w in [(-34, 0.48, 0.030), (-20, 0.62, 0.036), (-7, 0.74, 0.040), (6, 0.70, 0.038),
                                    (19, 0.60, 0.034), (32, 0.46, 0.028), (-45, 0.30, 0.018), (44, 0.32, 0.018)]]
dashes = [(rng2.uniform(0, 2 * math.pi), rng2.uniform(0.28, 0.4), rng2.uniform(0.05, 0.1)) for _ in range(9)]
fr = []
for f in range(NF):
    t = f / (NF - 1)
    lay = Image.new('L', (W, W), 0); dr = ImageDraw.Draw(lay)
    grow = ease(t * 2.2)                    # los rayos salen de la punta
    cut = max(0, (t - 0.45) / 0.55) ** 1.5  # al final se vacian desde la punta
    for a, l, w in spikes:
        ang = math.radians(180 + a)
        ux, uy = math.cos(ang), math.sin(ang)
        L = l * W * grow
        s0 = L * cut
        p0 = (tip[0] + ux * s0, tip[1] + uy * s0); p1 = (tip[0] + ux * L, tip[1] + uy * L)
        w0 = w * W * (1 - cut * 0.6); w1 = max(2, w * W * 0.25)
        if L - s0 > 4: poly_line(dr, p0, p1, w0, w1)
    if t < 0.5:                             # nucleo de la punta
        r = 0.05 * W * (1 - t * 2)
        dr.ellipse([tip[0] - r * 1.6, tip[1] - r, tip[0] + r * 0.6, tip[1] + r], fill=255)
    for a, r, ln in dashes:                 # rayitas sueltas alrededor que se alejan
        rr = (r + 0.12 * t) * W
        cx, cy = 0.55 * W + math.cos(a) * rr, 0.5 * W + math.sin(a) * rr
        ux, uy = math.cos(a), math.sin(a)
        L = ln * W * 0.5 * (1 - t * 0.5)
        if 0.1 < t < 0.95: poly_line(dr, (cx - ux * L, cy - uy * L), (cx + ux * L, cy + uy * L), 5, 5)
    fr.append(finish(lay))
sheet(fr, 'impact.png')

# ---------- copo de nieve ----------
C = W / 2
fr = []
for f in range(NF):
    t = f / (NF - 1)
    lay = Image.new('L', (W, W), 0); dr = ImageDraw.Draw(lay)
    g = ease(t * 2.5)                        # crece del centro
    lw = 5 * SS * 0.5
    for k in range(8):
        a = k * math.pi / 4
        ux, uy = math.cos(a), math.sin(a)
        R = 0.44 * W * g
        end = (C + ux * R, C + uy * R)
        poly_line(dr, (C, C), end, lw, lw * 0.9)
        # horquilla en Y en la punta
        for s in (-1, 1):
            b = a + s * math.radians(40)
            poly_line(dr, end, (end[0] + math.cos(b) * 0.06 * W * g, end[1] + math.sin(b) * 0.06 * W * g), lw * 0.8, lw * 0.6)
        # puas en V a lo largo del brazo (apuntan al centro)
        for d in (0.55, 0.75):
            q = (C + ux * R * d, C + uy * R * d)
            for s in (-1, 1):
                b = a + math.pi + s * math.radians(35)
                poly_line(dr, q, (q[0] + math.cos(b) * 0.07 * W * g, q[1] + math.sin(b) * 0.07 * W * g), lw * 0.7, lw * 0.5)
        # rayo corto interior entre brazos
        b = a + math.pi / 8
        poly_line(dr, (C + math.cos(b) * 0.05 * W, C + math.sin(b) * 0.05 * W),
                  (C + math.cos(b) * 0.24 * W * g, C + math.sin(b) * 0.24 * W * g), lw * 0.7, lw * 0.4)
    r = 0.035 * W * (1.5 - t)
    dr.ellipse([C - r, C - r, C + r, C + r], fill=255)
    fr.append(finish(lay))
sheet(fr, 'snowflake.png')

# ---------- llamita del suelo (2.5.0, explosion de BLAST) ----------
#  flame.png: 8 fotogramas 128x128 con color propio (naranja / amarillo / blanco), la base abajo, lenguas que tiemblan
FS = 128
yy2, xx2 = np.mgrid[0:FS, 0:FS].astype(np.float32)
Y = 1 - yy2 / (FS - 1)                 # 0 abajo, 1 arriba
X = (xx2 - (FS - 1) / 2) / (FS / 2)    # -1..1
fr = []
for f in range(NF):
    ph = f * 2 * math.pi / NF
    sway = 0.12 * np.sin(Y * 7 + ph) * Y + 0.05 * np.sin(Y * 13 - ph * 2) * Y
    top = 0.88 + 0.08 * math.sin(ph * 1.5)
    wid = 0.62 * np.clip(1 - Y / top, 0, 1) ** 1.1 * np.clip(Y / 0.12, 0, 1) ** 0.5
    # dos lenguas laterales
    dd = np.abs(X - sway) / np.maximum(wid, 1e-4)
    m = dd < 1
    col = np.zeros((FS, FS, 3), np.float32)
    col[:] = [1.0, 0.55, 0.12]
    col[dd < 0.62] = [1.0, 0.86, 0.3]
    col[(dd < 0.3) & (Y < 0.5)] = [1.0, 1.0, 0.95]
    a = m.astype(np.float32)
    fr.append(np.dstack([col, a]))
Image.fromarray((np.vstack(fr) * 255).astype(np.uint8), 'RGBA').save(os.path.join(DH, 'flame.png'))

# ---------- gota del proyectil de BLAST (2.6.0) ----------
#  drop.png 64x160: cabeza redonda arriba (v=0 = delante), cola afilada abajo; capas naranja/amarillo/blanco y punto oscuro
#  drop_head.png 64x64: la cabeza sola (se ve cuando la gota viene de frente)
DW, DL, RH = 64, 256, 29.0   # 3.0.0: cola el doble de larga
yy3, xx3 = np.mgrid[0:DL, 0:DW].astype(np.float32) + 0.5
cx3, cy3 = DW / 2, RH + 2
def drop_layers(X, Yp, tail=True):
    dh = np.hypot(X - cx3, Yp - cy3) / RH                       # cabeza
    t = np.clip((Yp - cy3) / (DL - 2 - cy3), 0, 1)
    hw = RH * (1 - t) ** 1.25 + 1e-3
    dt = np.where(Yp > cy3, np.abs(X - cx3) / hw + t * 1.1, 9) if tail else np.full_like(X, 9)
    dn = np.minimum(dh, dt)
    a = np.clip((1 - dn) * RH / 1.5, 0, 1)
    col = np.zeros(X.shape + (3,), np.float32)
    col[:] = [1.0, 0.5, 0.1]
    col[dn < 0.72] = [1.0, 0.86, 0.3]
    col[dn < 0.45] = [1.0, 1.0, 0.95]
    eye = np.hypot(X - cx3, Yp - cy3) < RH * 0.2
    col[eye] = [0.05, 0.03, 0.03]
    return np.dstack([col, a])
Image.fromarray((drop_layers(xx3, yy3) * 255).astype(np.uint8), 'RGBA').save(os.path.join(DH, 'drop.png'))
yy4, xx4 = np.mgrid[0:64, 0:64].astype(np.float32) + 0.5
Image.fromarray((drop_layers(xx4, yy4 + (cy3 - 32), tail=False) * 255).astype(np.uint8), 'RGBA').save(os.path.join(DH, 'drop_head.png'))

# ---------- 2.7.0: estilo pixelado (mas vanilla) ----------
def pixelate(path, w, h, up):
    """reduce a w x h (vecino mas cercano, alpha duro) y vuelve a subir x up sin suavizar"""
    im = Image.open(path).convert('RGBA')
    sm = im.resize((w, h), Image.BOX)
    a = np.asarray(sm).copy()
    a[..., 3] = np.where(a[..., 3] > 100, 255, 0)
    Image.fromarray(a, 'RGBA').resize((w * up, h * up), Image.NEAREST).save(path)
pixelate(os.path.join(DH, 'drop.png'), 16, 64, 4)
pixelate(os.path.join(DH, 'drop_head.png'), 16, 16, 4)

# px.png: cuadradito blanco (brasas)
Image.new('RGBA', (4, 4), (255, 255, 255, 255)).save(os.path.join(DH, 'px.png'))

# smoke_px.png: nube pixelada blanca 16x16 (el mod la tine de negro), subida x4
P16 = np.zeros((16, 16), np.float32)
yy5, xx5 = np.mgrid[0:16, 0:16].astype(np.float32) + 0.5
for (cx_, cy_, r_) in [(6, 9, 4.2), (10, 8, 4.6), (8, 5.5, 3.6), (4, 11, 2.6), (12.5, 11, 2.8)]:
    P16 = np.maximum(P16, (np.hypot(xx5 - cx_, yy5 - cy_) < r_).astype(np.float32))
sm = np.dstack([np.full((16, 16), 255), np.full((16, 16), 255), np.full((16, 16), 255), P16 * 255]).astype(np.uint8)
Image.fromarray(sm, 'RGBA').resize((64, 64), Image.NEAREST).save(os.path.join(DH, 'smoke_px.png'))

# fire_impact.png: estrella de 8 puntas en contorno amarillo + rayitas y puntos, pixelada (64 -> 128), 6 fotogramas
FN, PS = 6, 64
rng3 = np.random.default_rng(5)
pts_r = [1.0 if k % 2 == 0 else 0.48 for k in range(16)]
jit = [rng3.uniform(-0.12, 0.12) for _ in range(16)]
dsh = [(rng3.uniform(0, 2 * math.pi), rng3.uniform(0.62, 0.8), rng3.uniform(0.08, 0.16)) for _ in range(9)]
dots = [(rng3.uniform(0, 2 * math.pi), rng3.uniform(0.55, 0.9)) for _ in range(7)]
fr = []
for f in range(FN):
    t = f / (FN - 1)
    im = Image.new('RGBA', (PS, PS), (0, 0, 0, 0)); dr = ImageDraw.Draw(im)
    sc = (0.45 + 0.55 * ease(t * 1.6)) * PS * 0.36
    poly = []
    for k in range(16):
        an = k * math.pi / 8 + jit[k] * 0.5
        rr = sc * (pts_r[k] + jit[k] * 0.4)
        poly.append((PS / 2 + math.cos(an) * rr, PS / 2 + math.sin(an) * rr))
    dr.line(poly + [poly[0]], fill=(240, 255, 0, 255), width=2)
    if f >= 1:
        for an, r0, ln in dsh:
            r1 = (r0 + 0.1 * t) * PS / 2
            p0 = (PS / 2 + math.cos(an) * r1, PS / 2 + math.sin(an) * r1)
            p1 = (PS / 2 + math.cos(an) * (r1 + ln * PS / 2), PS / 2 + math.sin(an) * (r1 + ln * PS / 2))
            dr.line([p0, p1], fill=(240, 255, 0, 255), width=1)
        for an, r0 in dots:
            r1 = (r0 + 0.06 * t) * PS / 2
            x_, y_ = int(PS / 2 + math.cos(an) * r1), int(PS / 2 + math.sin(an) * r1)
            dr.point((x_, y_), fill=(240, 255, 0, 255))
    fr.append(np.asarray(im.resize((PS * 2, PS * 2), Image.NEAREST), np.float32) / 255)
Image.fromarray((np.vstack(fr) * 255).astype(np.uint8), 'RGBA').save(os.path.join(DH, 'fire_impact.png'))

# ---------- 2.8.0: explosion de BLAST mas pixelada ----------
pixelate(os.path.join(DH, 'flame.png'), 16, 16 * NF, 8)       # llamitas a 16 px por fotograma
yy6, xx6 = np.mgrid[0:16, 0:16].astype(np.float32) + 0.5    # disc_px: disco duro 16x16 (destellos)
dsc = (np.hypot(xx6 - 8, yy6 - 8) < 7.6).astype(np.uint8) * 255
Image.fromarray(np.dstack([np.full((16, 16), 255, np.uint8)] * 3 + [dsc]), 'RGBA').resize((64, 64), Image.NEAREST).save(os.path.join(DH, 'disc_px.png'))

# ---------- 3.1.0 ----------
from PIL import ImageFilter
# flame_aura.png: aura de fuego ovalada (huevo), lenguas que suben, mas brillante abajo en los bordes; 8 fotogramas 128x160, SIN pixelar
AW, AH, AF = 128, 160, 8
yA, xA = np.mgrid[0:AH, 0:AW].astype(np.float32)
U = (xA + 0.5) / AW * 2 - 1; V = 1 - (yA + 0.5) / AH * 2          # V arriba = 1
rngA = np.random.default_rng(11)
ks = [(rngA.integers(3, 9), rngA.uniform(0, 6.28), rngA.uniform(0.5, 1.0)) for _ in range(7)]
frA = []
for f in range(AF):
    ph = f / AF * 2 * math.pi
    a_ = 0.78 * (1 - 0.22 * V)                                      # mas ancho abajo
    d = np.sqrt((U / a_) ** 2 + ((V + 0.05) / 0.92) ** 2)
    n = np.zeros_like(U)
    for k, p0, w in ks:                                             # lenguas verticales que suben (bucle de 8 fotogramas)
        n += w * np.sin(U * k * 3.1 + p0 + np.sin(V * 4 - ph * 2) * 0.6) * (0.5 + 0.5 * np.sin(V * 6 - ph * k * 0.5 + p0))
    n = 0.5 + 0.5 * np.tanh(n * 0.7)
    shell = np.exp(-((d - 0.86) / (0.11 + 0.08 * n)) ** 2)
    inner = np.clip(1 - d, 0, 1) ** 0.6 * 0.22 * (d < 0.9)
    top = np.clip(1.15 - 0.6 * (V + 1) / 2 * 1.4, 0.25, 1)           # se apaga hacia arriba
    hot = np.exp(-((V + 0.72) / 0.18) ** 2) * np.exp(-((np.abs(U) - 0.62) / 0.16) ** 2)   # puntos blancos abajo a los lados
    tongues = np.clip(np.exp(-((d - 0.95 - 0.12 * n) / 0.09) ** 2) * (n > 0.55) * (V > -0.6), 0, 1) * 0.7
    bot = 1 - 0.7 * np.exp(-(U / 0.4) ** 2) * np.clip(-(V + 0.4) * 2.5, 0, 1)          # abajo en el centro mas oscuro
    b = np.clip((shell * (0.45 + 0.75 * n) + inner * n + tongues) * top * bot + hot * 1.4, 0, 1.6)
    col = np.zeros(U.shape + (3,), np.float32)
    col[..., 0] = np.clip(0.45 + b * 1.2, 0, 1)
    col[..., 1] = np.clip(b * 0.75 - 0.1, 0, 1) + np.clip(b - 1.0, 0, 1) * 0.5
    col[..., 2] = np.clip(b - 0.9, 0, 1) * 1.2
    al = np.clip(b * 1.1, 0, 1)
    im = Image.fromarray((np.dstack([np.clip(col, 0, 1), al]) * 255).astype(np.uint8), 'RGBA').filter(ImageFilter.GaussianBlur(1.6))
    frA.append(np.asarray(im))
Image.fromarray(np.vstack(frA), 'RGBA').save(os.path.join(DH, 'flame_aura.png'))

# snow_dot.png: bolita blanca suave (sin pixelar)
ys, xs = np.mgrid[0:32, 0:32].astype(np.float32) + 0.5
ds = np.hypot(xs - 16, ys - 16) / 14
Image.fromarray(np.dstack([np.full((32, 32), 255, np.uint8)] * 3 + [(np.clip((1 - ds) * 3, 0, 1) * 255).astype(np.uint8)]), 'RGBA').save(os.path.join(DH, 'snow_dot.png'))

def px_img(arr16, up=4):
    return Image.fromarray(arr16, 'RGBA').resize((arr16.shape[1] * up, arr16.shape[0] * up), Image.NEAREST)
# sonic_orb.png 16x16: nucleo blanco, anillo cian, halo cian oscuro (aditivo)
y6, x6 = np.mgrid[0:16, 0:16].astype(np.float32) + 0.5
r6 = np.hypot(x6 - 8, y6 - 8)
o = np.zeros((16, 16, 4), np.uint8)
o[r6 < 7.5] = (20, 110, 105, 255)
o[r6 < 5.5] = (79, 240, 224, 255)
o[r6 < 3.2] = (255, 255, 255, 255)
px_img(o).save(os.path.join(DH, 'sonic_orb.png'))
# ring_px.png 32x32: anillo pixelado de 1 px
y7, x7 = np.mgrid[0:32, 0:32].astype(np.float32) + 0.5
r7 = np.hypot(x7 - 16, y7 - 16)
rg = np.zeros((32, 32, 4), np.uint8); rg[(r7 > 14) & (r7 < 15.3)] = (255, 255, 255, 255)
px_img(rg).save(os.path.join(DH, 'ring_px.png'))
# sonic_star.png 32x32: estrella de puntas irregular (contorno cian claro, relleno cian oscuro), pixelada
im = Image.new('RGBA', (32, 32), (0, 0, 0, 0)); dr = ImageDraw.Draw(im)
rngS = np.random.default_rng(4); poly = []
for k in range(22):
    an = k * math.pi * 2 / 22; rr = (14.5 if k % 2 == 0 else 8.5) * rngS.uniform(0.8, 1.05)
    poly.append((16 + math.cos(an) * rr, 16 + math.sin(an) * rr))
dr.polygon(poly, fill=(14, 80, 78, 255), outline=(110, 255, 240, 255))
dr.ellipse((11, 11, 21, 21), fill=(4, 30, 30, 255))
px_img(np.asarray(im)).save(os.path.join(DH, 'sonic_star.png'))

# ---------- 3.2.0: LIFE STEAL (pixelado) ----------
# ls_heart.png 32x32: contorno de corazon rojo con huecos (trazos) ; ls_orb.png 16x16: rojo oscuro / rojo / rosa / nucleo blanco
im = Image.new('RGBA', (32, 32), (0, 0, 0, 0)); dr = ImageDraw.Draw(im)
NH = 400; hp = []
for k in range(NH):
    t = k / NH * 2 * math.pi
    x_ = 16 * math.sin(t) ** 3; y_ = 13 * math.cos(t) - 5 * math.cos(2 * t) - 2 * math.cos(3 * t) - math.cos(4 * t)
    hp.append((16 + x_ * 0.82, 14.5 - y_ * 0.82))
gaps = [(0.30, 0.34), (0.78, 0.81)]                     # 2 huecos: abajo a la derecha y en el lobulo izquierdo (como el dibujo)
for k in range(NH):
    if any(g0 <= k / NH < g1 for g0, g1 in gaps): continue
    dr.line([hp[k], hp[(k + 1) % NH]], fill=(225, 30, 70, 255), width=2)
for (x0, y0, x1, y1) in [(26, 24, 28, 22), (3, 18, 2, 21)]:   # trazos sueltos fuera
    dr.line([(x0, y0), (x1, y1)], fill=(225, 30, 70, 255), width=1)
px_img(np.asarray(im)).save(os.path.join(DH, 'ls_heart.png'))
o = np.zeros((16, 16, 4), np.uint8)
o[r6 < 7.5] = (150, 10, 25, 255)
o[r6 < 6.0] = (230, 40, 60, 255)
o[r6 < 4.0] = (255, 130, 150, 255)
o[r6 < 2.0] = (255, 255, 255, 255)
px_img(o).save(os.path.join(DH, 'ls_orb.png'))
