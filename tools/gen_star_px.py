# DPB mod 1.0.2g: estrella gemini de 4 puntas en pixel art (16x16, blanca con alfa escalonado, se tiñe al dibujar) -> spark4.png
import zlib, struct, sys
N = 16; C = 7
px = [[(0, 0, 0, 0)] * N for _ in range(N)]
STEP = [255, 255, 230, 190, 150, 110, 70, 40]
for y in range(N):
    for x in range(N):
        dx, dy = abs(x - C), abs(y - C)
        a = 0
        if dx + dy <= 2: a = 255
        elif dx == 0 and dy <= 7: a = STEP[dy]
        elif dy == 0 and dx <= 7: a = STEP[dx]
        elif (dx == 1 and dy <= 3) or (dy == 1 and dx <= 3): a = 150
        if a: px[y][x] = (255, 255, 255, a)
raw = b''.join(b'\0' + bytes(v for p in row for v in p) for row in px)
def chunk(t, d): return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
png = b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', N, N, 8, 6, 0, 0, 0)) + chunk(b'IDAT', zlib.compress(raw)) + chunk(b'IEND', b'')
open(sys.argv[1], 'wb').write(png)
