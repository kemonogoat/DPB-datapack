#!/usr/bin/env python3
"""LOG de los ARREGLOS del datapack entre dos tags, para reaplicarlos en otra version.
Uso: python3 -I tools/make_fix_log.py v115 v116 <salida.md>
Agrupa los archivos por arreglo; los NUEVOS se incluyen completos (copiar tal cual) y los MODIFICADOS como diff.
"""
import subprocess, sys

A, B, OUT = sys.argv[1], sys.argv[2], sys.argv[3]
P = "datapack/data/"

FIXES = [
    ("1. Barras de vida arriba sin hueco",
     "La barra vanilla del dragón y `true_ending:extra_health` son rosas (transparentes en el resourcepack) pero ocupan sitio. "
     "El cliente apila las barras en el orden en que le llegan: si `dke:phase`/`dke:raid` se le quitan al jugador y se vuelven a dar, quedan DEBAJO de la invisible → hueco. "
     "Arreglo: las barras propias nunca sueltan jugadores (ocultar = rosa + sin nombre) y `extra_health` nunca tiene jugadores.",
     ["dke/function/compat/bar_keep", "dke/function/compat/bar_reveal", "dke/function/compat/phase_bar", "dke/function/compat/phase_name",
      "true_ending/function/boss/a_main", "true_ending/function/boss/init/1024_2048_make_bossbars_proportionate", "true_ending/function/boss/init/2048_above"],
     "Comprobar en la otra versión: que NINGUNA función haga `bossbar set dke:phase players` / `dke:raid players` vacío ni `true_ending:extra_health players @a...` "
     "(buscar con `grep -rn \"bossbar set .* players\" data/`). Si ya estás en el End al instalarlo, salir y volver al mundo una vez."),
    ("2. Balas de shulker rectas (sin pared)",
     "Antes: anillo de 12-13 `shulker_bullet` teledirigidas (zigzag, pared). Ahora: racimo de 12 balas entre el dragón y un jugador; cada una espera 0..44 ticks y sale recta (sin `Target`, `NoGravity`) a 0,8 bloques/tick.",
     ["dke/function/sb/volley", "dke/function/sb/ring", "dke/function/sb/spawn", "dke/function/sb/tick", "dke/function/sb/step", "dke/function/sb/launch",
      "dke/function/f1/bullets", "dke/function/dragons/shared_behavior/attack_generic/summon_shulker_bullets", "dke/function/compat/phase_tick", "dke/function/load"],
     "Necesita: objetivos `dke.sbd` y `dke.sbl` en `load`, y la línea `execute if entity @e[type=minecraft:shulker_bullet,tag=dke.sb,limit=1] run function dke:sb/tick` en un tick global (aquí `compat/phase_tick`). "
     "Para usarlo en cualquier otro ataque: `function dke:sb/volley {d:<distancia>,h:<altura>}` desde la posición del dragón; luego `tag @e[type=minecraft:shulker_bullet,tag=dke.sbn] remove dke.sbn`."),
    ("3. Música: zona más grande (±192) en vez de ±100",
     "La plataforma de llegada está en x=100 y el predicado de música era ±100: al moverte por el borde la pista se paraba y volvía a empezar. "
     "Arreglo: predicado nuevo `dke:music_zone` y en TODAS las funciones de música `predicate=dke:dragon_lair` → `predicate=dke:music_zone` (y `!dke:dragon_lair` → `!dke:music_zone`).",
     ["dke/predicate/music_zone.json", "dke/function/music/final_run", "dke/function/music/inter_play", "dke/function/music/p1m_tick", "dke/function/music/pf_tick",
      "dke/function/music/rf_tick", "dke/function/cb/mus_intro", "dke/function/cb/mus_theme", "dke/function/p1s/sting", "dke/function/compat/seq_run"],
     "En otra versión basta con: copiar `predicate/music_zone.json` y ejecutar en la carpeta del datapack:\n\n"
     "```\nsed -i 's/predicate=!dke:dragon_lair/predicate=!dke:music_zone/g; s/predicate=dke:dragon_lair/predicate=dke:music_zone/g' \\\n"
     "  data/dke/function/music/*.mcfunction data/dke/function/cb/mus_*.mcfunction data/dke/function/p1s/sting.mcfunction\n```\n\n"
     "y en `compat/seq_run` solo la línea del `playsound dke:music.trial_intro`. NO cambiar `dragon_lair` en el resto (es la zona de juego)."),
    ("4. Música: relanzar al volver al mundo",
     "Al salir y volver, el cliente pierde la música pero las marcas de inicio de pista seguían puestas → silencio hasta el siguiente bucle (hasta 4 min).",
     ["dke/function/music/rejoin", "dke/function/compat/music_tick", "dke/function/load"],
     "Necesita el objetivo `scoreboard objectives add dke.left minecraft.custom:minecraft.leave_game` en `load` y la llamada en `compat/music_tick` justo después del `time query gametime`."),
    ("5. Música: transiciones de la raid sin cortes",
     "`rm_set5/7/9` hacían `stopsound` y `playsound` del MISMO sonido en el mismo tick (el cliente podía perderlo) y `rm_adv` lo relanzaba a los 3 ticks (tartamudeo). "
     "Arreglo: no se para la pista que se va a lanzar y se quita el relanzamiento.",
     ["dke/function/music/rm_set5", "dke/function/music/rm_set7", "dke/function/music/rm_set9", "dke/function/music/rm_adv"],
     "Regla general para cualquier versión: nunca `stopsound X` + `playsound X` del mismo evento en el mismo tick."),
    ("6. Tema de Chimera Blaze para quien llega tarde",
     "El tema de Chimera solo sonaba a los que estaban en la isla al empezar. Ahora suena también a quien entra en la zona (o vuelve al mundo) y se corta al salir. Tag `dke.cbm`.",
     ["dke/function/cb/mus_tick", "dke/function/cb/mus_theme", "dke/function/cb/mus_to_cb", "dke/function/cb/mus_to_prime", "dke/function/cb/mus_end"], ""),
    ("7. Optimización: fades con macros",
     "`pf_go`, `rf_go` y `final_fade_go` tenían 65/112/102 líneas `if score ... matches N run playsound ..._N`. Ahora calculan N una vez y llaman a una macro.",
     ["dke/function/music/pf_go", "dke/function/music/rf_go", "dke/function/music/final_fade_go", "dke/function/music/clip_pf", "dke/function/music/clip_rf", "dke/function/music/clip_ff"],
     "Si la otra versión añade más clips (más N), solo hay que subir el rango `0..64` / `0..111` / `0..101` del `execute if score @s dke.mt matches ...`."),
]


