#!/usr/bin/env python3
# DPB mod 1.0.69: genera docs/FUNCIONES.md (indice de todas las funciones del mod: descripcion,
# quien las llama, a quien llaman, ganchos /dpbhook y /dpbvfx) y un informe de optimizacion
# (funciones a las que no llega nada, coste por tick) / ejecutor: a mano / forzar:
#   python3 -I kit/tools/gen_docs.py repo            -> escribe repo/docs/FUNCIONES.md
#   python3 -I kit/tools/gen_docs.py repo --report   -> ademas, informe en la salida
import json, os, re, sys
from collections import defaultdict

ROOT = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else 'repo')
REPORT = '--report' in sys.argv
RES = os.path.join(ROOT, 'mod/src/main/resources')
DATA = os.path.join(RES, 'data')
JAVA = os.path.join(ROOT, 'mod/src/main/java')

CALL = re.compile(r'(?<![\w#])function\s+(#?[a-z0-9_.\-]+:[a-z0-9_./\-$()]+)')
HOOK = re.compile(r'\b(dpbhook|dpbvfx|dpbqte)\s+([a-z_0-9]+)')
SEL = re.compile(r'@e\[')
CMT = re.compile(r'^#\s?(.*)')
# comentario de cabecera historico ("Ultimate v99: ...", "DPB mod 1.0.4: ...")
VER = re.compile(r'^(?:Ultimate v\d+|DPB mod [\d.]+|DPB [\d.]+)\s*:\s*', re.I)


def fid(ns, rel):
    return ns + ':' + rel[:-len('.mcfunction')].replace(os.sep, '/')


# --- leer funciones ---
funcs = {}        # id -> dict(path, lines, desc, calls, sched, hooks, sel)
for ns in sorted(os.listdir(DATA)):
    fdir = os.path.join(DATA, ns, 'function')
    if not os.path.isdir(fdir):
        continue
    for dp, _, fs in os.walk(fdir):
        for f in fs:
            if not f.endswith('.mcfunction'):
                continue
            p = os.path.join(dp, f)
            i = fid(ns, os.path.relpath(p, fdir))
            txt = open(p, encoding='utf-8', errors='replace').read().splitlines()
            desc, calls, sched, hooks, sel = [], [], [], set(), 0
            for ln in txt:
                s = ln.strip()
                m = CMT.match(s)
                if m:
                    if not calls and not sel:
                        desc.append(m.group(1))
                    continue
                for c in CALL.finditer(s):
                    (sched if 'schedule function' in s else calls).append(c.group(1))
                if 'dpbqte' in s:
                    calls += [t for t in re.findall(r'[a-z_]+:[a-z0-9_/]+', s) if t != 'dke:none']
                for h in HOOK.finditer(s):
                    hooks.add(h.group(1) + ' ' + h.group(2))
                sel += len(SEL.findall(s))
            funcs[i] = dict(path=p, n=len([l for l in txt if l.strip() and not l.strip().startswith('#')]),
                            desc=desc, calls=calls, sched=sched, hooks=hooks, sel=sel)

# --- etiquetas de funcion ---
tags = defaultdict(list)
for ns in os.listdir(DATA):
    tdir = os.path.join(DATA, ns, 'tags/function')
    if not os.path.isdir(tdir):
        continue
    for dp, _, fs in os.walk(tdir):
        for f in fs:
            if f.endswith('.json'):
                t = '#' + fid(ns, os.path.relpath(os.path.join(dp, f), tdir).replace('.json', '.mcfunction'))
                for v in json.load(open(os.path.join(dp, f))).get('values', []):
                    tags[t].append(v if isinstance(v, str) else v.get('id'))

# --- raices: etiquetas, logros, Java ---
roots = defaultdict(set)   # id -> motivos
for t, vs in tags.items():
    for v in vs:
        roots[v].add('etiqueta ' + t)
for ns in os.listdir(DATA):
    adir = os.path.join(DATA, ns, 'advancement')
    if not os.path.isdir(adir):
        continue
    for dp, _, fs in os.walk(adir):
        for f in fs:
            if f.endswith('.json'):
                try:
                    r = json.load(open(os.path.join(dp, f))).get('rewards', {}).get('function')
                except Exception:
                    r = None
                if r:
                    roots[r].add('logro ' + ns + ':' + os.path.relpath(os.path.join(dp, f), adir)[:-5])
