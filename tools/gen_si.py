# Genera las figuras de particulas de la invocacion (dke:si/sp/t*, dke:si/fig/*) - Ultimate v180
import math, random, os, sys
OUT = sys.argv[1]  # .../data/dke/function/si
random.seed(180)
V = "Ultimate v180"

def frac(x): return x - math.floor(x)
def spike(x, sharp=2.2):
    return (1 - abs(2 * frac(x) - 1)) ** sharp

def resample(pts, step, closed=False):
    if closed: pts = pts + [pts[0]]
    out = [pts[0]]; acc = 0.0
    for i in range(1, len(pts)):
        (x0, y0), (x1, y1) = pts[i-1], pts[i]
        d = math.hypot(x1-x0, y1-y0)
        while acc + d >= step and d > 0:
            t = (step - acc) / d
            x0, y0 = x0 + (x1-x0)*t, y0 + (y1-y0)*t
            out.append((x0, y0)); d = math.hypot(x1-x0, y1-y0); acc = 0.0
        acc += d
    return out

def fc(v): return ("%.2f" % v).rstrip("0") + ("0" if ("%.2f" % v).rstrip("0").endswith(".") else "")
def f2(v): return ("%.2f" % v).rstrip('0').rstrip('.') if abs(v) > 0.004 else "0"

def pline(p):
    x, y, (r, g, b), s = p
    return "particle minecraft:dust{color:[%s,%s,%s],scale:%s} ^%s ^%s ^ 0 0 0 0 1 force @s" % (fc(r), fc(g), fc(b), fc(s), f2(x), f2(y))

def write(path, head, lines):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as f:
        f.write(head + "\n" + "\n".join(lines) + "\n")

YEL = (0.95, 1.0, 0.38); MAG = (1.0, 0.3, 0.95); GLOW = (1.0, 0.97, 0.8); TEAL = (0.35, 0.85, 0.8)
DARK = (0.11, 0.03, 0.17); FILL = (0.06, 0.01, 0.1); VEIN = (0.92, 0.32, 1.0); PINK = (1.0, 0.45, 1.0)

# ---------------- BLOOM (ojo) ----------------
def bloom(ph, g=1.0):
    pts = []
    def ring(a, b, k, amp, col, sc, step, gap=None, ph0=0.0):
        raw = []
        for i in range(1400):
            phi = 2*math.pi*i/1400
            c = abs(math.cos(phi))
            r = 1 + amp*(0.35 + 0.65*c)*spike(k*phi/(2*math.pi) + ph0 + ph)
            raw.append((a*math.cos(phi)*r, b*math.sin(phi)*r, phi))
        res = resample([(x, y) for x, y, _ in raw], step, closed=True)
        for x, y in res:
            phi = math.atan2(y/b, x/a)
            if gap and math.sin(3*phi + gap + ph*2*math.pi*0.5) > 0.78: continue
            pts.append((x*g, y*g, col, sc))
    ring(8.6, 2.7, 11, 0.42, YEL, 1.1, 0.38)
    ring(13.2, 4.5, 9, 0.5, MAG, 1.25, 0.4, gap=0.6, ph0=0.37)
    ring(15.4, 5.6, 7, 0.35, MAG, 0.8, 0.75, gap=2.1, ph0=0.71)
    rnd = random.Random(int(ph*100) + 7)
    for _ in range(45):
        u, v = rnd.uniform(-1, 1), rnd.uniform(-1, 1)
        if u*u + v*v > 1: continue
        pts.append((7.5*u*g, 2.1*v*g, GLOW, 0.6))
    for i in range(18):
        a = 2*math.pi*i/18
        pts.append((1.9*math.cos(a)*g, 1.9*math.sin(a)*g, TEAL, 0.7))
    return pts

# ---------------- DRAGON ----------------
SC = 0.85
def mirror(poly): return [(-x, y) for x, y in poly]
HEAD = [(1.3,5.5),(1.6,7.0),(2.0,8.2),(2.9,9.5),(2.0,9.3),(1.8,10.4),(1.0,11.2),(0,11.5)]
NECK = [(1.3,5.5),(1.5,4.3),(2.4,3.4)]
LEAD = [(2.4,3.4),(5,4.6),(9,5.6),(13,5.4),(16.5,4.0),(18.5,2.0),(19.2,0.0)]
TRAIL = [(19.2,0.0),(17.2,-1.2),(18.0,-3.0),(15.5,-2.4),(16.0,-4.6),(13.2,-3.4),(13.0,-5.8),(10.6,-4.0),(9.6,-6.4),(7.8,-4.2),(6.6,-6.0),(5.0,-3.6),(3.2,-4.4),(2.3,-2.5)]
BODY = [(2.3,-2.5),(2.1,-5),(1.9,-7.5),(2.0,-9.5),(1.2,-10.2),(0.7,-9.3),(0.5,-7.8),(0,-7.4)]
TAIL = [(0,-7.4),(0.3,-9.0),(-0.2,-11.0),(0.8,-12.5),(1.8,-12.8)]
VEINS = [[(2.8,1.8),(6,2.6),(9,2.2),(12.5,2.9),(15.5,1.4)], [(9,2.2),(11,0.8),(13,0.3)],
         [(3,0.2),(6.5,0.6),(9.5,-0.6),(12.5,-1.0)], [(6.5,0.6),(8,-1.6)], [(3.2,-1.6),(5.5,-2.0),(7.5,-3.0)],
         [(12.5,2.9),(14.5,3.6)]]
