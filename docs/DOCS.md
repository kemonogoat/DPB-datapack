# Dragon Prime Battle: documentación

Mod de NeoForge 1.21.1 con toda la pelea del Ender Dragon en un solo `.jar`. Este documento explica cómo está hecho; los detalles finos están en:

- [`ATAQUES.md`](ATAQUES.md): todos los ataques (nombre, fase, id, función de entrada, cómo forzarlo, qué hace). Lo genera `tools/gen_attacks.py`.
- [`FUNCIONES.md`](FUNCIONES.md): cada `.mcfunction` con su descripción, quién la llama, a quién llama y los ganchos que usa. Lo genera `tools/gen_docs.py`.
- [`JAVA.md`](JAVA.md): cada clase Java con su comentario de cabecera y sus métodos comentados. También lo genera `gen_docs.py`.

## 1. Arquitectura

```
funciones (.mcfunction, data/dke|true_ending|tornado)
   │  la lógica de la pelea: fases, planificadores, ataques, scoreboards
   ├─ /dpbhook ...  ──►  Java del servidor (dpb.ai, dpb.island, dpb.core): IA de vuelo, ataques pesados, isla, cristales
   ├─ /dpbvfx  ...  ──►  dpb.vfx.VfxCommand  ──►  paquetes S2C (VfxPayload, ShapePayload...)  ──►  dpb.vfx.client.* (dibujo)
   └─ /dpbqte  ...  ──►  dpb.qte.Qte (sesión en el servidor)  ◄──►  QtePayload / QteKeyPayload  ◄──►  vfx.client.QteHud
Java del servidor ──► core.Scores (lee y escribe el scoreboard de las funciones)
```

- **Funciones:** casi toda la pelea. Un solo tick (`#minecraft:tick` -> `dke:gate/tick`), apagado hasta que alguien entra al End y en reposo (1 tick/s) tras 1200 ticks sin pelea.
- **Java del servidor:** lo que en funciones sería lento o imposible (vuelo con inercia del dragón, generación de la isla, ataques con física). Se llama con `/dpbhook` y habla con las funciones por el scoreboard (`core.Scores`).
- **Cliente:** ningún efecto usa partículas vanilla: las funciones mandan `/dpbvfx` y el cliente lo dibuja (`vfx.client.*`). `ClientHub` reparte tick, render y GUI a todos los módulos y solo corre en el End.
- **Sin dependencias** de otros mods de código (KubeJS, etc.). Necesarios: Illager Invasion y Mutant Monsters (mobs de la raid y de algunos ataques).

## 2. Flujo de la pelea (`dke.phase`)

| Etapa | Dónde | Qué pasa | Sale cuando |
|---|---|---|---|
| Inicio | `isl/init`, `si/pl_*` | primera entrada: isla jardín y 4 perlas | se cogen las perlas |
| Invocación | `si/run` (`$t` -28..549) | dragones de luz, alas, huevo, techo de cristal | `si/finish` -> `p1s/begin` |
| **0 Set of Fools** | `p1s/*`, `raid/*`, `island.RaidChest` | dragón oculto; raid de 7 oleadas con el cofre volador (warden en la 5, wither en la 7); el jardín se destroza | muere el wither -> ojo (`p1s/to_s2`) -> intro (`p1s/s3`) |
| **1 Chaos Prison** | `f1/*`, `cpn/*`, `ai.dragon.PrisonAttacks` | dragón en la jaula, invulnerable mientras queden cristales; torres atacan | 512 HP: se libera (`compat/phase_free`); 60 HP: huevo y monólogo (`compat/seq_run`) |
| **3 Prime** | `p2/sched`, `p2/sq_pick` | ataques por bolsa; FURIOUS al romper un cristal; DEATHSTRIKE al 66 % y 33 % | 0 HP |
| **4 The Final Roar** | `compat/final_roar_start`, `ai.dragon.FinalRoar` | pilar de luz, isla que se rompe; solo muere con un golpe cuerpo a cuerpo | muerte: `DeathCine` (400 ticks) y vuelve el jardín |

Tras la muerte, la pelea se reinicia con 4 cristales del End (`si/cr_chk`).

