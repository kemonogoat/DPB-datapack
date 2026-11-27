#!/usr/bin/env python3
"""Genera el LOG legible (Markdown) de la reestructuracion del resourcepack a partir de resourcepack_path_map.json.
Uso: python3 -I tools/make_log.py resourcepack_path_map.json <salida.md>
"""
import json, sys, collections, re

M = json.load(open(sys.argv[1], encoding="utf-8"))
out = []
w = out.append

GROUPS = [
    ("00_antes_de_la_pelea", "Antes de la pelea (ambiente del End)"),
    ("01_set_of_fools/raid", "Fase 0 - Set of Fools: RAID"),
    ("01_set_of_fools", "Fase 0 - Set of Fools"),
    ("02_chaos_prison", "Fase 1 - Chaos Prison"),
    ("03_interludio", "Interludio (dialogo entre fase 1 y Prime)"),
    ("04_ender_dragon_prime", "Fase 2/3 - Ender Dragon Prime / The Final Roar"),
    ("05_chimera_blaze", "Chimera Blaze (dentro de Prime)"),
]

# evento -> archivos
file2ev = collections.defaultdict(list)
for ev, info in M["eventos"].items():
    for a in info.get("archivos", []):
        file2ev[a["nuevo"]].append(ev)

w(f"# LOG de cambios: {M['pack']} (resourcepack unificado) + datapack v116\n")
w("Este archivo explica **cómo cambiaron todas las rutas, archivos y variables** al unificar los 3 resourcepacks DKE v359 "
  "en uno solo y optimizar el datapack. Sirve para juntar esta versión con otra (más vieja o más nueva) sin que falten archivos.\n")
w("## 0. Regla de oro (lo más importante)\n")
w("- **Las IDs de sonido NO cambiaron.** `dke:music.p1_pre`, `dke:cr.warning`, `dke:fx.rpr.beam`, etc. siguen igual. "
  "Cualquier datapack (viejo o nuevo) que haga `playsound dke:...` o `stopsound ... dke:...` funciona sin tocarlo.\n"
  "- Lo que cambió son las **rutas de los archivos** `.ogg`, `.png` y `.json` dentro del pack, y el `sounds.json` que apunta a ellas.\n"
  "- **Los `custom_model_data` NO cambiaron** (4210019, 4210060, 4220001...). Solo se movieron los modelos/texturas a los que apuntan.\n"
  "- Las rutas fijas de vanilla/OptiFine (`assets/minecraft/...`) **no se movieron** (el juego las busca en ese sitio exacto).\n")
w("## 1. Cómo reaplicar esto a otra versión\n")
w("1. Si la otra versión trae resourcepacks DKE con la estructura VIEJA (3 packs `DKE_resourcepack_*`): ejecuta el script, que aplica las mismas reglas y avisa de lo que no reconoce:\n")
w("   ```\n   cd ~/alined-ender-dragon\n   python3 -I tools/build_resourcepack.py resourcepack resourcepack_path_map.json pack1.zip pack2.zip pack3.zip\n   python3 -I tools/make_log.py resourcepack_path_map.json ~/Downloads/LOG.md\n   ```\n"
   "   Lo que no encaje en ninguna regla se copia a su ruta original y sale en `sin_regla` del mapa JSON (nunca se pierde).\n")
w("2. Si la otra versión trae un **`sounds.json` nuevo** (eventos añadidos): copia sus entradas al `assets/dke/sounds.json` de este pack y cambia cada `\"name\"` usando las tablas de abajo "
  "(regla general: `dke:music/<viejo>` → la ruta de la sección 3; `dke:attacks/...`, `dke:fx/...`, `dke:omt/...`, `dke:soul/...` → anteponer `sfx/`).\n")
w("3. Si la otra versión trae **modelos/texturas** en `dke_ebl`, `dke_rayo`, `dke_wings` o `ender_attacks`: van a `assets/dke/.../item/<grupo>/` según la sección 5, "
  "y hay que cambiar las rutas dentro de sus `.json` (`textures`, `parent`) y en los `overrides` de `assets/minecraft/models/item/*.json`.\n")
w("4. Si la otra versión trae un **datapack**: mira la sección 7 (cambios del datapack v116) para reaplicar los arreglos encima.\n")
w(f"El mapa completo en formato máquina está en `resourcepack_path_map.json` (junto a este log y en el repo).\n")

