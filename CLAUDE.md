# Dragon Prime Battle (DPB): pelea del Ender Dragon, mod NeoForge 1.21.1

Proyecto compartido: el usuario es Alined-henaid; el otro colaborador es Ender (kemonogoat). Contexto al dia el 11-12-2026.

## Reglas del usuario (siempre)
- **Respuestas cortas.** Al terminar, contar solo lo que se hizo.
- **Antes de escribir código de más de 2 puntos:** decir qué se entendió y esperar confirmación.
- **Log:** después de cada cambio, `CAMBIOS.txt` (raíz del repo) con solo los **últimos 5 cambios**, y subir la versión: `mod_version` en `mod/gradle.properties` y en ese archivo.
- **Comentarios:** cada función nueva o cambiada lleva `# DPB mod X.Y.Z: qué hace / ejecutor / cómo forzarla`.
- **Ataques nuevos:** sin avisos en la barra de acción salvo que se pida.
- **QTE:** no añadir tiempo de mash salvo que se pida (si se añaden partes, se reparte).
- **Chimera Blaze** (`cb/*`, `cbf/*`) está sin terminar: no tocarlo salvo que lo pidan.
- **GitHub** (`kemonogoat/DPB-datapack`): `git fetch` al empezar y antes de cada push, y mirar si `origin/dpb-mod` tiene commits de Ender. Rama propia sacada de `dpb-mod` + PR contra `dpb-mod`; sin merge ni push directo a `dpb-mod`. Commits como Alined-henaid (ya configurado en el clon). `gh` está en `~/.local/bin/gh`; nunca pedir el token por chat.
- **Ahorro de tokens:** avisar siempre, en una línea al final de la respuesta, cuando convenga empezar una conversación nueva: al terminar una tarea o subir una versión y pasar a otro tema, o cuando la conversación ya sea larga (muchos archivos o salidas leídos). Antes de avisar, dejar `CLAUDE.md` al día para que baste con `/retomar`. No avisar a mitad de una tarea.
- **Antes de terminar una conversación:** subir siempre la versión actual (`/subir`), copiando este archivo a la raíz del repo.
- **Releases:** con cada versión, `dpb-mod-X.Y.Z` solo con el jar (lleva todo dentro; `--target` la rama propia). Descripción: autor de cada versión y sus cambios desde la release anterior. Luego borrar la anterior (`gh release delete <tag> --yes --cleanup-tag`), diciendo antes cuál es: solo queda la última.

## Herramientas (solo las que aportan al proyecto)
- **Usar:** Bash (`git`, `gh`, `grep`, `build.sh`, `val.py`, `gen_*.py`), Read/Edit/Write, y las skills `/retomar` y `/subir`. Preguntas al usuario solo si bloquean.
- **Solo si hace falta:** WebSearch o `web-fetch` (dudas de la API de NeoForge/Minecraft 1.21.1 que no resuelva el código); `/code-review` (antes de un PR grande de Java); subagentes, solo si el usuario los pide.
- **No usar, salvo que el usuario lo pida:** artifacts, Claude Docs, gráficas (easel, `dataviz`), navegador y control del escritorio, skills de oficina (docx, pdf, pptx, xlsx, Google), `claude-api`, `deep-research`, tareas programadas y `/loop`, DesignSync. Los resultados van en el chat, cortos.
- No añadir dependencias al mod (KubeJS, EntityJS...): lo nuevo va en Java o en las funciones del jar.

## Al empezar una conversación
1. `git -C repo fetch` y `git -C repo log d4304ba..origin/dpb-mod --oneline` (`d4304ba` = commit analizado, mod 1.0.8).
2. Sin commits nuevos: este archivo vale, **no volver a analizar el proyecto**. Con commits: leer solo esos y actualizar aquí lo que cambie y el commit.
3. Detalle de cosas viejas: `grep` en `HISTORIAL.md` (no leerlo entero; puede estar obsoleto). Si difiere de `repo/CLAUDE.md`, manda este archivo.