## 3. Sistemas de ataques

- **Chaos Prison** (ejecutor: dragón): `f1/cycle` lleva `$a` (ataque), `$t` (tick) y `$c` (espera) en `dke.f1`; `f1/atk_tick` despacha; cada ataque acaba con `f1/atk_end`; la bolsa es `f1/pick*`. Ids 1-19 en `f1/`, 20-25 en `cpn/`, 26-39 en Java (`/dpbhook cpx <nombre>`).
- **Torres** (ejecutor: cristal `dke.f1tower`): `f1/towers` (`$ta`, `$tt`, `$tc`), `f1/tower_tick`, `f1/tower_end`, bolsa `f1/tpick*`. En Chaos Prison y en Prime (`f1/prime_towers`).
- **Prime**: `p2/sched` cada tick, `p2/sq_pick` elige (`$pk dke.sq`); cada ataque tiene interruptor `$p2xxx dke.compat` y marca de usado `$uxxx dke.sq`. Fuera de la bolsa: OMNI-TRIDENT (por enfriamiento), HYPERCHARGE (tras una secuencia), SUPER DIVE (rabia de `DragonBrain`), DEATHSTRIKE (por vida).
- **Daño** de los ataques nuevos: `f1/cph {d:N}` (magia, enfriamiento de 1 s).
- **QTE**: `/dpbqte play @s <tipo> <teclas> <ticks> <objetivo> <fn_ok> <fn_fallo> [opciones]`; tipos press/mash/hold/sequence/choice; ahora solo en ENDER BLADE.

## 4. Paquetes Java (`mod/src/main/java/dpb/`)

| Paquete | Qué tiene |
|---|---|
| `dpb` | `DragonPrimeBattle`: registro, eventos y tick del servidor |
| `core` | `Scores` (puente con el scoreboard) y constantes |
| `command` | `DpbCommand` (`/dpb`, `/dpbhook`), `SkipTo` (`/dpb goto`), `IntroTrace` |
| `ai.dragon` | `DragonBrain` (vuelo), `DragonTick`, `PrisonAttacks`, `EnderBite`, `FinalRoar`, `RoarSpiral`, `ChaosRays`, `BlackHole`, `UglyBlades`, `Bouncing`, `MegaDive`, `DeathRoutes`... |
| `ai.blaze` | `BlazeFlight`, `/dpbai` (Chimera Blaze, sin terminar) |
| `island` | isla jardín (`IslandService`, `Garden*`, `Terrain`, `Palette`), `Pillars`, `EndCrystals`, `ArenaGuard`, `TempBlocks`, `IslandBreak`, `RaidChest` + `ChestAttacks`, `BossOrb`, `Relics`, `TowerFx` |
| `qte` | `Qte`, `QteCommand`, `QtePayload`, `QteKeyPayload` |
| `vfx` | `VfxCommand` (`/dpbvfx`, sintaxis en su cabecera), payloads, `CineSkip`, `DeathBroadcast`, `Orbs` |
| `vfx.client` | todo lo que se dibuja: `ClientHub`, `ClientVfx`, `AttackFx`, `AttackLines`, `CpLasers`, `TeLaser`, `TexBeams`, `Intro*`, `Cinema`, `DeathCine`, `DeathVfx`, `ChestFx`, `TowerFx`, `QteHud`... |
| `mixin` | ganchos en clases vanilla (cámara, dragón, portal) |

Lista completa con cabeceras en [`JAVA.md`](JAVA.md).

## 5. Comandos