w("## 2. Packs\n")
w(f"- Pack nuevo: **{M['pack']}** (`pack_format` {M['pack_format']}, 1.21-1.21.1). Zip: `resourcepacks/{M['pack']}.zip`.\n")
w("- Sustituye y elimina a:\n" + "".join(f"  - `{o}`\n" for o in M["origen"]))
w(f"- Total de archivos en el pack nuevo: {M['total_archivos']}. Eventos de sonido: {len(M['eventos'])}.\n")
w("- Copia de seguridad de los 3 originales: `~/alined-ender-dragon/backup/resourcepacks_v359_originales/`.\n")

w("## 3. Música: rutas agrupadas por fase\n")
w("Regla: todo lo de `assets/dke/sounds/music/` se reparte en carpetas numeradas por el orden de la pelea. "
  "Los clips de fade-out (`pf_N`, `rf_N`, `ff_N`) son tramos de 2 s del tema con fade de 3 s: van en `fade_out/` con el número con ceros (`_07`, `_007`).\n")
mus = [s for s in M["sonidos_archivos"] if "/sounds/music/" in s["nuevo"]]
for key, title in GROUPS:
    rows = [s for s in mus if f"/music/{key}/" in s["nuevo"] and (key != "01_set_of_fools" or "/raid/" not in s["nuevo"])]
    if not rows: continue
    w(f"### {title}  (`assets/dke/sounds/music/{key}/`)\n")
    main = [s for s in rows if "/fade_out/" not in s["nuevo"]]
    fades = [s for s in rows if "/fade_out/" in s["nuevo"]]
    w("| Evento (NO cambia) | Archivo viejo | Archivo nuevo | Qué es |\n|---|---|---|---|\n")
    for s in main:
        rl = "dke:" + s["nuevo"].split("assets/dke/sounds/")[1][:-4]
        evs = ", ".join(f"`dke:{e}`" for e in file2ev.get(rl, [])) or "-"
        w(f"| {evs} | `{s['viejo'].split('assets/dke/sounds/')[1]}` | `{s['nuevo'].split('assets/dke/sounds/')[1]}` | {s['que_es']} |\n")
    if fades:
        def num(p): return int(re.search(r"(\d+)\.ogg$", p).group(1))
        fades.sort(key=lambda s: num(s["viejo"]))
        a, b = fades[0], fades[-1]
        pre_old = re.sub(r"\d+\.ogg$", "N.ogg", a["viejo"].split("assets/dke/sounds/")[1])
        pre_new = re.sub(r"\d+\.ogg$", "NN.ogg", a["nuevo"].split("assets/dke/sounds/")[1])
        ev = re.sub(r"\d+$", "N", file2ev.get("dke:" + a["nuevo"].split("assets/dke/sounds/")[1][:-4], ["?"])[0])
        w(f"\n**Fade-out ({len(fades)} clips, N = {num(a['viejo'])}..{num(b['viejo'])})**: `dke:{ev}` · `{pre_old}` → `{pre_new}` (N con ceros a la izquierda).\n\n")
        w("<details><summary>Lista completa de clips</summary>\n\n| Viejo | Nuevo |\n|---|---|\n")
        for s in fades:
            w(f"| `{s['viejo'].split('assets/dke/sounds/')[1]}` | `{s['nuevo'].split('assets/dke/sounds/')[1]}` |\n")
        w("\n</details>\n")
    w("\n")
# raid section explicitly
rows = [s for s in mus if "/01_set_of_fools/raid/" in s["nuevo"]]

w("## 4. Efectos de sonido\n")
w("Regla única: se antepone `sfx/`. Ej: `dke:attacks/crystal_raid/warning` → `dke:sfx/attacks/crystal_raid/warning`. Nombres de archivo sin cambios.\n\n")
w("| Evento(s) | Archivo viejo | Archivo nuevo |\n|---|---|---|\n")
for s in sorted([s for s in M["sonidos_archivos"] if "/sounds/sfx/" in s["nuevo"]], key=lambda s: s["nuevo"]):
    rl = "dke:" + s["nuevo"].split("assets/dke/sounds/")[1][:-4]
    evs = ", ".join(f"`dke:{e}`" for e in file2ev.get(rl, [])) or "-"
    w(f"| {evs} | `{s['viejo'].split('assets/dke/sounds/')[1]}` | `{s['nuevo'].split('assets/dke/sounds/')[1]}` |\n")
w("\nEventos que no usan archivo propio (apuntan a sonidos vanilla, `type: event`): " +
  ", ".join(f"`dke:{e}`" for e, i in M["eventos"].items() if not i.get("archivos")) + ".\n\n")