## Rutas
- **Clon de trabajo:** `repo/` (aquí se edita todo). Instancia: `/home/alined/.local/share/PrismLauncher/instances/ender prime/minecraft` (`mods/`; versiones viejas en `_old/`; desde 1.0.27 sin `resourcepacks/DPB Resources`).
- **Mundo de prueba:** `saves/prime battle 2` (sin datapacks: usa el mod).
- `kit/tools/` (generadores `gen_*.py` y validador `val.py`), `kit/texturas/`. Lo antiguo de `kit/` (mods `dpb_ai` y BEI, paquetes v88/v359) se quitó el 11-12-2026.
- `~/Desktop/capturas` (referencias del usuario), `~/Desktop/efectos de sonido`.
- `SPEC_Prime_ataques_y_QTE.md`: ataques de Prime por hacer y uso del mod QTE; leerlo solo al trabajar en eso.

## Compilar, validar e instalar
- `cd repo && JAVA_HOME=/usr/lib/jvm/java-21-openjdk INSTALL=0 bash build.sh` -> `dist/DragonPrimeBattle-1.21.1-X.Y.Z.jar` (un solo archivo: funciones, sonidos, música, modelos y texturas). Siempre `INSTALL=0` (su ruta de instalación es la del PC de Ender).
- Instalar a mano: jar a `mods/`; lo anterior a `_old/`.
- Las funciones van dentro del jar: cambiar un `.mcfunction` exige recompilar y reiniciar Minecraft (no basta `/reload`).
- `python3 -I kit/tools/val.py repo/mod/src/main/resources`: base = 40 FALTA, todos prefijos de macro (falsos positivos). Solo importa lo nuevo.
- Función que no carga: `logs/latest.log`, "Failed to load function".

## Estructura
- Desde 1.0.27 ya no hay datapack ni resourcepack aparte (no llamarlo "datapack"): funciones en `repo/mod/src/main/resources/data/` (`dke` principal, `true_ending` TRU.E, `tornado`, `minecraft` tags); sonidos, modelos y texturas en `repo/mod/src/main/resources/assets/` (`dke`, `minecraft`, `explosiveenhancement`, `dpb_ai`). `repo/mod/src/main/java/dpb/`: Java. Rutas de función de abajo: relativas a `dke:`.
- **Mods necesarios:** Illager Invasion, Mutant Monsters. Opcionales: `qte_engine`, BetterEnd (jardín), End Remastered, Explosive Enhancement, Iris. Incompatibles: YUNG's Better End Island y `dpb_ai`.
- **Java (`dpb.*`):**
  - `DragonPrimeBattle` (eventos y ticks), `core.Scores` (puente con el scoreboard), `command.DpbCommand` (`/dpb`, `/dpbhook`).
  - `ai.dragon`: `DragonBrain` (vuelo), `EnderBite`, `FinalRoar` + `RoarSpiral`, `ChaosRays`, `DiveWave` (onda; se salta), `BlackHole`. `ai.blaze.BlazeFlight` (`/dpbai`, Chimera).
  - `island`: `IslandService` (reset, invocar), `Garden*`/`Palette`/`Terrain` (jardín), `Pillars`, `CenterSpike`, `ArrivalPlatform`, `ArenaGuard` (nadie rompe bloques; lo puesto dura 30 s), `TempBlocks`, `TowerBloom`, `FireTrail`, `ProjectileSweep`, `RaidChest` (cofre de ender de la raid: item_display vacío `dke.rchest` que vuela; lee `$rd`, `$rt` y `$rq` de `dke.raid`: se abre con mobs en cola y muere con `$rd` 2; lo dibuja `vfx.client.ChestFairy`).
  - `vfx`: `VfxCommand` (`/dpbvfx`: sintaxis en su comentario de cabecera), `DragonAura`. `vfx.client`: `ClientVfx` (casi todos los efectos), `Intro`, `IntroFx` (invocación: dragones de luz, luz de la punta de bedrock, esferas, rayos del suelo, alas; texturas `intro_*.png` hechas con `kit/tools/gen_intro.py`: dragones desde `capturas/`, alas dibujadas pluma a pluma), `IntroRelics` (huevo, 2 llaves y cofre de ender que suben con las alas; efecto de cine 3D rojo/celeste), `GlassCeiling` (techo de cristal que rompe el huevo), `ShockFall` (impacto hacia abajo de la onda expansiva), `RaidFx` (aparición de los mobs de la raid: `/dpbvfx raid shot|fall|hit`), `Cinema`, `DeathCine` (muerte), `DeathVfx` (DEATHSTRIKE), `DragonSkins`, `MusicLoops`, `PixelShots` (blazes), `BlackHoles`, `VfxBuffers` (Iris).
  - Texturas de VFX: `mod/src/main/resources/assets/dpb_ai/textures/vfx/`.