- **`/dpb`** (pruebas, nivel 2): `help`; `attack <nombre>` (= `dke:force/<nombre>`; `cp/a<N>`, `cp/t<N>`, `cp/all_a`, `cp/all_t`, `cp/stop`); `goto raid|eye|chaos|free|monologue|prime|roar|stop`; `skip wave|raid|towers|chaos|monologue|prime|roar`; `summon`; `stop`; `test on|off` (sin ataques automáticos); `reset` y `reset island`.
- **`/dpbhook`** (interno, lo llaman las funciones): `island ...`, `summon`, `nofight`, `endeyes`, `blackhole`, `tempblock`, `pillarhit`, `enderbite`, `roar`, `fire`, `uiblades`, `bouncing bi|tri|stop`, `ignite`, `dragonstart`, `cpx <ataque>|stop`, `chest <ataque>`, `tower ...`, `deathstrike ...`, `cpdeath start|stop`.
  - **`dget <health|phase|y|silent> [escala]`** (1.0.69): devuelve el valor del ejecutor sin leer su NBT (`execute store result ... run dpbhook dget health`). Falla como `data get` si el ejecutor no vale.
  - **`dset <invul|silent|phase|noai|nogravity> <n>`** (1.0.69): lo mismo para escribir (sustituye `data modify entity @s ... set value`). Nunca sobre jugadores.
- **`/dpbvfx`**: efectos de cliente (`trail`, `beam`, `puff`, `shape`, `lines <tipo>`, `orb`, `spin`, `firering`...). Sintaxis completa en la cabecera de `vfx/VfxCommand.java`.
- **`/dpbqte`**: `play` y `stop` (sintaxis en `qte/QteCommand.java`).

## 6. Scoreboards principales

| Objetivo | Uso |
|---|---|
| `dke.phase` | fase del dragón (0 SoF, 1 Chaos Prison, 3 Prime, 4 Final Roar) |
| `dke.compat` | interruptores y estado global: `$p1s`, `$pz` (pausa), `$p2xxx` (ataques de Prime), `$qte`, temporales `#...` |
| `dke.gate` | `$on`: el tick está encendido |
| `dke.f1` | Chaos Prison y torres: `$a`, `$t`, `$c`, `$ta`, `$tt`, `$tc`, `$cpx` |
| `dke.sq` | Prime: `$pk` (ataque elegido), `$uxxx` (usados) |
| `dke.raid` | raid: `$rw` oleada, `$rd`, `$rt`, `$rq`, `$rfx`... |
| `dke.isl` | isla: `$init`, `$state` (0 jardín, 1 SoF, 2 raid, 3 yerma) |
| `dke.qte` / `dke.qtr` | progreso y resultado del QTE |
| un objetivo por ataque | `dke.ebl`, `dke.vrt`, `dke.edh`, `dke.sd`, `dke.fi`... (estado interno de cada uno) |

## 7. Compilar, probar y medir

- Compilar: `JAVA_HOME=/usr/lib/jvm/java-21-openjdk INSTALL=0 bash build.sh` -> `dist/DragonPrimeBattle-1.21.1-X.Y.Z.jar`.
- Las funciones van dentro del jar: tras cambiar una hay que recompilar y reiniciar Minecraft.
- Validar referencias: `python3 -I kit/tools/val.py mod/src/main/resources` (los FALTA de prefijos de macro son falsos positivos).
- Regenerar la documentación: `python3 -I tools/gen_attacks.py .` y `python3 -I tools/gen_docs.py .` (con `--report`: funciones sin llamar y selectores `@e` por tick).
- Servidor dedicado sin jugador: `./gradlew runServer --offline` en `mod/` con RCON, `forceload add -96 -96 96 96` en el End y `scoreboard players set $on dke.gate 1`; luego `/dpb goto prime`. Borrar `mod/run` al acabar.
- Medir: `/debug function dke:gate/tick` (traza de un tick en `run/debug/`) y `/perf start` / `/perf stop` (zip con `server/profiling.txt`). En 1.0.69, Prime pasó de 11,05 % a 9,36 % del tick en funciones al cambiar 136 lecturas/escrituras de NBT por `dget`/`dset`.

## 8. Convenciones

- Cada función nueva o cambiada empieza con `# DPB mod X.Y.Z: qué hace / ejecutor / cómo forzarla`.
- Cada ataque lleva en su entrada `# DPB mod 1.0.69: ATAQUE <nombre> | <fase> | id <id>` y una línea de qué hace; sus funciones auxiliares, `# DPB mod 1.0.69: parte de <ataque>`.
- `cb/*` y `cbf/*` (Chimera Blaze) están sin terminar.
- `CAMBIOS.txt`: últimos 5 cambios; la versión va en `mod/gradle.properties`.