java_lits = defaultdict(set)
java_pre = []
for dp, _, fs in os.walk(JAVA):
    for f in fs:
        if f.endswith('.java'):
            src = open(os.path.join(dp, f), encoding='utf-8').read()
            for lit in re.findall(r'"([^"\n]*)"', src):
                m = re.search(r'dke:([a-z0-9_/]+/)$', lit)
                if m:
                    java_pre.append(('dke:' + m.group(1), f[:-5]))
                for w in re.findall(r'(?:dke:)?[a-z0-9_]+(?:/[a-z0-9_]+)+|[a-z_]+:[a-z0-9_/]+', lit):
                    java_lits[w].add(f[:-5])
prefixes = []   # (prefijo, motivo): llamadas con macro o ids montados en Java
for i in funcs:
    ns, rel = i.split(':', 1)
    for key in (i, rel if ns == 'dke' else None):
        if key and key in java_lits:
            roots[i].add('Java ' + ', '.join(sorted(java_lits[key])))
    for pre, cls in java_pre:
        if i.startswith(pre):
            roots[i].add('Java ' + cls)
    if i.startswith('dke:force/'):
        roots[i].add('/dpb attack')
    if i.startswith('dke:test/'):
        roots[i].add('prueba a mano')

# --- grafo ---
callers = defaultdict(set)
for i, d in funcs.items():
    for c in d['calls'] + d['sched']:
        if '$(' in c:
            prefixes.append((c.split('$(')[0], i))
            continue
        for t in (tags.get(c, []) if c.startswith('#') else [c]):
            callers[t].add(i)
for pre, by in prefixes:
    for i in funcs:
        if i.startswith(pre):
            callers[i].add(by + ' (macro)')


def reach(starts, sched=True):
    seen, st = set(), list(starts)
    while st:
        i = st.pop()
        if i in seen or i not in funcs:
            continue
        seen.add(i)
        d = funcs[i]
        nxt = d['calls'] + (d['sched'] if sched else [])
        for c in nxt:
            if '$(' in c:
                st += [k for k in funcs if k.startswith(c.split('$(')[0])]
            elif c.startswith('#'):
                st += tags.get(c, [])
            else:
                st.append(c)
    return seen


live = reach(list(roots))
dead = sorted(set(funcs) - live)
per_tick = reach(tags.get('#minecraft:tick', []), sched=False)


def short(i):
    return i[4:] if i.startswith('dke:') else i


def clean(desc):
    out = []
    for l in desc:
        l = VER.sub('', l).strip()
        if l:
            out.append(l)
    return out


# --- escribir FUNCIONES.md ---
groups = defaultdict(list)
for i in sorted(funcs):
    ns, rel = i.split(':', 1)
    g = ns + ':' + (rel.split('/')[0] if '/' in rel else '(raiz)')
    groups[g].append(i)

o = ['# Funciones de Dragon Prime Battle', '',
     'Generado por `tools/gen_docs.py` (no editar a mano: se rehace en cada version).',
     'Las rutas sin espacio de nombres son de `dke:`. "Llamada por" incluye `schedule`, etiquetas,',
     'logros y Java. La descripcion es el primer comentario de cada archivo (la mas reciente primero).',
     '', f'Total: {len(funcs)} funciones en {len(groups)} carpetas; '
     f'{len(per_tick)} alcanzables cada tick desde `gate/tick`.', '', '## Carpetas', '']
for g in groups:
    o.append(f'- [`{g}`](#{re.sub(r"[^a-z0-9_-]", "", g.replace(":", "").replace("(", "").replace(")", ""))}) ({len(groups[g])})')