- **`/dpbhook` (funciones -> Java):** `island green|green_fast|wreck|greatcrack|edgefall|barren|sof|heal|bloom|damage <1-7>|reset`, `summon`, `nofight`, `endeyes <ent>`, `blackhole`, `tempblock <pos> <bloque> <ticks>|clear`, `pillarhit <radio> <daño>`, `enderbite`, `roar`, `fire <pos> <ticks>`.

## Flujo de la pelea (`dke.phase`)
- **Inicio:** primera entrada al End: crea la isla (`isl/init`) y 4 perlas (`si/pl_*`). Al cogerlas, invocación `si/run` (`$t` de -28 a 549; t-28 `si/dragons` (dragones y rayos del suelo), t0 música, t42 `si/eye_on`, t230 `si/wings`, t276 clímax `si/wing_fx`, t327 subida `si/p2`, t341 `si/boom` con el techo de cristal (desde t327 el huevo del servidor es aire y lo dibuja el mod); sonidos en `si/snd`) -> `si/finish` -> `p1s/begin` -> `si/sof` -> raid. Muerto el dragón, se revive con 4 cristales del End (`si/cr_chk`).
- **0 Set of Fools** (`$p1s dke.compat` ≥ 1): dragón oculto, 4 cristales enjaulados con ataques de torre, raid de 7 oleadas (`raid/*`; las chispas de invocación salen del cofre volador, `raid/so_go`; mobs a 12-15 bloques del centro, `raid/put_m`; descansos de 15 s tras la 3 y la 5), el jardín se destroza. Cristales rotos -> `p1s/to_s2` (golpear el ojo) -> `p1s/s3` (intro) -> `p1s/chaos_begin`.
- **1 Chaos Prison** (1024 HP): dragón fijo a 12 bloques del suelo, en la jaula, invulnerable mientras queden cristales. A 512 HP se libera (`compat/phase_free`, tag `dke.freed`). A 60 HP, huevo y monólogo (`compat/seq_run`).
- **3 Prime** (1024 HP): planificador `p2/sched` + `p2/sq_pick`. FURIOUS al romper un cristal; DEATHSTRIKE al 66 % y 33 %.
- **4 The Final Roar:** `compat/final_roar_start` -> Java `FinalRoar`; suspendido en un pilar de luz, solo muere con un golpe cuerpo a cuerpo. Luego `ender_dragon_death` + `DeathCine` y vuelve el jardín.

