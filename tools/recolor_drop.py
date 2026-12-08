# DPB mod 1.0.5: gota de fuego morada (drop_purple / drop_head_purple) para las bolas de Bilinear/Trilinear: mismas
# funciones de lectura/escritura PNG y recoloreado que recolor_ee.py. Uso: python3 tools/recolor_drop.py
import os
src = open(os.path.join(os.path.dirname(__file__), 'recolor_ee.py')).read()
exec(src[:src.index('src, dst = sys.argv')])
d = os.path.join(os.path.dirname(__file__), '..', 'mod', 'src', 'main', 'resources', 'assets', 'dpb_ai', 'textures', 'vfx')
for n in ('drop', 'drop_head'):
    w, h, px = read(os.path.join(d, n + '.png'))
    for i in range(0, len(px), 4):
        if px[i + 3] == 0: continue
        px[i], px[i + 1], px[i + 2] = recolor(px[i], px[i + 1], px[i + 2])
    write(os.path.join(d, n + '_purple.png'), w, h, px)
    print(n, w, h)