for g, ids in groups.items():
    o += ['', f'## {g}', '']
    for i in ids:
        d = funcs[i]
        desc = clean(d['desc'])
        part = ''
        if desc and desc[0].startswith('parte de '):
            part, desc = '[' + desc[0] + '] ', desc[1:]
        if desc and desc[0].startswith('ATAQUE ') and len(desc) > 1:
            desc = [desc[0][7:] + ': ' + desc[1].replace('ATAQUE que hace: ', '')]
        o.append(f'- **`{short(i)}`**' + (f': {part}{desc[0]}' if desc else (': ' + part if part else '')))
        cs = sorted(set(short(c) for c in d['calls']))
        ss = sorted(set(short(c) for c in d['sched']))
        by = sorted(set(short(c) for c in callers.get(i, ())) | roots.get(i, set()))
        if by:
            o.append('  - llamada por: ' + ', '.join(f'`{b}`' if ':' in b or '/' in b else b for b in by))
        if cs:
            o.append('  - llama: ' + ', '.join(f'`{c}`' for c in cs))
        if ss:
            o.append('  - programa: ' + ', '.join(f'`{c}`' for c in ss))
        if d['hooks']:
            o.append('  - ganchos: ' + ', '.join(f'`{h}`' for h in sorted(d['hooks'])))
os.makedirs(os.path.join(ROOT, 'docs'), exist_ok=True)
open(os.path.join(ROOT, 'docs/FUNCIONES.md'), 'w').write('\n'.join(o) + '\n')
print(f'docs/FUNCIONES.md: {len(funcs)} funciones, {len(dead)} sin llamar, {len(per_tick)} por tick')

if REPORT:
    print('\n== sin llamar (ni funciones, ni etiquetas, ni logros, ni Java) ==')
    for i in dead:
        print(' ', i, funcs[i]['n'])
    print('\n== por tick: mas selectores @e ==')
    for i in sorted(per_tick, key=lambda k: -funcs[k]['sel'])[:40]:
        print(f"  {funcs[i]['sel']:3d} {i}")

# --- DPB mod 1.0.69: docs/JAVA.md: cada clase con su comentario de cabecera y sus metodos con comentario ---
SIG = re.compile(r'^\s{4}(?:(?:public|private|protected|static|final|synchronized)\s+)+[\w<>\[\],.? ]+\s+(\w+)\s*\(')
CLS = re.compile(r'^(?:@\w+.*\n)*(?:public |final |abstract )*(?:class|interface|record|enum) (\w+)', re.M)


def jdoc(lines, i):
    """comentario justo encima de la linea i (javadoc o //), en una sola linea"""
    j, out = i - 1, []
    while j >= 0 and lines[j].strip().startswith('@'):
        j -= 1
    if j >= 0 and lines[j].strip().endswith('*/'):
        while j >= 0:
            out.insert(0, lines[j].strip())
            if lines[j].strip().startswith('/*'):
                break
            j -= 1
    else:
        while j >= 0 and lines[j].strip().startswith('//'):
            out.insert(0, lines[j].strip())
            j -= 1
    t = ' '.join(re.sub(r'^(/\*\*?|\*/|\*|//)\s?', '', x).replace('*/', '').strip() for x in out)
    return re.sub(r'\s+', ' ', t).strip()


jo = ['# Java de Dragon Prime Battle', '', 'Generado por `tools/gen_docs.py` desde los comentarios del codigo (no editar a mano).',
      'Paquete `dpb`: `mod/src/main/java/dpb/`. `client` = solo cliente.', '']
pk = defaultdict(list)
for dp, _, fs in os.walk(JAVA):
    for f in sorted(fs):
        if f.endswith('.java'):
            pk[os.path.relpath(dp, JAVA).replace(os.sep, '.')].append(os.path.join(dp, f))
nm = nd = 0
for p in sorted(pk):
    jo += [f'## {p}', '']
    for path in pk[p]:
        src = open(path, encoding='utf-8').read()
        L = src.split('\n')
        m = CLS.search(src)
        head = jdoc(L, src[:m.start()].count('\n') + (m.group(0).count('\n'))) if m else ''
        jo.append(f'### {os.path.basename(path)[:-5]}')
        jo.append('')
        jo.append(head or '(sin comentario de cabecera)')
        meths = []
        for i, l in enumerate(L):
            g = SIG.match(l)
            if g and '=' not in l.split('(')[0] and ' class ' not in l:
                nm += 1
                d = jdoc(L, i)
                if d:
                    nd += 1
                    meths.append(f'- `{g.group(1)}`: {d[:300]}')
        if meths:
            jo += [''] + meths
        jo.append('')
open(os.path.join(ROOT, 'docs/JAVA.md'), 'w').write('\n'.join(jo) + '\n')
print(f'docs/JAVA.md: {sum(len(v) for v in pk.values())} clases, {nd}/{nm} metodos con comentario')