## Sistemas
- **Tick:** el único es `gate/tick` (apagado hasta que alguien entra al End; en reposo tras 1200 ticks sin pelea, 1 tick/s). `pz/g_*` filtra por la pausa global (`$pz dke.compat` ≥ 1). `compat/phase_tick` nunca se pausa y coordina todo. `compat/phase_pin` va tras TRU.E y fuerza invulnerabilidad, posición y `DragonPhase`.
- **Chaos Prison** (ejecutor: dragón): `f1/cycle` (`$a` ataque, `$t` tick, `$c` espera), despachador `f1/atk_tick`, cada ataque acaba con `f1/atk_end`, bolsa `f1/pick*`. Ids: 1-8, 10-17, 19 (`f1/`) y 20-23, 25 (`cpn/`).
- **Torres** (ejecutor: cristal `dke.f1tower`): `f1/towers` (`$ta`, `$tt`, `$tc`), despachador `f1/tower_tick`, fin `f1/tower_end`, bolsa `f1/tpick*`. Ids: 1-4, 7, 8, 10, 12-17, 19-27, 29-31 (17 solo en Set of Fools; 21 y 24-31 nunca en Set of Fools).
- **Prime:** id en `$pk dke.sq`, interruptor `$p2xxx dke.compat`, usado `$uxxx dke.sq`. 1 `grid`, 2 `ebl` ENDER BLADE, 3 `gsh` GRAVITY-SHOCK, 4/5 `vrt` VIRTUE V/H, 6 `lzr` BLAST, 9 `p2/dsd`, 10 `p2/chg` ABYSSAL CHARGES, 11 `rpr` REAPER, 12 `trn` agujero negro, 13 `tt` TOWERTRIDENT, 14 `gm` GHASTMINE, 15 `fi` FISSION, 16 `ev` EVOLVED VORTEX, 18 `bilinear`, 19 `trilinear`, 20 `fs` FURIOUS SHOT, 21 `stw` SNIPER TOWER, 22/26 `vrt` FURIOUS VIRTUE H/V, 23 `sk` SHOCKTRAIN, 24 `p2/fd` FURIOUS DIVE, 25 `fi/ff` FURIOUS FISSION, 27 `ui` UGLY IMPACT, 28 `mb` METEOR BURST, 29 `ra` RAIN AMETHYST, 30 `fbl` FURIOUS BLAST, 31 `sd` SOUL DRILL, 32 `fdr` FURIOUS DRILL (reusa `sd`), 33 `osl` OBSIDIAN DISK, 34 `fdk` FURIOUS DISK, 35/36 `edh` EYE DASH / FURIOUS, 37 `ebt` ENDERBITE.
- **Otros grupos:** `cr` Crystal Raid (blazes), `ds` DEATHSTRIKE, `hc` HYPERCHARGE, `gsp` GOLDEN SPEAR, `omt` OMNI-TRIDENT, `music`, `qte`, `si` invocación, `p1s` intro de Chaos Prison.
- **Daño de ataques nuevos:** `f1/cph {d:N}` (magia, enfriamiento de 1 s).
- **Rayo de cristal:** `beam_target:[I;x,y,z]` no se puede borrar: apagar con `f1/beam_park`, apuntar con `f1/beam_to`.
- **QTE:** interruptor `$qte dke.compat`; solo en ENDER BLADE (`ebl/q_*`, `x_*`, `qte/ebl_setup`). El comando del mod se ejecuta con origen del servidor: usar `execute at @s`.

## Probar
- `/dpb help`; `/dpb attack <nombre>` (= `dke:force/<nombre>`; Chaos Prison `cp/a<N>`, torres `cp/t<N>`, todos `cp/all_a|all_t`, parar `cp/stop`).
- `/dpb skip wave|raid|towers|chaos|monologue|prime|roar`, `/dpb summon`, `/dpb stop`, `/dpb test on|off` (sin ataques automáticos), `/dpb reset` (pelea + isla), `/dpb reset island`.

## Trampas (1.21.1)
- `anchored eyes` afecta a **cada** `^` posterior, también en funciones llamadas: volver a `anchored feet` antes de avanzar un rayo.
- `tp` sobre un proyectil anula su velocidad vertical: primero `tp`, luego `Motion`.
- Las líneas con `$(x)` empiezan por `$`. `random value a..b` exige a < b. `damage` acepta un solo objetivo: `execute as @a[...] run damage @s`.
- Partículas: `dust{color:[r,g,b],scale:s}`, `block{block_state:"..."}`. Atributos: `attribute @s minecraft:generic.<attr> modifier add <id> <valor> add_multiplied_total`.
- Sonido nuevo: `.ogg` en `repo/mod/src/main/resources/assets/dke/sounds/sfx/...` + evento en `assets/dke/sounds.json`.
- Música: volumen siempre 1 (más se salta la barra de Música); `predicate=dke:music_zone`, no `dragon_lair`; nunca `stopsound X` + `playsound X` en el mismo tick.

