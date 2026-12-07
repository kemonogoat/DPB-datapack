# DPB mod 1.0.2g: textura de la lava morada que encaja por todos los lados (ruido periodico) y animada en bucle.
# purple_lava.png: 16x16 x 32 fotogramas (quieta) | purple_lava_flow.png: 32x32 x 32 fotogramas (corriendo, baja en bucle)
import zlib, struct, math, random, sys, os

def png(path, w, h, px):
    raw = b''.join(b'\0' + bytes(v for p in px[y * w:(y + 1) * w] for v in p) for y in range(h))
    ch = lambda t, d: struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    open(path, 'wb').write(b'\x89PNG\r\n\x1a\n' + ch(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0)) + ch(b'IDAT', zlib.compress(raw, 9)) + ch(b'IEND', b''))

random.seed(7)
G = 8  # rejilla del ruido (periodica)
grad = [[[random.uniform(0, 2 * math.pi) for _ in range(G)] for _ in range(G)] for _ in range(3)]

def noise(x, y, layer, per):
    # ruido de valores suavizado, periodico en "per" celdas
    x0, y0 = math.floor(x), math.floor(y)
    fx, fy = x - x0, y - y0
    def v(ix, iy): return math.sin(grad[layer][iy % per][ix % per]) * 0.5 + 0.5
    sx, sy = fx * fx * (3 - 2 * fx), fy * fy * (3 - 2 * fy)
    a = v(x0, y0) + (v(x0 + 1, y0) - v(x0, y0)) * sx
    b = v(x0, y0 + 1) + (v(x0 + 1, y0 + 1) - v(x0, y0 + 1)) * sx
    return a + (b - a) * sy

# 1.0.2h: como la referencia del usuario: fondo morado muy oscuro con manchas violeta brillante y motas casi blancas
PAL = [(22, 4, 40), (40, 8, 74), (70, 16, 128), (112, 34, 196), (160, 70, 245), (205, 130, 255), (245, 215, 255)]

def color(t):
    t = max(0.0, min(0.9999, t)) * (len(PAL) - 1)
    i = int(t); f = t - i
    a, b = PAL[i], PAL[i + 1]
    return tuple(int(a[k] + (b[k] - a[k]) * f) for k in range(3)) + (255,)

def frame(S, k, frames, flow):
    out = []
    ph = k / frames * 2 * math.pi
    for y in range(S):
        for x in range(S):
            u, v = x / S, y / S
            if flow: v = (v - k / frames) % 1.0
            # dos capas de ruido que se mueven en circulo (bucle perfecto) + vetas
            n1 = noise(u * 4 + math.cos(ph) * 0.6, v * 4 + math.sin(ph) * 0.6, 0, 4)
            n2 = noise(u * 4 + math.sin(ph) * 1.0 + 1.7, v * 4 - math.cos(ph) * 1.0 + 0.9, 1, 4)   # 1.0.2h: manchas mas grandes
            t = 0.55 * n1 + 0.45 * n2
            vein = 1 - abs(math.sin((n1 * 2.2 + n2) * math.pi))
            t = t * 0.75 + vein ** 6 * 0.45
            # 1.0.2h: contraste: el fondo baja a oscuro y las manchas brillan (como lava del End)
            t = max(0.0, min(1.0, (t - 0.28) * 1.7))
            # pixelado: 4 tonos por escalon de paleta (estilo vanilla)
            t = round(t * 12) / 12
            out.append(color(t))
    return out

def sheet(path, S, frames, flow):
    px = []
    for k in range(frames): px += frame(S, k, frames, flow)
    png(path, S, S * frames, px)
    open(path + '.mcmeta', 'w').write('{"animation": {"frametime": 2, "interpolate": true}}\n')

d = sys.argv[1]
sheet(os.path.join(d, 'purple_lava.png'), 16, 32, False)
sheet(os.path.join(d, 'purple_lava_flow.png'), 32, 32, True)