w("## 5. Modelos y texturas\n")
w("Regla: los 4 namespaces sueltos (`dke_ebl`, `dke_rayo`, `dke_wings`, `ender_attacks`) se juntan en `dke`, agrupados por ataque/uso:\n\n"
  "| Grupo nuevo | Antes |\n|---|---|\n| `dke:item/ender_blade/` | `dke_ebl:item/ebl_axe, ebl_sword, galaxy` |\n| `dke:item/omt/` | `dke_ebl:item/omt_trident` |\n"
  "| `dke:item/rayos/` | `dke_rayo:item/*` |\n| `dke:item/chimera_blaze/` | `dke_wings:item/*` (alas de Chimera Blaze) |\n| `dke:item/ender_attacks/` | `ender_attacks:item/*` |\n\n")
w("| ID viejo | ID nuevo | Archivo viejo | Archivo nuevo |\n|---|---|---|---|\n")
for m in sorted(M["modelos_texturas"], key=lambda m: m["nuevo"]):
    w(f"| `{m['id_viejo']}` | `{m['id_nuevo']}` | `{m['viejo']}` | `{m['nuevo']}` |\n")
w("\n### custom_model_data → modelo (los números NO cambian)\n\n| Item | Predicado | Modelo viejo | Modelo nuevo |\n|---|---|---|---|\n")
for o in sorted(M["overrides_cmd"], key=lambda o: list(o["predicate"].values())[0]):
    w(f"| `minecraft:{o['item']}` | `{json.dumps(o['predicate'])}` | `{o['modelo_viejo']}` | `{o['modelo_nuevo']}` |\n")

w("\n## 6. Optimizaciones, eliminados y fusionados\n")
for e in M["eliminados"]:
    w(f"- **Eliminado** `{e['ruta']}`: {e['motivo']}\n")
for r in M["reducidos"]:
    w(f"- **Reducida** `{r['textura']}`: {r['antes']} → {r['despues']} (es de un solo color RGBA {r['color_rgba']}; el modelo la estira igual, se ve idéntica y ahorra memoria de vídeo en el atlas de bloques)\n")
for f in M["fusionados"]:
    w(f"- **Fusionado**: {f}\n")
w("- `CREDITOS.txt` + `ENDER_ATTACKS_README.txt` de los 3 packs → un único `CREDITOS.txt` en la raíz.\n")
w("- `sounds.json` de los 3 packs → uno solo, ordenado: primero música (por fase) y luego efectos.\n")
w("- `pack.png` nuevo (el del datapack). `pack.mcmeta` nuevo con el nombre del pack.\n")
if M.get("sin_regla"):
    w("- Archivos sin regla (copiados tal cual): " + ", ".join(f"`{p}`" for p in M["sin_regla"]) + "\n")
w("\n### Rutas que se quedan igual (fijas del juego / OptiFine-ETF-EMF)\n\n")
for p in M["sin_cambio"]:
    w(f"- `{p}`\n")
w("\nNota: las barras rosa y amarilla de `textures/gui/sprites/boss_bar/` siguen siendo 100 % transparentes a propósito (ocultan la barra vanilla del dragón y la extra de True Ending).\n")
w("Nota: la carpeta `optifine/` solo hace efecto con Entity Model Features + Entity Texture Features (ahora mismo no están en la carpeta `mods`).\n")