## Estado actual
- **Versión: DPB mod 1.0.27** (Alined-henaid, 11-12-2026), subida en la rama `dpb-mod-1.0.27` (PR contra `dpb-mod`, release `dpb-mod-1.0.27`). Instalada en la instancia, sin probar en el juego. `dpb-mod` sigue en la 1.0.8 de Ender.
- 1.0.20: Set of Fools sin cristales (todos `crystal_off` en `p1s/begin`, torres apagadas en fase 0 en `f1/run`; pasa a `p1s/to_s2` con `$rd dke.raid` 2 = wither muerto). El cofre invoca warden (oleada 5) y wither (7) tras vaciar la cola: `$rbs dke.raid` 1/2, `raid/bs_sum` (Fx SUMMON/BOSSBOOM). Ataques del cofre cada 200 ticks en `RaidChest` (estados 3 LASER, 4 THROW; sigue volando al invocar/atacar): eye dash/furioso (`rc/eye {f}`, sacados de Prime con `$p2edh`/`$p2fedh` 0; ojo y rueda en VFX: spin `eye`/`eyewheel`, `SpinTracker.grow`, `vfx.client.EyeWheel`; sin volcán ni obsidiana), laser y 5 espadas en `island.ChestAttacks` (`vfx.client.ChestFx`: Fx SUMMON 13, BOSSBOOM 14, SWORD 15, CLASER 16). Forzar: `/dpbhook chest eye|feye|laser|swords`. Trozos del techo de cristal con más `vy` (`GlassCeiling.make`).
- 1.0.21: rueda = engranaje 3D (`EyeWheel.wheel`), ojo y espadas con objetos del juego (`vfx.client.ItemSprite`: ender_eye, golden_sword); CHEST BEAM verde y grueso de 90 a -80 grados, cofre quieto (`RaidChest.fly`); SPIKES 10 cada 40 ticks (`/dpbhook chest spikes`); espera 300 ticks; el eye dash acaba al pasar la rueda a `dke.edh` 4 (`RaidChest.eyeBusy`).
- 1.0.22: anillo de fuego sin parpadeo + llamaradas en arco (`ClientVfx.flareTick/flareDraw`); CHEST BEAM animado (`ChestFx.laserFlow`); engranaje más ancho; ruedas del eye dash sin partirse: siguen el suelo ±2 bloques y explotan contra paredes de 3+ (`edh/w_wall`, `w_gr`, `w_boom`; `edh/split` ya no se usa); Dragon Blood lanza al jugador (`DragonBloodBlock.launch`); `island.CrackFloor` (suelo invisible de grietas para `dke.raider`); BLAST `comet 0.9`; náusea del breeze sónico 9 s; onda SONIC solo en el dodge (`/dpbhook dodge`, `DragonBrain.dodgeFx`), quitada de las embestidas.
- 1.0.23 (tarea en curso: ataques de partículas vanilla -> VFX, por tandas): BLAST (`lzr`: `v_seal` Fx SEAL, Fx ORB, `v_beam` beamto, `impact` wave/burst/blastwave; borrados `f_*`, `shell_*`, `fray`, `fade`, `breath`, `fx/blast*`), FURIOUS BLAST (`fbl`: Fx CRACK en `impact`, `ck_*` borrados, trail en `launch`), SOUL DRILL y FURIOUS DRILL (`sd`, `fdr`: convertidos con `kit/tools/gen_puff.py`). Nuevo `vfx.client.AttackFx` (Fx SEAL 17, ORB 18, CRACK 19 y `puff`) y `/dpbvfx puff <estilo> <pos> <dx> <dy> <dz> <vel> <n> <tam> <color>` (VfxPayload.PUFF 56; color hex o `[r,g,b]`). `gen_puff.py <carpetas>` convierte `particle` -> `puff` y avisa de tipos sin estilo.
- 1.0.24: TODOS los ataques pendientes sin partículas vanilla (`ebl`, `ev`, `ui`, `rpr`, `fi`, `ra`, `sk`, `mb`, `stw`, `hc`, `gsp`) con `kit/tools/gen_shape.py <carpetas>`: junta las líneas `particle` seguidas por condición/estilo/color/tamaño en un `/dpbvfx shape <estilo> <tam> <suelo 0|1|2> <color> <x,y,z[,dx,dy,dz,vel,n]>...` (`vfx.ShapePayload`, el servidor resuelve el suelo con el heightmap; lo dibuja `AttackFx.shape` -> `puffAt`); lo que usa `^`/`rotated` pasa a `puff`. 10.551 -> ~2.300 líneas. `gen_puff.py` ya detecta `$particle`.
- 1.0.25 (optimización): `vfx.client.ClientHub` = repartidor único de tick/render/GUI del cliente (los módulos se apuntan con `ClientHub.tick|render|gui`); solo corre en el End, 40 ticks tras salir y 200 tras cada paquete (`ClientHub.ping()` en `onPayloads`); `Cinema.onTick`, cámara, niebla y entradas siguen en el bus. `onServerTick`: sin jugadores en el End solo corre isla/`TempBlocks`/`FireTrail`. `onEntityTick` filtra primero por tipo. Borrado código muerto (`edh/e_new*`, `split`, `v_*`, `p2/vwave_*`, `p1s/cf/trims_*`, `fx/bm`, `fx/cp/tnt`, `f1/rm_part`, `vfx/ar_3`, `eyeh/`, `tornado:seat|player|core/capture...`; `tornado:tick` solo mueve núcleos). Arreglado `rpr/ray` (no cargaba desde 1.0.24). Probado en servidor dedicado (`./gradlew runServer`, carpeta `mod/run`, borrarla luego): sin errores de clases de cliente. El resto del DKE viejo (`tick_entities`, dragones antiguos) se dejó: quitarlo es arriesgado.
- 1.0.26 (skips): Garden guarda `$state dke.isl` (0 jardin, 1 SoF, 2 raid, 3 yerma); `isl/to_barren` lo completa en `p2/skip_do` y `force/monologue`. `force/raid_clear` = raid_skip sin música (monologue). `music/stop_all` pone `$m2d` 0. `MusicLoops`: un Loop parado antes de arrancar se calla en su primer tick (`killed`). `skip towers` (`ws_crystals`): SoF -> raid_skip; Chaos Prison -> revienta cristales `ShowBottom` (`ws_boom`). Grietas de la raid: `hw0` máx 2.2. Auxiliares `mono_dragon`, `roar_go`.
- 1.0.27: un solo jar (todo lo del resourcepack dentro; `logo.png`; log en `CAMBIOS.txt`, créditos en `CREDITOS.txt`). Muerte nueva: `DeathCine` (guion de 300 ticks: sigue al dragón, 4 planos de torres, plano lejano con roll, implosión en espiral, cielo roto con `GlassCeiling.build`, supernova) con `Cinema.script` (`Shot` pos/mirada/roll; la posición la pone `CameraSetupMixin` con `overridePos(pt)`); torres en orden y ticks comunes `DeathBroadcast.TOWER_AT/TOWER_KIND` + `Pillars.wreckPlan` (el paquete DEATHCINE lleva clave de pilares y semilla del orden); `DeathBroadcast.END` = 300. Luz del Final Roar: `ClientVfx.raysDraw` con haces `glow` (translúcidos si `shaderPack()`), núcleo, anillos, arcos y `raysTick`. Isla del Final Roar: `IslandBreak.greatCrack` (h 120/380/640/900) y `edgeStart`/`fallTick`/`drop` (bordes que caen; `IslandData.low`; `IsleFallPayload` -> `vfx.client.IsleFall`).
- Novedades a recordar: MEGADIVE (Prime id 38) y SUPER DIVE `sdv`; `t18` de torres borrado; Dragon Blood en las grietas de la raid; `BattleFx`/`Fx` (SCULKMARK, SCULKBEAM, PRISON), `DeathRoutes`/`RoutePayload` y `/dpbhook deathstrike` (rutas del DEATHSTRIKE dibujadas en el suelo); `island.IslandBreak` (grietas secas del Final Roar, `IslandData.broken`, se restaura al morir), `vfx.client.Debris` + `DebrisPayload` (trozos de bloque), `Pillars.wreckAll` nuevo (torres Pisa/partidas/en pedazos desde una explosión central; `/dpbhook island wreck`); `DeathBroadcast` regenera la isla, revienta torres y pone al jugador en el suelo mirando al cielo en la pantalla blanca; `Cinema.orbitCut` (deathcam sin subir). Blazes de la raid con nombre `V<crv> NOMBRE` (`cr/hit_raid`); BLAST vuelve a `comet`.
- No consta qué partes de 1.0.x ha probado el usuario en el juego: preguntar antes de dar algo por bueno.

