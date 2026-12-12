# DPB mod 1.0.3: pasa las figuras de VIRTUE-H/V (vrt/ea_*, ra_*, conv_*, vconv_*, cdrop_*, fh_mark) de particulas vanilla a
# puntos que dibuja el mod (/dpbvfx vfig <nombre> <nf>): los puntos van a mod/src/main/resources/dpb_vfig.txt y cada
# funcion queda solo con sus sonidos y una llamada. Uso: python3 tools/gen_vfig.py (desde la raiz del repo). Idempotente.
import re, os, glob
FN = 'mod/src/main/resources/data/dke/function/vrt'
OUT = 'mod/src/main/resources/dpb_vfig.txt'
NF = 'execute unless score $fv dke.vrt matches 1 run '
COL = {'end_rod': (1, 1, 1, 0.9), 'dragon_breath': (0.8, 0.25, 1, 1.0), 'witch': (0.55, 0.2, 0.8, 0.9), 'electric_spark': (0.9, 0.95, 1, 0.6)}
rL = re.compile(r'^particle minecraft:(\w+)(\{[^}]*\})? \^(\S*) \^(\S*) \^(\S*) ')
rG = re.compile(r'^execute positioned ~(\S*) ~ ~(\S*) positioned over motion_blocking_no_leaves run particle minecraft:(\w+)(\{[^}]*\})? ~ ~(\S*) ~ ')
rW = re.compile(r'^particle minecraft:(\w+)(\{[^}]*\})? ~(\S*) ~(\S*) ~(\S*) ')
def num(v): return float(v) if v else 0.0
def colsz(typ, opt):
    if typ == 'dust':
        m = re.search(r'color:\[([^\]]*)\],scale:([\d.]+)', opt)
        r, g, b = (float(x) for x in m.group(1).split(','))
        return r, g, b, float(m.group(2))
    return COL.get(typ, (1, 1, 1, 0.8))
def hexc(r, g, b): return '%02x%02x%02x' % (int(r * 255), int(g * 255), int(b * 255))
data = {}
if os.path.exists(OUT):
    for ln in open(OUT):
        n, _, rest = ln.rstrip('\n').partition('|'); data[n] = rest
files = []
for pat in ('ea_*', 'ra_*', 'conv_*', 'vconv_*', 'cdrop_*', 'fh_mark'):
    files += glob.glob(f'{FN}/{pat}.mcfunction')
for f in sorted(files):
    name = os.path.basename(f)[:-11]
    keep, pts, hasnf = [], [], False
    for ln in open(f).read().split('\n'):
        nf = ln.startswith(NF)
        body = ln[len(NF):] if nf else ln
        m = rL.match(body); g = rG.match(body); w = rW.match(body)
        if m:
            r, gg, b, s = colsz(m.group(1), m.group(2) or '')
            pts.append(f'L,{num(m.group(3)):g},{num(m.group(4)):g},{num(m.group(5)):g},{hexc(r,gg,b)},{s:g},{int(nf)}')
        elif g:
            r, gg, b, s = colsz(g.group(3), g.group(4) or '')
            pts.append(f'G,{num(g.group(1)):g},{num(g.group(5)):g},{num(g.group(2)):g},{hexc(r,gg,b)},{s:g},{int(nf)}')
        elif w:
            r, gg, b, s = colsz(w.group(1), w.group(2) or '')
            pts.append(f'W,{num(w.group(3)):g},{num(w.group(4)):g},{num(w.group(5)):g},{hexc(r,gg,b)},{s:g},{int(nf)}')
        else:
            if 'dpbvfx vfig' in ln: continue
            keep.append(ln); continue
        hasnf |= nf
    if not pts: continue
    data[name] = ';'.join(pts)
    while keep and keep[-1] == '': keep.pop()
    keep.append('# DPB mod 1.0.3: la figura la dibuja el mod con particulas propias (emisivas, sobre el suelo) / datos: mod dpb_vfig.txt (tools/gen_vfig.py)')
    if hasnf:
        keep.append(f'execute unless score $fv dke.vrt matches 1 run dpbvfx vfig {name} 1')
        keep.append(f'execute if score $fv dke.vrt matches 1 run dpbvfx vfig {name} 0')
    else:
        keep.append(f'dpbvfx vfig {name} 1')
    open(f, 'w').write('\n'.join(keep) + '\n')
with open(OUT, 'w') as o:
    for n in sorted(data): o.write(f'{n}|{data[n]}\n')
print(len(data), 'figuras', sum(v.count(';') + 1 for v in data.values()), 'puntos')