MARKS = [(11.5,-3.2,1.1,0.35,-35), (6.0,-3.4,0.9,0.3,-40)]

def wing_poly():
    return LEAD + TRAIL[1:]

def inside(pt, poly):
    x, y = pt; c = False; n = len(poly)
    for i in range(n):
        x1, y1 = poly[i]; x2, y2 = poly[(i+1) % n]
        if (y1 > y) != (y2 > y) and x < (x2-x1)*(y-y1)/(y2-y1) + x1: c = not c
    return c

def dragon_base():
    """lista de (x, y, col, scale, w) con w=1 si es ala (se estira), lado derecho y espejo"""
    pts = []
    def add(poly, col, sc, step, w, both=True):
        for x, y in resample(poly, step):
            pts.append((x, y, col, sc, w))
            if both: pts.append((-x, y, col, sc, w))
    add(HEAD, DARK, 1.25, 0.33, 0); add(NECK, DARK, 1.25, 0.33, 0)
    add(LEAD, DARK, 1.3, 0.34, 1); add(TRAIL, DARK, 1.3, 0.34, 1)
    add(BODY, DARK, 1.25, 0.33, 0); add(TAIL, DARK, 1.15, 0.33, 0, both=False)
    for v in VEINS: add(v, VEIN, 0.8, 0.36, 1)
    # llamas moradas por fuera del borde de ataque y la punta
    edge = resample(LEAD[1:] + TRAIL[1:4], 0.12)
    fl = []
    for i in range(1, len(edge)-1):
        (x0, y0), (x1, y1) = edge[i-1], edge[i+1]
        nx, ny = (y1-y0), -(x1-x0); d = math.hypot(nx, ny) or 1
        nx, ny = nx/d, ny/d
        if ny < 0 and edge[i][0] < 17: nx, ny = -nx, -ny
        o = 0.7 + 1.1*spike(i/22.0, 3)
        fl.append((edge[i][0]+nx*o, edge[i][1]+ny*o))
    flr = resample(fl, 0.4)
    for j, (x, y) in enumerate(flr):
        if math.sin(j*0.35) > 0.82: continue
        pts.append((x, y, MAG, 1.05, 1)); pts.append((-x, y, MAG, 1.05, 1))
    for cx, cy, a, b, ang in MARKS:
        t = math.radians(ang)
        for i in range(14):
            u = 2*math.pi*i/14
            for k in (1.0, 0.5):
                ex, ey = a*k*math.cos(u), b*k*math.sin(u)*(1.4 if math.cos(u) > 0 else 0.8)
                x = cx + ex*math.cos(t) - ey*math.sin(t); y = cy + ex*math.sin(t) + ey*math.cos(t)
                pts.append((x, y, PINK, 0.9, 1)); pts.append((-x, y, PINK, 0.9, 1))
    for s in (1, -1):  # ojos del dragon
        for i in range(5):
            u = math.pi*(0.15 + 0.7*i/4)
            pts.append((s*(0.85 + 0.35*math.cos(u)), 9.4 + 0.45*math.sin(u) - 0.2, PINK, 0.8, 0))
    # relleno oscuro (masa de la silueta)
    rnd = random.Random(5)
    wp = wing_poly(); bp = [(2.4,3.4)] + BODY[:-1] + [(0,-7.4),(-0.5,-7.8)] + [(-x, y) for x, y in reversed(BODY[:-1])] + [(-2.4,3.4)]
    hp = HEAD + list(reversed(mirror(HEAD)))[1:]
    for _ in range(900):
        x, y = rnd.uniform(0, 19), rnd.uniform(-7, 6)
        if inside((x, y), wp) and rnd.random() < 0.55:
            pts.append((x, y, FILL, 1.7, 1)); pts.append((-x, y, FILL, 1.7, 1))
    for _ in range(160):
        x, y = rnd.uniform(-2.4, 2.4), rnd.uniform(-10, 11.5)
        if inside((x, y), bp) or inside((x, y), hp): pts.append((x, y, FILL, 1.7, 0))
    return pts

DB = dragon_base()

def dragon(s=1.0, flap=0.0, stretch=1.0):
    out = []
    for x, y, col, sc, w in DB:
        if w:
            ax = abs(x); sg = 1 if x >= 0 else -1
            nx = sg*(2.3 + (ax-2.3)*s)
            ny = 3.4 + (y-3.4)*(0.55 + 0.45*min(s, 1.0)) + (1-min(s, 1.0))*1.5
            ww = max(0.0, (ax-2.3)/17.0) ** 1.5
            ny += flap*ww
            x, y = nx, ny
        out.append((x*SC, y*SC*stretch, col, sc))
    return out

