# DPB mod 1.0.2i: recolorea las texturas de particulas de Explosive Enhancement (MIT, de Euphony/superkat) a morado/rosa
# para los assets de DPB (dentro del mod). Uso: python3 recolor_ee.py <carpeta de particle del jar> <carpeta de salida>
# fuego (naranja/amarillo) -> rosa/magenta, chispas -> rosa claro, humo gris -> gris morado; se respeta la luminosidad.
import sys, os, zlib, struct, colorsys

def read(p):
    d = open(p, 'rb').read(); i = 8; idat = b''
    while i < len(d):
        l = struct.unpack('>I', d[i:i + 4])[0]; t = d[i + 4:i + 8]; c = d[i + 8:i + 8 + l]
        if t == b'IHDR': w, h = struct.unpack('>II', c[:8])
        if t == b'IDAT': idat += c
        i += 12 + l
    raw = zlib.decompress(idat); bpp = 4; stride = w * bpp
    out = bytearray(); prev = bytearray(stride); pos = 0
    for y in range(h):
        f = raw[pos]; line = bytearray(raw[pos + 1:pos + 1 + stride]); pos += 1 + stride
        for x in range(stride):
            a = line[x - bpp] if x >= bpp else 0; b = prev[x]; c = prev[x - bpp] if x >= bpp else 0
            if f == 1: line[x] = (line[x] + a) & 255
            elif f == 2: line[x] = (line[x] + b) & 255
            elif f == 3: line[x] = (line[x] + (a + b) // 2) & 255
            elif f == 4:
                pa = abs(b - c); pb = abs(a - c); pc = abs(a + b - 2 * c)
                pr = a if pa <= pb and pa <= pc else b if pb <= pc else c
                line[x] = (line[x] + pr) & 255
        out += line; prev = line
    return w, h, out

def write(p, w, h, px):
    raw = b''.join(b'\0' + bytes(px[y * w * 4:(y + 1) * w * 4]) for y in range(h))
    ch = lambda t, d: struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    open(p, 'wb').write(b'\x89PNG\r\n\x1a\n' + ch(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0)) + ch(b'IDAT', zlib.compress(raw, 9)) + ch(b'IEND', b''))

def recolor(r, g, b):
    h, l, s = colorsys.rgb_to_hls(r / 255, g / 255, b / 255)
    if s < 0.15:   # humo / gris: tinte morado suave
        h, s = 0.78, max(s, 0.18 + 0.1 * (1 - l))
    else:          # fuego: rojo->morado oscuro, naranja->magenta, amarillo->rosa claro
        t = min(1.0, max(0.0, h / 0.17))
        h = 0.76 + t * 0.15
        s = min(1.0, s * 1.05)
    r2, g2, b2 = colorsys.hls_to_rgb(h % 1.0, l, s)
    return int(r2 * 255), int(g2 * 255), int(b2 * 255)

src, dst = sys.argv[1], sys.argv[2]
os.makedirs(dst, exist_ok=True)
for f in sorted(os.listdir(src)):
    if not f.endswith('.png') or f.startswith('underwater') or f.startswith('bubble'): continue
    w, h, px = read(os.path.join(src, f))
    for i in range(0, len(px), 4):
        if px[i + 3] == 0: continue
        px[i], px[i + 1], px[i + 2] = recolor(px[i], px[i + 1], px[i + 2])
    write(os.path.join(dst, f), w, h, px)
print('ok')