def git(*a):
    return subprocess.run(["git", *a], capture_output=True, text=True, check=True).stdout


def path(f):
    return P + f + ("" if f.endswith(".json") else ".mcfunction")


changed = {l.split("\t", 1)[1]: l.split("\t", 1)[0] for l in git("diff", "--name-status", A, B, "--", "datapack").splitlines()}
covered = set()
o = []
w = o.append
w(f"# LOG de ARREGLOS del datapack {A} → {B} (para pasarlos a otra versión)\n\n")
w("Cada arreglo dice **qué problema había**, **qué archivos toca** y **cómo aplicarlo**:\n\n"
  "- **NUEVO** → copiar el archivo entero (está completo aquí abajo).\n"
  "- **MODIFICADO** → aplicar el diff (`-` línea que se quita, `+` línea que se pone). Si la otra versión cambió ese archivo, aplicar solo las líneas `+`/`-` a mano.\n\n"
  f"Atajo: `{A}_a_{B}_datapack.patch` (junto a este archivo) tiene todo junto. En la carpeta del datapack de la otra versión: "
  f"`patch -p2 --dry-run < {A}_a_{B}_datapack.patch` (si no da errores, quitar `--dry-run`). Lo que falle, aplicarlo a mano con este log.\n\n"
  "Rutas relativas a la carpeta del datapack (`data/...`).\n\n")
for title, why, files, how in FIXES:
    w(f"## {title}\n\n**Problema / arreglo:** {why}\n\n")
    if how: w(f"**Cómo aplicarlo:** {how}\n\n")
    for f in files:
        p = path(f); st = changed.get(p)
        if st is None: continue
        covered.add(p)
        if st == "A":
            w(f"### NUEVO `{p[len('datapack/'):]}`\n\n```mcfunction\n{git('show', f'{B}:{p}').rstrip()}\n```\n\n")
        else:
            d = git("diff", "-U1", A, B, "--", p).split("\n")
            body = "\n".join(l for l in d if not l.startswith(("diff --git", "index ", "--- ", "+++ ")))
            w(f"### MODIFICADO `{p[len('datapack/'):]}`\n\n```diff\n{body.rstrip()}\n```\n\n")
rest = [p for p in changed if p not in covered and not p.endswith(("README_DKE.txt", "pack.mcmeta"))]
w("## Otros archivos cambiados\n\n" + ("".join(f"- `{p}` ({changed[p]})\n" for p in rest) if rest else "- Ninguno más (solo `pack.mcmeta` y `README_DKE.txt`: número de versión y changelog).\n"))
w("\n## Lista de variables / objetos nuevos (para no pisarlos en otra versión)\n\n"
  "| Tipo | Nombre | Uso |\n|---|---|---|\n"
  "| objetivo | `dke.sbd` | retraso de salida de cada bala recta (-1 = en vuelo) |\n"
  "| objetivo | `dke.sbl` | ticks de vida de la bala recta (muere a 300) |\n"
  "| objetivo | `dke.left` | `minecraft.custom:minecraft.leave_game` → detecta volver al mundo |\n"
  "| fake player | `$barsp dke.compat` | estado de `$bars` del tick anterior |\n"
  "| fake player | `$sbd dke.compat` | contador de retraso al crear el racimo |\n"
  "| tag | `dke.sb`, `dke.sbn`, `dke.sbnew` | bala recta / recién creada |\n"
  "| tag | `dke.sbt` | jugador objetivo (temporal, 1 tick) |\n"
  "| tag | `dke.sbv` | marcador vector en 0 0 0 del End |\n"
  "| tag | `dke.cbm` | jugador que ya oye el tema de Chimera |\n"
  "| predicado | `dke:music_zone` | End, x/z ±192 (solo música) |\n"
  "| storage | `dke:music clip.n` | número de clip de fade para las macros |\n")
open(OUT, "w", encoding="utf-8").write("".join(o))
print("ok", OUT, "| no cubiertos:", rest)