def drop_fill(pts, keep):
    rnd = random.Random(int(keep*1000))
    return [p for p in pts if p[2] != FILL or rnd.random() < keep]

fdir = os.path.join(OUT, "fig")
os.makedirs(fdir, exist_ok=True)
for f in os.listdir(fdir): os.remove(os.path.join(fdir, f))
H = "# %s: figura de particulas %%s de la invocacion (generada por scratchpad/s/gen_si.py) / ejecutor: jugador que la ve, posicion del ojo mirando al jugador / forzar: automatico (si/view)" % V
# bloom crece
for i, g in enumerate((0.25, 0.5, 0.75, 1.0)):
    write(os.path.join(fdir, "b_g%d.mcfunction" % (i+1)), H % ("bloom (crece %d)" % (i+1)), [pline(p) for p in bloom(0.0, g)])
for f in range(4):
    write(os.path.join(fdir, "b_f%d.mcfunction" % f), H % ("bloom (parpadeo %d)" % f), [pline(p) for p in bloom(f*0.25)])
# transicion bloom -> dragon con alas plegadas
src = bloom(0.0); tgt = drop_fill(dragon(0.45), 0.5)
def ang(x, y): return math.atan2(y*2.6, x)
srcang = [(ang(p[0], p[1]), p) for p in src]
rnd = random.Random(3); used = set(); pairs = []
for t in tgt:
    a = ang(t[0], t[1])
    best = sorted(range(len(srcang)), key=lambda i: abs(math.atan2(math.sin(srcang[i][0]-a), math.cos(srcang[i][0]-a))))[:4]
    i = rnd.choice(best); used.add(i); pairs.append((src[i], t))
unused = [src[i] for i in range(len(src)) if i not in used]
def lerp(a, b, k): return a + (b-a)*k
for m in range(1, 9):
    k = m/8.0; e = k*k*(3-2*k)
    lines = []
    for s_, t in pairs:
        col = tuple(lerp(s_[2][j], t[2][j], e) for j in range(3))
        lines.append(pline((lerp(s_[0], t[0], e), lerp(s_[1], t[1], e), col, lerp(s_[3], t[3], e))))
    keep = 1 - e
    for p in unused:
        if rnd.random() < keep: lines.append(pline(p))
    write(os.path.join(fdir, "m%d.mcfunction" % m), H % ("transicion %d/8" % m), lines)
# alas se estiran (impacto)
for i, s in enumerate((0.6, 0.85, 1.08, 1.16, 1.07, 1.0)):
    write(os.path.join(fdir, "s%d.mcfunction" % (i+1)), H % ("alas se estiran %d" % (i+1)), [pline(p) for p in drop_fill(dragon(s), 0.6)])
# reposo con aleteo suave
for i in range(6):
    fl = 1.3*math.sin(2*math.pi*i/6)
    write(os.path.join(fdir, "i%d.mcfunction" % i), H % ("aleteo %d" % i), [pline(p) for p in drop_fill(dragon(1.0, fl), 0.7)])
# subida rapida (estirada + estela)
up = drop_fill(dragon(0.9, -1.5, 1.25), 0.4)
trail = []
for x, y, col, sc in up:
    if col in (MAG, PINK, VEIN) and random.random() < 0.5:
        for k in (1, 2, 3): trail.append((x, y - k*1.3, col, sc*(1 - k*0.22)))
write(os.path.join(fdir, "up.mcfunction"), H % "subida al cielo", [pline(p) for p in up + trail])

# ---------------- ESPIRAL (0..41) ----------------
sdir = os.path.join(OUT, "sp"); os.makedirs(sdir, exist_ok=True)
for f in os.listdir(sdir): os.remove(os.path.join(sdir, f))
COLS = [(1, 1, 1), (0.8, 0.6, 1.0), (1.0, 0.45, 0.95), (1.0, 0.95, 0.6)]
for t in range(42):
    uh = t/41.0; lines = []
    for arm in range(4):
        for j in range(12):
            u = uh - j*0.016
            if u < 0: break
            r = 26*(1-u)**1.3 + 0.6
            th = arm*math.pi/2 + u*4*math.pi
            x, z, y = r*math.cos(th), r*math.sin(th), -20 + 24*u
            c = COLS[arm]; sc = 1.7 - j*0.09
            lines.append("particle minecraft:dust{color:[%s,%s,%s],scale:%s} ~%s ~%s ~%s 0 0 0 0 1 force" % (fc(c[0]), fc(c[1]), fc(c[2]), fc(sc), f2(x), f2(y), f2(z)))
            if j == 0: lines.append("particle minecraft:end_rod ~%s ~%s ~%s 0 0 0 0 1 force" % (f2(x), f2(y), f2(z)))
    write(os.path.join(sdir, "t%d.mcfunction" % t), "# %s: espiral de la invocacion, tick %d (generada por scratchpad/s/gen_si.py) / ejecutor: marcador dke.si.c sobre el pincho / forzar: automatico (si/run)" % (V, t), lines)
print("ok", len(DB), len(pairs))