## Pendiente
- Probar 1.0.20-1.0.27 en el juego (sobre todo la muerte nueva, la luz con Iris y los bordes que caen) y ajustar. Si alguna figura de `shape` se ve mal, mejorar su estilo en `AttackFx.puffAt` o hacer VFX propio.
- `bilinear` y `trilinear`: pasarlos de las funciones a Java (pedido por el usuario), al final.
- Punto 26: efecto de shader sobre toda la isla en el Final Roar: ver "Complemento DPB Island FX".
- Nombres "V" originales de los blazes: no aparecen en ningún sitio; se usan los del código (avisado).
- Llevar el QTE a SOUL DRILL (`sd/stop` es el gancho para quitar el taladro antes de tiempo).
- Sonido `dke:fx.ebl.parry` (bloqueo de espadas): falta el `.ogg` y el evento; luego usarlo en `ebl/parry_fx`.
- Opcional: espada del castigo (`ebl/q_pen`) que crezca girando.
- Ataques del SPEC: Tiempo detenido, Parry, Punto débil, Eco, Mirada, Fractura, Intercambio.
- Terminar Chimera Blaze, cuando el usuario lo pida.

## Complemento DPB Island FX (por hacer; plan aprobado en lo general, confirmar antes de programar)
- Punto 26 de `message.txt`: efecto de shader que cubre TODA la isla durante el minuto del Final Roar.
- **Nada de copiar The Shooting Star** (rimuru.dev, "All Rights Reserved", ofuscado; está en la instancia con `rimulib`): ni código ni ideas visuales. Solo se miró la técnica, que es estándar (postproceso a pantalla completa con la profundidad -> posición del mundo con `InvProj`/`InvView`).
- Con Iris/Complementary un shader propio puede no verse o verse mal (Iris sustituye el pipeline), por eso va en un **mod aparte, solo cliente**, que se apaga solo si hay un pack de shaders activo (Iris por reflexión, sin dependencia).
- Plan: mod "DPB Island FX" en `repo/addon/` con su build (`build.sh` saca también su jar y va en cada release). Shader GLSL propio sobre una malla pegada a la superficie de la isla hasta el borde (calculada una vez en el cliente, cuadros de 2x2). Aspecto propio: vetas de energía morada/blanca que palpitan, ondas desde el centro, intensidad que sube durante el minuto (a la par que `IslandBreak`) y se apaga al morir el dragón.
- Enlace: el mod principal no depende del complemento; expone un gancho de cliente mínimo (empieza/acaba el efecto de isla) que dispara `FinalRoar` al empezar y en `end`, y `/dpbvfx islandfx on|off` para forzarlo. Sin el complemento no pasa nada.
- Versión prevista: la siguiente libre; probar en el cliente virtual con y sin Iris.