w("""
## 7. Cambios en el DATAPACK (v115 → v116): funciones, variables, tags

### Barras de vida arriba, sin hueco
- **Causa**: la barra vanilla del dragón (rosa = transparente) y `true_ending:extra_health` (rosa) ocupaban sitio arriba. `compat/bar_keep` vaciaba los jugadores de `dke:phase`/`dke:raid` fuera de la pelea; al volver a llenarlas, el cliente las ponía DEBAJO de la barra invisible del dragón.
- `dke:compat/bar_keep` (reescrita): `dke:phase` y `dke:raid` siempre tienen `players @a`; ocultar = `bar_hide`/`raid_bar_hide` (rosa + sin nombre). `true_ending:extra_health` siempre sin jugadores.
- `dke:compat/bar_reveal` (**nueva**): al pasar de oculto a visible aplica nombre/color/estilo al instante (y restaura la barra de la raid o de Chimera Blaze).
- `dke:compat/phase_bar`: `bar_show` solo si `$bars dke.compat` = 1. `dke:compat/phase_name`: el nombre de `dke:phase` solo si `$bars` = 1 (el CustomName del dragón se sigue poniendo siempre, lo usa ETF).
- True Ending: `boss/a_main`, `boss/init/1024_2048_make_bossbars_proportionate`, `boss/init/2048_above`: `bossbar set true_ending:extra_health players` (vacío) en vez de `@a[distance=..128/180]`.
- Variable nueva: `$barsp dke.compat` (estado de `$bars` del tick anterior).
- Si ya estabas en el End al instalarlo, **sal y vuelve a entrar al mundo una vez** para que el cliente reordene las barras.

### Balas de shulker rectas (sin pared)
- Antes: `dke:f1/bullets` (Chaos Prison) hacía un anillo de 12 `shulker_bullet` teledirigidas a 16 bloques, y `dke:dragons/shared_behavior/attack_generic/summon_shulker_bullets` otro anillo de 13 a 10 bloques → una pared que zigzagueaba.
- Ahora: `dke:sb/volley {d,h}` forma un racimo de 12 balas entre el dragón y un jugador al azar; `dke:sb/ring`, `dke:sb/spawn`, `dke:sb/tick`, `dke:sb/step`, `dke:sb/launch` (**nuevas**). Cada bala espera `dke.sbd` ticks (0, 4, 8 ... 44) y sale **en línea recta** (sin `Target`, `NoGravity`) a 0,8 bloques/tick hacia los ojos de un jugador. Vida máxima 300 ticks (`dke.sbl`).
- Objetivos nuevos: `dke.sbd`, `dke.sbl`. Tags nuevos: `dke.sb` (bala recta), `dke.sbn` (recién creada), `dke.sbnew`, `dke.sbt` (jugador objetivo, temporal), `dke.sbv` (marcador vector en 0 0 0 del End). Se mantienen `dke.bullet`, `dke.fxt`, `dke.entity`, `dke.requires_dragon`.
- Llamada nueva en `dke:compat/phase_tick`: `execute if entity @e[type=shulker_bullet,tag=dke.sb,limit=1] run function dke:sb/tick`.

### Música: transiciones y cortes
- Predicado nuevo **`dke:music_zone`** (End, x/z ±192). Sustituye a `dke:dragon_lair` (±100) en toda la música: `music/*`, `cb/mus_*`, `p1s/sting`, `compat/seq_run` (intro de Prime). Antes, la plataforma de llegada (x=100) y los bordes de la isla paraban y **reiniciaban desde el principio** la pista cada vez que cruzabas x/z=100.
- Volver al mundo: objetivo nuevo `dke.left` (`minecraft.custom:minecraft.leave_game`) + función nueva `dke:music/rejoin` (llamada desde `compat/music_tick`): borra `dke.pmh`, `dke.mf`, `dke.ma` y el tag `dke.cbm` del jugador. Antes había silencio hasta que acababa el bucle (hasta 4 min).
- `music/rm_set5`, `rm_set7`, `rm_set9`: ya no hacen `stopsound` de la pista que lanzan en el mismo tick (`raid_intro` / `raid_end`; se perdía el playsound). `music/rm_adv`: quitado el relanzamiento de `raid_intro` a los 3 ticks (daba un tartamudeo).
- Chimera Blaze: el tema (`dke:music.cb_theme`) también suena a quien entra en la zona tarde o vuelve al mundo, y se corta al salir (tag nuevo `dke.cbm`; `cb/mus_tick`, `cb/mus_theme`, `cb/mus_to_cb`, `cb/mus_to_prime`, `cb/mus_end`).
- Sin cambios en las duraciones de los bucles (están bien: `$pml1`=2585, `$pml2`=2742, `$pml4`=3481, `$pml6`=4480, `$pml8`=5120, ascent 909, Prime 4053, Chimera 2482, interludio 1727).

### Optimización
- `music/pf_go`, `music/rf_go`, `music/final_fade_go`: de 65 / 112 / 102 comprobaciones `if score ... matches N` por llamada a **una macro**: `music/clip_pf`, `music/clip_rf`, `music/clip_ff` (`$playsound dke:music.<x>_$(n) ...`). Storage nuevo: `dke:music clip.n`.

### Versión
- `pack.mcmeta`: v116. `README_DKE.txt`: entrada [Ultimate v116].
""")

text = "".join(out).split("\n"); fixed = []
for i, l in enumerate(text):
    prev = fixed[-1] if fixed else ""
    kind = lambda x: "t" if x.startswith("|") else "h" if x.startswith("#") else "l" if x.lstrip().startswith(("- ", "1.", "2.", "3.", "4.", "```")) or x.startswith("   ") else "p" if x.strip() else ""
    if prev.strip() and l.strip() and (kind(l) != kind(prev) or kind(l) in ("h", "p")) and not (kind(prev) == "l" and kind(l) == "l"):
        fixed.append("")
    fixed.append(l)
open(sys.argv[2], "w", encoding="utf-8").write("\n".join(fixed))
print("log:", sys.argv[2])
