# Proyecto Dragon Prime Battle: datapack del Ender Dragon (antes DKE + True Ending + Ender Attacks "Ultimate")

## Reglas del usuario (siempre)
- **Respuestas cortas.**
- **Antes de escribir código de más de 2 puntos:** decir qué se entendió y esperar confirmación.
- **Log:** después de cada cambio, actualizar `README_DKE.txt` dejando solo los **últimos 5 cambios**. Subir la versión ("Ultimate vNN") en `pack.mcmeta` y en el README.
- **Comentarios:** cada función nueva o cambiada lleva `# Ultimate vNN: qué hace / ejecutor / cómo forzarla`.
- **Al terminar:** contar solo lo que se hizo.
- **Ataques nuevos:** no poner avisos en la barra de acción (actionbar/hotbar) salvo que se pida.
- **GitHub (proyecto compartido):** cada avance se sube a `kemonogoat/DPB-datapack` con el datapack (`datapack/`) y el resourcepack (`resourcepack/` = EPB Resources). Clon de trabajo en el scratchpad; `gh` está en `~/.local/bin/gh` (cuenta Alined-henaid). Rama + pull request contra `main` (no hacer merge).
- **Siempre comprobar GitHub:** al empezar y antes de cada push, `git fetch` y mirar si `origin/main` o la rama `ultimate-v126` tienen commits nuevos del otro colaborador.
- **Nueva conversacion:** si aun no se ha hecho en esa conversacion, analizar el datapack (estructura, version, analizador `an.py`/`val.py`) antes de cambiar nada.
- **Antes de terminar una conversacion:** subir siempre la version actual a GitHub.
- **Releases:** con cada version subida, `INSTALL=0 bash build.sh vNNN` en el clon y `gh release create vNNN dist/DPB-datapack.zip dist/DPB-resources.zip --target ultimate-v126`: siempre el datapack junto con sus resourcepacks. Descripcion: nombre del autor de la(s) version(es) (autor de los commits, ahora Alined-henaid) y lo que se hizo en cada version desde la release anterior. Luego borrar la release anterior (`gh release delete <v> --yes --cleanup-tag`): solo queda la ultima.

## PRIMERA VEZ: instalación (hacer esto antes de cualquier otra cosa)
1. **Buscar la instancia de Minecraft 1.21.1 con NeoForge.**
   - Carpetas típicas:
     - Linux: `~/.minecraft`, `~/.local/share/PrismLauncher/instances/*/minecraft`, `~/.var/app/*/data/*/instances/*` y `~/.local/share/ModrinthApp/profiles/*`.
     - Windows: `%APPDATA%\.minecraft`, `%APPDATA%\PrismLauncher\instances\*\minecraft`, `%APPDATA%\ModrinthApp\profiles\*` y CurseForge `~\curseforge\minecraft\Instances\*`.
   - Una instancia es válida si tiene `mods/` con un mod de **Illager Invasion** y otro de **Mutant Monsters**.
   - Si hay varias, preguntar al usuario.
2. **Listar los mundos** de `saves/` y **preguntar en cuál** se instala.
3. **Guardar las rutas** confirmadas en la sección "Rutas" de este archivo (abajo).
4. **Instalar desde `paquetes/`** (descomprimido, para poder editarlo):
   - `DKE_TrueEnding_Ultimate_v88.zip` → `<mundo>/datapacks/DKE_TrueEnding_Ultimate/`. Antes, quitar o renombrar a `.bak` cualquier versión anterior de DKE que esté en `datapacks/`.
   - Los 3 resourcepacks → `<instancia>/resourcepacks/<nombre sin .zip>/`. Primero sacar las versiones anteriores a `resourcepacks/_old/`.
   - `qte_engine-0.4.22.jar` → `<instancia>/mods/`.
5. **Activar git** en la carpeta del datapack: `git init`, `.gitignore` vacío y un primer commit "Ultimate v88 (base)".
   - Hacer un commit por cada versión: así se puede volver atrás.
6. **Pedirle al usuario que pruebe:** abrir el mundo, ejecutar `/reload`, activar los resourcepacks en Opciones, y `/function dke:force/cp/all_t`.

## Rutas (se rellena en el paso 3)
- Instancia: `/home/alined/.local/share/PrismLauncher/instances/ender prime/minecraft`
- Mundo: `/home/alined/.local/share/PrismLauncher/instances/ender prime/minecraft/saves/ender dragon test 2`
- Datapack (carpeta de trabajo): `/home/alined/.local/share/PrismLauncher/instances/ender prime/minecraft/saves/ender dragon test 2/datapacks/Dragon Prime Battle`
- Resourcepack: `EPB Resources` (unico; los 3 DKE v359 viejos estan en `resourcepacks/_old/`)
- Resourcepacks: `/home/alined/.local/share/PrismLauncher/instances/ender prime/minecraft/resourcepacks`
- Mods: `/home/alined/.local/share/PrismLauncher/instances/ender prime/minecraft/mods`

## Qué es cada cosa
- **Datapack** (pack_format 48, MC 1.21.1 NeoForge). Namespaces: `dke` (principal; desde v138 incluye ENDER GRID / BILINEAR / TRILINEAR BOUNCING en `dke:grid|bilinear|trilinear/*`, antes `ender_attacks`), `true_ending` (TRU.E), `tornado`.
- **Mods necesarios:** Illager Invasion (`illagerinvasion:*`), Mutant Monsters y, opcionalmente, `qte_engine`. Texturas del dragón por nombre con OptiFine CEM / ETF.
- **Resourcepack `EPB Resources`** (Ender Prime Battle, pack_format 34): junta los 3 DKE v359 (v125). Mismas IDs de sonido y `custom_model_data`; rutas nuevas:
  - musica en `assets/dke/sounds/music/00_antes_de_la_pelea`, `01_set_of_fools`, `02_chaos_prison`, `03_interludio`, `04_ender_dragon_prime`, `05_chimera_blaze` (fades en `fade_out/`);
  - efectos con prefijo `sfx/` (ej. `dke:sfx/fx/blast/...`); modelos de `dke_ebl`/`dke_rayo`/`dke_wings`/`ender_attacks` pasan a `dke:item/<grupo>/`.
  - Sonido nuevo: `.ogg` en `assets/dke/sounds/sfx/...` y su evento en `assets/dke/sounds.json`.
  - Los 340 eventos `dke:*` que usa el datapack existen.
  - 11 valores de `custom_model_data` del DKE original no tienen modelo (se ven como el ítem vanilla).

## Flujo de la pelea (`dke.phase`)
- **Inicio:** hay un shulker brillante en el centro; disparándole empieza la pelea (`p1s/gate_*`).
- **0 "¿?" / Set of Fools:**
  - el dragón está oculto a y=-50;
  - los 4 cristales lanzan ataques de torre;
  - hay un anillo de fuego morado y una raid de 7 oleadas;
  - después hay que romper los cristales (`p1s/s1`). Aparece un ojo de ender en el centro que hay que golpear o disparar (`p1s/s2`); luego warden y wither, espiral del fragmento y la estrella (`p1s/s3`), gateway y bajada del dragón (`p1s/s4`) y `chaos_begin`.
- **1 Chaos Prison (1024 HP):**
  - el dragón está fijo en el centro, a 12 bloques del suelo, dentro de un cubo de partículas;
  - es invulnerable mientras queden cristales;
  - a 512 HP se libera (tag `dke.freed`) y hay una pausa global de 71 ticks (`pz/*`);
  - a 60 HP empieza la secuencia del huevo y el monólogo (`compat/seq_run`).
- **3 Ender Dragon Prime (1024 HP):**
  - planificador `p2/sched` + `p2/sq_pick` (v199: sorteo directo entre los que quedan, `sq_cnt`/`sq_walk`/`sq_mark`; ids `$pk dke.sq` en 1..32, interruptores `$p2xxx dke.compat`, usados `$uxxx dke.sq`, permisos `p2/sq_allow`);
  - FURIOUS al romper un cristal, DEATHSTRIKE al 66 % y al 33 %;
  - las torres usan el mismo sistema que Chaos Prison (`f1/prime_towers` → `f1/towers`).
- **4 The Final Roar:** al perder el tótem, 100 s invulnerable con ataques en cadena; luego se posa, se carga y muere solo (`compat/final_death`).

## Sistemas clave
- **Encendido (v138):** el unico tick es `dke:gate/tick`: apagado hasta que un jugador entra al End (`$on dke.gate`, a mano `dke:gate/on`/`off`). Modo reposo: `$idl dke.gate` > 1200 ticks sin dragon/Set of Fools/respawn -> `$run dke.gate`=1 solo 1 tick/s; los bucles de efectos sobrantes de `compat/phase_tick` y `p2/tick` llevan `if score $run dke.gate matches 1`.
- **Tick:** `pz/g_*` filtra los ticks (pausa global si `$pz dke.compat ≥ 1`). `compat/phase_tick` **nunca se pausa** y coordina todo. `compat/phase_pin` va después de TRU.E y fuerza invulnerabilidad, posición y `DragonPhase`.
- **Chaos Prison** (`dke:f1/*`, ejecutor: dragón):
  - ciclo `f1/cycle`: `$a` es el ataque, `$t` el tick y `$c` la espera;
  - despachador `f1/atk_tick`; cada ataque termina con `f1/atk_end`;
  - lista sin repeticiones `f1/pick` (+ `pick_cnt`, `pick_rnd`, `pick_take`, `pick_reset`). Ids: 1–25 sin el 9 (20-25 en `dke:cpn/*`, v198).
- **Torres** (ejecutor: cristal con `dke.f1tower`):
  - `f1/towers` usa `$ta` (ataque), `$tt` (tick) y `$tc` (espera); despachador `f1/tower_tick`; cada ataque termina con `f1/tower_end`;
  - lista `f1/tpick`. t1–t31 válidos; t17 solo en Set of Fools; t21, t24–t31 nunca en Set of Fools. t31 (cristal láser, `f1/lc_*`) usa el láser de TRU.E (`true_ending:boss/laser/init`); su cristal lleva `dke.f1lc` y no cuenta como torre.
- **Golpe de los ataques nuevos:** `dke:f1/cph {d:N}` (magia, enfriamiento de 1 s, objetivo `dke.f1cd`).
- **Rayo de cristal:** el formato 1.21.1 es `beam_target:[I;x,y,z]`, y **no se puede borrar**. Para "apagarlo" se usa `f1/beam_park` (apunta al propio cristal); para apuntarlo, `f1/beam_to`.
- **Pillager de ballesta (t20):** sin IA, dispara flechas Power 2 por script cada `$pfr dke.f1` ticks.
- **Barras de vida:** `$barm dke.compat` 0 auto / 1 on / 2 off (`dke:bars/toggle`, `on`, `off`, `auto`).

## Comandos de prueba
- **Modo test (v117):** `/function dke:test/on` / `test/off` / `test/toggle`: sin ataques automaticos del dragon ni de las torres; los `force/*` siguen.
- **Chaos Prison:**
  - `/function dke:force/cp/a<N>` (dragón) y `/function dke:force/cp/t<N>` (torres);
  - `dke:force/cp/all_a` y `dke:force/cp/all_t` lanzan todos en orden;
  - `dke:force/cp/stop` detiene la prueba.
- **Prime:** `dke:p2/skip` salta a Prime. METEOR BURST (`dke:mb/*`, id 28, magical fire charges que dejan magic fire 5x5): `dke:force/meteor_burst`. RAIN AMETHYST (`dke:ra/*`, id 29): `dke:force/rain_amethyst`. También `dke:force/<ataque>` (por ejemplo `furious_virtue_v`, `deathstrike`), `dke:force/raid_skip` y `dke:force/wave_skip` (v156: salta la oleada/descanso actual de Set of Fools; en la 7 o con la raid superada rompe los cristales).

## Trampas conocidas (1.21.1)
- **`anchored eyes`:** se aplica a **cada** `^` posterior, también dentro de funciones llamadas. Hay que volver a `anchored feet` antes de avanzar en un rayo.
- **`tp`** sobre un proyectil anula su velocidad vertical: primero `tp` (rotación) y luego `Motion`.
- **Macros:** las líneas con `$(x)` empiezan por `$`. `random value a..b` exige a < b.
- **Partículas:** `dust{color:[r,g,b],scale:s}`, `block{block_state:"..."}`.
- **Atributos:** `attribute @s minecraft:generic.<attr> modifier add <id> <valor> add_multiplied_total`.
- **Sonidos:** los eventos nuevos se añaden en `EPB Resources/assets/dke/sounds.json`, con el `.ogg` en `assets/dke/sounds/sfx/...`.
- **Musica:** volumen del playsound siempre 1 (mayor que 1 se salta la barra de Musica del jugador); usar `predicate=dke:music_zone` (±192), no `dragon_lair`; nunca `stopsound X` + `playsound X` en el mismo tick.

## Estado actual (para seguir en otra conversacion)
- Ultima version: **Ultimate v201** (todo en el PR #1, rama `ultimate-v126` de `kemonogoat/DPB-datapack`; clon de trabajo en el scratchpad `repo/`, si se borro volver a clonar).
- Desde v138 la rama incluye `main` (renombrado del otro colaborador): en GitHub los packs se llaman **DPB-datapack** / **DPB-resources** (`build.sh` crea `DPB-datapack.zip` y `DPB-resources.zip`). Las carpetas locales siguen siendo `Dragon Prime Battle` y `EPB Resources`. Antes de cada push, `git fetch` y juntar `origin/main` si tiene commits nuevos.
- Al publicar: `rsync` del datapack a `datapack/` y, si cambian sonidos o modelos, de `EPB Resources` a `resourcepack/`; commit como Alined-henaid y push a la misma rama.
- **SOUL DRILL** (`dke:sd/*`, id 31 en `p2/sq_pick`, `$p2sd dke.compat`, `$usdr dke.sq` (v138; `$usd` es de SUPER DIVE), forzar `dke:force/soul_drill`):
  - fases `$ph dke.sd`: 1 esfera vuela de la boca (`sd/orb_fly`) -> 4 los 81 bloques llegan de 24 bloques y se juntan (`sd/form`, `form_push`, 24 ticks) -> 2 cae a 75 grados (`sd/fall`) -> 3 taladra 400 ticks y se hunde hasta desaparecer (`sd/drill`);
  - marcadores: `dke.sd.c` centro (rotado: `^z` = eje hacia la punta, punta en `^ ^ ^12.9`), `dke.sd.s` esfera, `dke.sd.g` suelo, `dke.sd.k` punta de grieta, `dke.sd.pt` jugador, `dke.sd.gw` rayos, `dke.sd.fb` bloques de suelo;
  - bloques `dke.sd.b` con capas `dke.sd.l0..l6` (solo la punta `l6` brilla), giro por fotogramas `$f/$fa/$fb` + `sd/b/<id>`;
  - extras v135: `heat`, `sp_*`, `rg_*`, `quake`/`q_tick`, `spark`, `ch_tick`, `pulse`, final `x_tick`; sonidos propios `dke:fx.sd.drill` y `dke:fx.sd.pulse`;
  - `sd/stop` es el gancho para el futuro QTE que quitara el taladro antes de tiempo.
- Validador: `an.py`/`val.py` ya no existen; hay uno simple en `scratchpad/s/val.py` (si se borro, rehacerlo: referencias `function`, lineas con `$(` sin `$`, JSON). Sus avisos en `bilinear|trilinear/mat*`, `raid/sk`, `qte/sword_w_retry`, `free_fx_*`, `clip_*` son falsos positivos. Si el juego no carga una funcion, mirar `logs/latest.log` ("Failed to load function"); el estado de los scores se puede leer de `saves/<mundo>/data/scoreboard.dat` (lector `scratchpad/s/nbt.py`).
- Ultimos cambios (04-12-2026): v201 sin anillo de soul fire en los rayos de las grietas (borrado `sd/gw_ring`); FURIOUS DRILL espera 4 s tras 3 grietas antes del salto (`fdr/jw_tick`, `$jw dke.sd` 80, sin grietas nuevas en la espera); v200 SOUL DRILL sin llamas/lava en la obsidiana (`sd/fb_tick`); NUEVO FURIOUS DRILL (`dke:fdr/*`, id 32 en `p2/sq_pick`, `$p2fdr dke.compat`, `$ufdr dke.sq`, forzar `dke:force/furious_drill`): reusa `sd/*` con `$fur dke.sd` 1 (grieta x2 en `sd/drill`, `sd/k_end` -> `fdr/k_done` cuenta `$kc`; cada 3 grietas `fdr/boom` + salto `fdr/jump`/`jump_tick` `$ph 5`, 2 saltos `$jn`; al final `sd/stop` -> volcan `fdr/vol_*` marcador `dke.fdr.v`, bloques `dke.fdr.vb`, cargas `dke.fdr.mc` `fdr/mc_*` magic fire 4x4); v199 listas completas: Chaos Prison espera a11/a13 si solo faltan ellos y hay torre atacando (`f1/pick_wait`, `$wbig dke.f1` frena `f1/towers`); Prime sorteo directo (`p2/sq_cnt`, `sq_walk`, `sq_rnd`, `sq_mark` al lanzar, `$sqa/$sqk/$sqx`), fin de lista solo con todos hechos (`p2/sq_end_chk`; quitados `$lim` y el anti-atasco de 20 s); v198 Chaos Prison: ataques nuevos del dragon a20-a25 en `dke:cpn/*` (a20 shulkers `sb_*`, a21 flechas `ar_*`, a22 espadas del suelo `sw_*` (marcador `dke.cpnsw`), a23 laser barrido `lz_*` (usa `f1/lc_ray`), a24 huevo de creeper `eg_*`/`cr_*` (TNT con `f1/x5t_fire`), a25 bebe jinete `jk_*`); todo con tag `dke.cpn`, `cpn/clean` en `f1/atk_end`; sin romper bloques; bolsa `f1/pick*` y `cq_a` hasta 25; Chaos Prison ids 1-25 sin el 9; v197 arreglo: solo salian 4 cristales en Chaos Prison/Prime (si/finish mataba los extra antes de guardar las posiciones de pilar `dke.crystal`; ahora `si/mk_pos`); v196 datapack en el mundo `ender dragon test 2`; TNT `dke.fxt` sin romper bloques (`f1/tnt_chk`, `tnt_boom` desde `compat/phase_tick`); jaula de obsidiana quitada cada s fuera de Set of Fools (`raid/cg_clear` desde `tick_1s`) y en `force/ws_crystals`; v195 rayos de Chaos Prison nacen en el centro y se abren (`tick_entities/hazards/arm_grow`, `arm_tp`, `dke.hzid`/`dke.hzr`, tag `dke.hzg` sin dano), rastro de fuego (`hazards/thunder`), LLAVES DE LA PRISION (`p1s/pk_*`: orbitan dentro del cubo; a 512 HP `p1s/free` -> `pk_free` -> `pk_seq` 61 ticks: corte en X `pk/s1..s10` (generador `kit/tools/gen_pk.py`, dibujos `capturas/keys.png`, `key slash.png`), t45 `pk_cut` rompe el cubo con `cube_off`; sonidos en master porque `pz/hold` corta hostile), X central en la figura de la intro (`cf/p4`); v194 figura de la invocacion con orientacion fija al este (`si/view` `rotated -90 0`, sigue en el huevo); v193 figura nueva de la invocacion = dibujo `~/Desktop/capturas/nuevo.png` (alas + ojo, `gen_si.py` lee la imagen: `img_base`), sonido `dke:fx.earthquake` (`sfx/fx/quake/earthquake.ogg`) en `isl/barren` y en `sd/drill` (pitch 1.4 cada 160 ticks, `$160 dke.sd`; `sd/stop` lo corta); v192 llaves de la intro: bajan lento 2 bloques con remolino (`key_down`, `key_sw`, 101-149), al ojo 150-169, fin 170; v191 temblor antes del choque (`p1s/cpi_shake`, `shk`), figura radio 15 (centro `p1tgt`+3), explosion al empezar Chaos Prison (`cpx_burst`, `cpx_tick`, `cpx_ring`, marcador `dke.cpx`); v190 pausa con el golpe cp_intro antes de Chaos Prison (`cpi_pause`) y figura x2; v189 INTRO NUEVA de Chaos Prison (ver abajo 'Intro de Chaos Prison (v189)'); v188 huevo = block_display de dragon_egg (todas las `si/*` buscan `type=block_display,tag=dke.si.e`) y fade out de 2 s en la parte 1; v187 huevo de dragon con glow morado en vez del ojo de la invocacion (`si/eye_on`); v186 pista nueva de la parte 1 del intro theme; v185 musica de la raid a volumen 1 (con 10000 ignoraba la barra de Musica; no usar volumen >1 en musica); v184 fade out parte 2; dragon/cristales en t549 (durante el fade), raid + tema 1-3 al acabar la parte 2 ($rt 24); v183 tema 1-3 arranca en `si/sof` (`music/rm_go`), `p1m_start` marca `dke.pmh` al final, prueba `dke:force/test_r13`; v182 una sola explosion al empezar Set of Fools (mod BEI dpb10: `dpb_summon` silencioso), fade in en la parte 2, tema 1-3 sin welcome previo y temas de la raid con volumen 10000; v181 invocacion mejorada (fade parte 1, alas anchas, sube mas, onda expansiva `si/sw` + `sw/w0..31`, raid inmediata sin titulos); v180 INVOCACION NUEVA (`dke:si/*` + mod BEI dpb9; `dke:sm/*` borrado), v179 intro de Chaos Prison. Todo sin probar: preguntar al usuario como va.
- **Intro de Chaos Prison (v189-v190, sin probar):** golpe al ojo (`p1s/eye_go`) -> `p1s/s3` 233 ticks (v190: figura x2, hexagono radio 12; orbita 40-210; trims al ojo 190-205; t211 pausa `cpi_pause` con glow y golpe `cp_intro`; t231 `orb_go`; t233 `cpi_end`; llaves a +-17). Detalle v189: t1 `cpi_start` (marcador centro `dke.cpc` en `dke.p1tgt`+2 mirando al jugador; ojo `dke.p1star` sube a +5; estrella `dke.p1ns` y eco `dke.p1sh` caen, `rl_fall`) | t20-210 figura vertical `cf_draw` (`p1s/cf/p0..p9`, cada 3 ticks; generador `kit/tools/gen_cpf.py`, dibujo de referencia `~/Desktop/capturas/2.png`) | t46/50 trims `dke.cptr` con glow (`cf/trims_sq`, `trims_di`) | t40 `cpi_mid`: tema `dke:music.cp_intro_theme` (fade in, 171 ticks), el ojo baja al centro (60 ticks), orbita horizontal `sp_init`/`sp_step` (40-199, alrededor de `dke.cpc`) | t100-130 llaves `dke.cpk1` (trial_key, arriba) y `dke.cpk2` (ominous, abajo) `key_*` | t180-195 trims al ojo `tr_go`/`tr_end` | t200 `orb_go` | t211 `cpi_end`: golpe `dke:music.cp_intro`, `chaos_begin`, gateway `dke.p1gw` con `gw_tick` (desde `compat/phase_tick`, 50 ticks). Ya no hay etapa `$p1s` 4. Probar: `dke:force/cp_intro`.
- **Invocacion (v180):** perlas `dke.si.pl` en el borde del portal (`si/pl_chk` cada s, `pl_spawn`, `pl_tick`, `pl_take`) -> `si/start` -> `si/run` (`$si dke.si` 1, tick `$t`: 0-41 espiral `sp/t*`, 42 ojo `dke.si.e` + interaccion `dke.si.ei`, figuras `fig/b_g*|b_f*|m*|s*|i*|up` dibujadas por jugador con `si/draw`/`view`, 327 parte 2, 341 `boom`, 573 `finish`). `finish` llama al mod `/end_island dpb_summon` (macro `si/cmd`), deja 4 cristales y pone `$go dke.si` 1 -> `p1s/begin` llama `si/sof` (sin ojo del inicio, raid ya). Salto: `si/hit_chk` -> `skip`. Sonidos `dke:music.si_p1|si_p2` (`music/01_set_of_fools/intro/`). Generadores de figuras/funciones en `kit/tools/gen_si.py`, `gen_si_fn.py` (validador `kit/tools/val.py`; sus FALTA con prefijo de macro son falsos positivos). Probar: `dke:force/summon_intro`, `dke:force/summon_pearls`.
- Siguiente paso: llevar el QTE a SOUL DRILL (`sd/stop`); sonido custom `dke:fx.ebl.parry`; opcional: espada del castigo (`ebl/q_pen`) que crezca girando; preguntar si borrar `LOG_v116.md`, `LOG_ARREGLOS_v116.md` y `v115_a_v116_datapack.patch` del repo. Release actual en GitHub: v201 (unica). CLAUDE.md tambien esta en la raiz del repo.
- **Resumen de la conversacion v160-v161 (Set of Fools, 28-11-2026):**
  - Musica (archivos fuente en la carpeta del escritorio `efectos de sonido`): `EPB Resources/assets/dke/sounds/music/01_set_of_fools/welcome.ogg` (evento `dke:music.p1_pre`, 6851 ticks) y `raid/r13_theme` (`sof_r13`, 1610), `r46_intro` (`sof_r46_intro`, 160), `r45_theme` (`sof_r45`, 4480), `break` (`sof_brk`, 668), `r67_theme` (`sof_r67`, 5120), `sof_outro` (raid end, 942). Los temas v154 de las oleadas 3-7 estan borrados. `fade_out/` (fade del tema viejo, `pf_*`) queda sin uso.
  - Flujo: welcome antes de la raid ($pmn 1) -> oleadas 1-3 y sus descansos = tema 1-3 -> oleada 4 = intro 4-6 + tema 4-5 -> la 5 sin descanso -> descanso tras la 5 = break -> oleada 6 = intro 4-6 + finals -> la 7 sin descanso, sigue con las torres -> al destruirlas outro y silencio (welcome no vuelve).
  - Codigo: `music/rm_set` (desde `raid/next`), `rm_keep {t}`, `rm_go {t,i}` (pista `$rmw` 1 tema 1-3, 2 tema 4-5, 3 break, 4 finals; i=1 intro: `$pmn` 5 -> `rm_adv` -> 6), `rm_rest` (solo tras la 5), `rm_len`, `rm_set9` (outro, `$pmn` 9), `rm_stop`. Sin descanso tras las oleadas 4 y 6 en `raid/cleared` ($rt 1). Regla: `rm_go` nunca hace stopsound del tema que lanza.
  - Intro de la Chaos Prison (v179): `p1s/to_s2` outro + ojo (`eye_spawn`, `eye_at`: display `dke.p1star`, shulker invisible `dke.p1eh`, interaccion `dke.p1ei`, texto `dke.p1et`, advancement `dke:p1s_eye_hit`) -> `eye_go` -> `rl_take` (reliquias de la raid `dke.rbr`/`dke.rbrw`/`dke.rbrt`, flotan en el cielo desde `raid/bs_rtick`; si faltan se crean) -> `s3` 380 ticks: caen (`rl_fall`, `rl_fx`), espiral (`sp_*`), el ojo sube (`eye_up`), `sting` t358, `orb_merge` t378, `to_s4` t380 -> gateway en el medio (`s4`, 20 ticks) -> `dsc_end` (dragon sale ahi, `chaos_begin`). Sin warden/wither (borrados `mb_*`, `ex_*`, `dsc_start`).
  - v161 (sin probar): arreglado el tema 1-3, que no sonaba (stopsound del mismo tema en el tick). Todo v160/v161 sin probar en el juego: preguntar al usuario como va.
  - Comando de prueba: `/function dke:force/wave_skip` (salta oleada o descanso; en la 7 rompe los cristales).
- **Mod modificado YUNG's Better End Island (DPB edition, 3.1.2-dpb1, 30-11-2026, sin probar):** fork del codigo original (github YUNGNICKYOUNG/YUNGs-Better-End-Island, rama `1.21.1`, LGPLv3, creditos al autor) en el scratchpad `bei/` rama `dpb-edition` (compilar: `JAVA_HOME=/usr/lib/jvm/java-21-openjdk ./gradlew :NeoForge:build`; cambios en `MODIFICATIONS_DPB.md`). Instalado en `mods/` (original en `mods/_old/`). Cambios: pilares a radio 64 (antes 54; los viejos se borran en `/end_island reset` y al reinvocar), torre central sustituida por pincho de bedrock (punta en portal+21 = y80 en el mundo de prueba, igual que el tejado de la torre: el shulker sigue en y81) con portal de salida en anillo alrededor (radio 4-6, borde de bedrock hasta 7,5; cristales de invocacion en el borde a 7 bloques), huevo vanilla en la punta. En el mundo actual hay que hacer `/end_island reset` una vez. Pendiente: subir el fork a GitHub (LGPL exige publicar el codigo si se reparte).
- **Sonido custom pendiente:** `dke:fx.ebl.parry` (bloqueo de espadas) -> `.ogg` en `EPB Resources/assets/dke/sounds/sfx/fx/ebl/` + evento en `sounds.json`; luego cambiar `ebl/parry_fx` (ahora sonidos vanilla).

## Pendiente
- v184 probado: el tema 1-3 ya suena (separado del tick del dragon). v185 sin probar: volumen 1.
- v184: tema 1-3 separado del tick del dragon. En v183 el servidor SI lanzaba el tema (dke.pmh puesto tras el playsound) y no se oia: problema del cliente al coincidir con la aparicion del dragon (log: music.dragon en el mismo instante); mod rsls con maxStreamingSources=8.
- v183 sin probar: tema 1-3 (en v182 seguia sin sonar; si v183 falla, pedir `/function dke:force/test_r13` para saber si es el cliente).
- v182 sin probar: explosion unica, fade in parte 2, arreglo del tema 1-3 (en v181 el servidor si lanzaba el tema: $pmn 6, $rmw 1). Mod BEI 3.1.2-dpb10 instalado (dpb9 en `mods/_old/`).
- v181 sin probar: mejoras de la invocacion (ver Ultimos cambios).
- v180 sin probar: invocacion nueva (perlas + animacion con el intro theme, salto con el ojo, cristales + raid al final). Mod BEI 3.1.2-dpb10 instalado: sin invocacion propia, `/end_island dpb_summon`.
- v179 sin probar: intro de Chaos Prison sin warden/wither: reliquias de la raid (`dke.rbr`) flotan en el cielo (`raid/bs_rtick`), al golpear el ojo caen (`p1s/rl_take`, `rl_fall`, `rl_fx`) y orbitan (espiral `sp_*`); gateway en el medio (`to_s4`, `s4` 20 ticks) y el dragon sale ahi (`dsc_end`, sin bajada).
- v178 sin probar: espiral de la invocacion = galaxia de dust de colores (`sm/arm_p`, `spiral`).
- v177 sin probar: animacion de invocacion de cristales: el mod BEI 3.1.2-dpb8 (`world/DPBHooks`, instalado) llama a `dke:sm/next {i,n,x,y,z}`, `sm/on {i,x,y,z}`, `sm/end`; perla del centro (`sm/pearl`, `p_tick`), linea de la torre activa a la siguiente (`sm/line`, `ln`), espiral con un brazo por torre activa (`sm/spiral`, `sp_loop`, `arm`, `arm_p`); tick desde `gate/tick` con `$sm dke.sm`.
- v176 sin probar: cerezos en la isla (`isl/tr_loop` #f 4..5, `isl/cherry` -> `ch_go`, `ch_loop`). Mod BEI 3.1.2-dpb7 (instalado, dpb6 en `mods/_old/`): `mixin/WitherBossMixin` oculta la barra de los withers con tag `dke.rbt`/`dke.p1wt`. dpb6: sonic boom 50 % del warden `dke.rbw`.
- v175 sin probar: warden de la raid ataca (no tocar sus datos cada segundo: reinicia el cerebro; `bw_anger` cada 50 s con `dke.rfs`), baja al suelo al liberarse; ghasts/blazes 200 HP + disparo extra (`raid/hs_*`); jaula de obsidiana en los cristales (`raid/cg_on` en `raid/start`, `cg_off` al liberar el wither / victory / stop; `$cv dke.raid`).
- v174 sin probar: warden de la raid sin excavar (`raid/bw_anger`, dig_cooldown); barra `dke:raid` siempre oculta en la raid; barra `dke:phase` en Set of Fools = cristales `dke.p1c` (max 4, `compat/phase_bar`); estanques y rio a `blue_stained_glass` (no lana).
- v173 sin probar: barra de la raid arreglada (raid/next ponia $ra = total y run sumaba la cola -> doble); oleada 1 sola a los 100 ticks; descansos solo tras la 3 y la 5 (`raid/cleared`); rio a lana azul claro al empezar Set of Fools (`isl/rv_l`, `rv_start {m:3}` desde `isl/sof`; aviso de fin ahora `$rvdn`); particulas moradas de TRU.E solo con dragon `dke.phase` 1..4 (`true_ending:ambience/a_main`, `a_main_no_dragon`). Mod BEI 3.1.2-dpb6: sonic boom al 50 % solo del warden con tag `dke.rbw` (`dpb/RaidWardenSonicBoom`); quitados `raid/bw_hit`, `bw_heal`, advancement `raid_sboom`.
- v172 sin probar: RIO (`isl/rv_*`: `rv_pick` linea al azar guardada en `$rva/$rvd` + storage `dke:isl rv`, `rv_start {m}` 1 agua / 2 quitar, `isl/done` -> rio -> `done_b`; mundo ya hecho: `dke:isl/river_new`); VIENTO en vez de las particulas moradas del anillo (`ring/wind`, `wg`, marcadores `dke.rwg`); raid sin descansos tras 1-4 y 6, descanso con ojo antes de la 1 (`raid/start`); particula del pincho al rayo (`raid/so_*`, rayo espera con `dke.rsw`); WARDEN oleada 5 / WITHER oleada 7 quietos en el pincho (`raid/bs_*`, tags `dke.rboss`/`dke.rbf`, equipos `dke_rbw`/`dke_rbt`), sonic boom al 50 % (`dke:raid_sboom` -> `bw_hit`, `dke.dmt`/`dke.sbh`), reliquias que suben (`bs_relic`, `bs_rtick`). El usuario modificara mas al warden y al wither.
- v162-v171 y mod BEI dpb5: probados y funcionan (01-12-2026).
- v171 sin probar: ojo de ender (`dke:eyeh/make {tg,txt}`) en vez de los shulkers del inicio (`dke.gsh`, `p1s/gate_*`) y de los descansos (`dke.rfb`, `raid/fb_*`).
- v170 sin probar: raices mas grandes (`isl/rt_go`, `rt_seg`: 10..22, 2x2 arriba); raid: flash al inicio del rayo (`raid/sp_fx`) y glow blanco 1 s al caer (`raid/sp_hit`).
- v169 sin probar: postes de luz y bancos (`isl/deco_new`, `deco_build`, `deco_clear`, marcadores `dke.isl.dc`), raices colgantes (`isl/roots`, `rt_*`), 25 % menos plantas. Mod BEI 3.1.2-dpb5: spawn en (180,110,0), plataforma 11x26x11 (`spawn_platform.nbt` ampliada), pasillo con escaleras hasta y54 (`DPBSpawn`).
- v168 sin probar: `/function dke:isl/reset` une `/end_island reset` (macro `isl/bei_reset`) + isla jardin; se lanza solo al entrar al End la primera vez (`isl/init`, `$init dke.isl` 4).
- v167 sin probar: tick propio de la isla `dke:isl/run` (tag minecraft:tick; antes el limite de comandos dejaba la isla a medias); reinicio `/function dke:isl/reset` ($rs dke.isl, `isl/rs_col`, solo barrido). Mod BEI 3.1.2-dpb4: limpieza de pilares/torre respeta el jardin (`EndSpikeUtils.keepIsland`) y la explosion de los pilares no rompe bloques.
- v166 sin probar: isla solo con plantas de 1 bloque (`dke:isl_tall`), gallinas, 2o estanque (-30,-22) (`dke.isl.p1/p2`), `$init dke.isl` 3 + `isl/up166`; tag `minecraft:dragon_immune` (el dragon rompia el pasto); modo aventura `isl/adv` (tag `dke.adv`, desde `tick_1s`). Mod BEI 3.1.2-dpb3: pilares sin el anillo alto de ladrillo (copia en `kit/mod_bei_dpb/`, editor NBT `scratchpad/s/nbtrw.py`).
- v165 sin probar: proteccion de caida (`isl/fall_save`, `fall_tp`; `$fpo dke.isl` 1 = apagada, en `ender_dragon_death`; 0 en `p1s/begin`; chequeo en `gate/tick`). Mod BEI 3.1.2-dpb2 (sin probar): llegada al End en (180,56,0) con puente hasta x=116 (`DPBSpawn`, `EndPortalBlockMixin`), biome modifier sin endermans + tag de Mutant Monsters `without_mutant_enderman_spawns`. InControl movido a `mods/_old/`. No subir el mod a GitHub hasta que el usuario diga que esta terminado (LGPL: publicar el codigo cuando se reparta). Copia del fork (git) en `kit/mod_bei_dpb/` (el scratchpad se puede borrar).
- v164 sin probar (arreglo de v163: anillo con rotated, barrido sin marcador, `$init` 2, cull sin condicion de dragon). v163: ISLA JARDIN `dke:isl/*` (pasto/flores/glowstone por anillos + barrido, estanque `dke.isl.pd` en (26,18), arboles r78-122, animales `dke.isl.an`; `isl/sof` en `p1s/begin`, `isl/barren` en `chaos_begin`, `isl/green` 200t tras `ender_dragon_death`, `isl/cull` en `tick_1s`; primera vez `isl/init` desde `gate/tick` con `$init dke.isl`). Hacer antes `/end_island reset` con el mod nuevo; luego `/scoreboard players reset $init dke.isl` o `/function dke:isl/garden`.
- v162 sin probar en el juego: el ambiente del End (fuera de la pelea) es welcome (`dke:music.p1_pre`, `music/amb_*`, bucle `$pml1`); ascent borrado. Al empezar la pelea `p1s/begin` pasa `dke.ma` -> `dke.pmh` y `ambient_off` no corta welcome (`#keep`), que sigue hasta la oleada 1 (`rm_set` -> tema 1-3).
- Ver `SPEC_Prime_ataques_y_QTE.md`: ataques nuevos de Prime (Tiempo detenido, Parry, Punto débil, Eco, Mirada, Fractura, Intercambio) y la integración del mod QTE.
- El minijefe Chimera Blaze (`dke:cb/*`) está sin terminar: no tocarlo salvo que lo pidan.
- Ataques nuevos de Chaos Prison: quitados en v89 para rehacerlos.
- v100–v105: BLAST mejorado (terminado, estilo de referencia para el resto de Prime) (una figura por ronda: `lzr/f_tri_0..19`, `f_sq_0..19`, `f_hex_0..39`, `breath`, `collapse`, `fray`, `impact`; sonidos `dke:fx.blast.*` en `assets/dke/sounds/fx/blast/`, hechos con ffmpeg a partir de sonidos vanilla del índice 17 de Prism y del resourcepack).
- v161 sin probar en el juego: arreglo: `music/rm_go` ya no hace stopsound del tema que lanza (el tema 1-3 no sonaba).
- v160 sin probar en el juego (salvo el tema 1-3, que fallaba): musica nueva de Set of Fools (pistas en `EPB Resources/.../01_set_of_fools/welcome.ogg` y `raid/r13_theme|r46_intro|r45_theme|break|r67_theme|sof_outro.ogg`; eventos `dke:music.p1_pre` (= welcome), `sof_r13`, `sof_r46_intro`, `sof_r45`, `sof_brk`, `sof_r67`, `sof_outro`). Pistas `$rmw` 1 tema 1-3, 2 tema 4-5, 3 break, 4 finals; `music/rm_go {t,i}` (i=1 intro 4-6 160 ticks, `$pmn` 5 -> 6), `rm_keep {t}`; descansos solo tras 1, 2, 3 y 5 (4->5 y 6->7 sin descanso, `raid/cleared`); outro 942 ticks y silencio. Intro de la Chaos Prison: `p1s/to_s2` -> ojo golpeable (`eye_*`, shulker invisible `dke.p1eh` + interaccion `dke.p1ei`, advancement `dke:p1s_eye_hit`) -> `s3` 380 ticks: warden `dke.p1wd` (torre este `dke.ptw1`) y wither `dke.p1wt` (oeste `dke.ptw3`) (`mb_*`), extraccion (`ex_*`), espiral (`sp_*`, scores `dke.sxa`/`dke.sxh`), `to_s4` gateway. Perlas borradas. Validador simple en `scratchpad/s/val.py` (`an.py`/`val.py` ya no existen).
- v159 (reemplazado por v160): en cada descanso (tras oleadas 2-6) suena en bucle la intro de la oleada siguiente (`music/rm_rest`, `$pmn` 7, `$rmw`=$rw+1); al empezar la oleada `rm_set` corta directo a su tema ($pmn 6). `$pmn` 5 (intro al empezar) ya no se usa.
- v158 sin probar en el juego: intro de la oleada 3 en bucle en el descanso tras la oleada 2 (`music/rm_rest`, `$pmn` 7, `rm_len`); oleada 3 empieza con su tema ($pmn 6 directo en `rm_set`); oleadas 4-7 siguen con intro al empezar. Advancement `dke:raid_fb_hit` sin filtro de dano (cuerpo a cuerpo y distancia).
- v157 sin probar en el juego: descansos de la raid con shulker `dke.rfb` (como el del inicio; flechas por `dke:raid_fb_hit`, cuerpo a cuerpo por vida en `fb_tick` con jugador a <=7; `raid/fb_go`), sustituye a la bola de fuego de v155 (que fallaba); la 1a oleada empieza sola ($rt 100).
- v156 sin probar en el juego: `dke:force/wave_skip` (+ `ws_rest`, `ws_last`, `ws_crystals`).
- v155 sin probar en el juego: oleadas de Set of Fools: cola `storage dke:raid q` (`raid/put` encola, `q_tick` saca 1 cada 10 ticks a `put_now`, `$rq` pendientes); rayo + sonido `raid/sp_fx|sp_tick|sp_hit` (marcador `dke.rsb`); descanso `$rt -2` con bola de fuego (`raid/fb_*`, slime invisible `dke.rfb` + display `dke.rfbd`, advancement `dke:raid_fb_hit`); tras la oleada 7 cristales con glow y barra (`raid/victory`, `raid/tick`), marcadores de torre `dke.rpl`; `p1s/to_s2` outro + perlas (`p1s/pl_*`, `dke.rpe`); `to_s4` explotan y portal `dke.p1gw`; etapa `$p1s 4` (`p1s/s4`, `gw_fx`, `dsc_start`, `dsc_end`; tag `dke.p1dsc` excluido en `phase_pin`). Torres de Set of Fools `$tcv` 340.
- v154 sin probar en el juego: musica nueva de la raid de Set of Fools: `p1_pre` solo oleadas 1-2; oleadas 3-7 intro + tema en bucle (`music/rm_set` desde `raid/next`, `$pmn` 5 intro / 6 tema, oleada en `$rmw`, duraciones `$pmiN`/`$pmtN`), outro `rm_set9` al ganar; parar con `music/rm_stop`. Borrados `rf_*`, `rm_set5/7` y los clips `rf_N`. El fade `pf_*` de `p1_pre` queda sin uso. Mas adelante el usuario pedira cambios grandes en Set of Fools (agilizar descansos/intros).
- v153 probado y bien en el juego: hacha clavada con el giro del lanzamiento; el hacha clavada esta en C (translation en el modelo).
- v152 probado y bien en el juego: ENDER BLADE: espadas que crecen girando (`ebl/sg_*`, tambien el tajo sorpresa `x_sgt`) y hacha lanzada por el dragon en arco (`ebl/axe_a`, `axe_t`, `ath_one`).
- v151 probado y bien en el juego: castigo del hacha: 4 s desde el clic para sacarla (`dke.ebqw`, `ebl/q_wtime`); si no, `ebl/q_pen` (tajo imbloqueable 15 + empujon, solo a quien hizo clic).
- v150 probado y bien en el juego: texto "CLICK DERECHO!" sobre el hacha clavada (`dke.ebq.txt`) e inicio del QTE con clic derecho (`dke.ebq.int`, `ebl/q_click`, `q_rm`).
- v149 probado y bien en el juego: glow del hacha clavada cada 4 ticks.
- v148 probado y bien en el juego: QTE de ENDER BLADE rehecho: sin QTE en el ataque; hacha clavada `dke.ebq` (glow negro/rojo, `ebl/q_axe`) -> acercarse -> mash W 3 s (`dke_ebl_w`, reintento `q_w_retry`) con inmunidad (resistencia 5, `q_done` la quita) -> hacha voladora con tajo sorpresa (`x_sq` tick 8, `x_slash` tick 18; fallo `x_cut`: dano 15 + cargas de viento, `dke.ebx.nt`) -> lanzar (`x_q`). Enlace jugador-hacha `dke.ebqi`; jugador `dke.ebq.p` / `dke.ebq.b`.
- v147 sin probar en el juego: volcan de particulas en el impacto del hacha de ENDER BLADE (`ebl/vol`, $t 160..180; particulas `item` con count 0 = velocidad exacta y gravedad).
- v146 sin probar en el juego: espada bloqueada expulsada girando y clavada (`ebl/sb_fly`, `sb_land`, `sb_stuck`).
- v145 sin probar en el juego: ENDER BLADE: espada bloqueada animada (`ebl/blk_l|r`, `sb_one`; marcadores `dke.ebl.m1..m3` sin tajo), hacha de canto (right_rotation 90 en Y) y lanzada a 6 bloques/tick (`ebl/x_step`, 3 tramos).
- v143 (+ arreglo v144 `observation`) probado: el QTE funciona: ENDER BLADE con QTE (`observation "mouse.left"` 0,5 s; v144: `reaction_choice` exige 2 teclas, `exclusive_input` false = se puede mover): espadas en $t 49/69/89 (tags `dke.ebl.b1..b3`, cuenta `dke.eblq`), hacha en 149 si 3 bloqueos (`dke.ebl.cb` en el marcador) -> hacha voladora `dke.ebx` (`ebl/x_*`: sube/cae, QTE de lanzar en su tick 26, 40 HP con `x_dmg`; fallo = se clava sin dano). QTE del mod `dke_ebl_s/_a/_t` creados en `ebl/start` (`qte/ebl_setup`). Interruptor `$qte dke.compat`.
- v142 sin probar en el juego: QTE espada: las partes de W reintentan solas al agotar el tiempo (`qte/sword_w_retry {p:3|4}`, `qss` 3/4 en `stage_tick`); solo falla el clic. El mod ata pulsaciones a duracion (max(5, s*4)), por eso no se puede quitar el tiempo de verdad.
- v141 sin probar en el juego: QTE espada: mash con W y tecla suelta `mouse.left,mouse.right` (solo `qte/setup`).
- v140 sin probar en el juego: QTE de la espada en cadena: `dke_sword_a` (mash E 1,5 s) -> pausa 6 ticks + brillo (`sword_glow`) -> `dke_sword_k` (`reaction_choice` W/A/S/D/espacio, 1 s) -> `dke_sword_b` (mash E 1,5 s). Estado por jugador `dke.qss` (parte) y `dke.qst` (espera, `qte/stage_tick`). **Regla:** no anadir tiempo de mash salvo que se pida.
- v139 probado y bien en el juego: PRUEBA QTE `dke:qte/test_sword` (espada cae y se clava; clic derecho -> mash E 12 en 3 s; `qte/setup`, `qte/play` son macros para que cargue sin el mod; tick desde `gate/tick`). Mod: resultado se ejecuta con origen del servidor + entidad jugador en el Overworld (usar `execute at @s`); TIMEOUT ejecuta el comando de fallo; mash pide max(5, s*4) pulsaciones.
- v138 sin probar en el juego: ender_attacks juntado en dke, encendido al entrar al End + modo reposo, limit=1, tag `dke:unstable` arreglado, `$usdr`.
- v137 sin probar en el juego: SOUL DRILL: arreglo de carga de `sd/orb_fly` (v136 no aparecia).
- v136 sin probar en el juego: SOUL DRILL: esfera + formacion, se hunde hasta desaparecer, glow solo en la punta.
- v135 sin probar en el juego: SOUL DRILL visual completo (calor, espiral, anillo, chispa, pulso, final, sonidos `fx.sd.*`).
- v134 sin probar en el juego: SOUL DRILL: mitad de grietas, largo = jugador + 15.
- v133 sin probar en el juego: SOUL DRILL x2 a 75 grados con propulsor; grietas rectas, rapidas, alcance 40.
- v132 sin probar en el juego: NUEVO SOUL DRILL (`sd/*`, id 31); `sd/stop` listo para el futuro QTE.
- v131 sin probar en el juego: Minas con fuego circular (`cr/mn_fire_c`); FURIOUS BLAST 12x12 con grieta de magic fire.
- v130 sin probar en el juego: FURIOUS BLAST: suelo agrietado 8x8 (`fbl/sh_*`) y minas x3 en la ultima explosion.
- v129 sin probar en el juego: NUEVO FURIOUS BLAST (`fbl/*`, id 30): suelo de obsidiana que quema, grietas moradas y minas de Mines Blaze.
- v128 sin probar en el juego: UGLY IMPACT: onda de 20 fotogramas hasta radio 10 (`ui/wf_*`) y dano de las espadas durante todo el giro.
- v127 sin probar en el juego: UGLY IMPACT: X 50% mas grande y onda expansiva rosa (`ui/wave`).
- v126 sin probar en el juego: UGLY IMPACT mejorado (espadas girando con estela rosa, metralla sin dano, grieta en el aire: `ui/sw_tick`, `minis`, `rift*`).
- v125 sin probar en el juego: nombre Dragon Prime Battle + EPB Resources; arreglos v116 juntados (barras, balas de shulker rectas, musica).
- v124 sin probar en el juego: arreglo de carga de funciones y modo test en Set of Fools / Chaos Prison / Prime.
- v123 sin probar en el juego: modo test ampliado (lanzadores propios, Crystal Raid con `$crf`, `$p2off`).
- v122 sin probar en el juego: GOLDEN SPEAR (`gsp/fall_fx`), DEATHSTRIKE (`ds/ash*`, `bm_sp`), FURIOUS DIVE (`p2/fd_fx`, `fd_boom_fx`), HYPERCHARGE (`hc/aura`, `bar_*`, `go_fx`).
- v121 sin probar en el juego: `fi/fx`, `boom_fx`; BILINEAR/TRILINEAR (`dke:grd/*`); OMNI-TRIDENT (`omt/crown_*`, `fly`, `stick`).
- v120 sin probar en el juego: `vfx/lng`; SHOCKTRAIN (`sk/ray_fx`, `beam_fx`, `charge`), UGLY IMPACT (`ui/close`, `xfx`), METEOR BURST (`mb/*`), RAIN AMETHYST (`ra/trail`, `land`).
- v119 sin probar en el juego: TOWERTRIDENT (`tt/pre_fx`, `pulse`, `stick_fx`), GHASTMINE (`gm/fx`, `zone`), FURIOUS SHOT (`fs/shot_fx`), SNIPER TOWER (`stw/fx`, `cnt_*`).
- v118 sin probar en el juego: libreria `dke:vfx/*`; TRIPLE/SUPER DIVE (`dvx/ghost`, `ring_seld`, `sdv/mv_fx`); ABYSSAL CHARGES id 10 (`p2/chg_*`).
- v116 sin probar en el juego: EVOLVED VORTEX visual (`ev/vfx`, `hx_*`, `mc_*`, `cl_*`, `path`, `*_fx`).
- v115 sin probar en el juego: REAPER mejorado (`rpr/mark_fx`, `scy_*`, `charge`, `ray_fx`, `trail`, `reap`; sonidos `dke:fx.rpr.*`).
- v113 sin probar en el juego: GRAVITY-SHOCK mejorado (`gsh/fx_impact`, `lift_fx`, `rock*`, `eye_*`; sonidos `dke:fx.gs.*`).
- v108 sin probar en el juego: DIVE COMBO mejorado (`dke:dvx/*`, sonidos `dke:fx.dive.*`; bloques de end stone que ponen magic fire).
- v106 sin probar en el juego: ENDER BLADE mejorado (`ebl/ring_*`, `tr_*`, `axe_chg`, `slam_fx`; sonidos `dke:fx.ebl.*` en `assets/dke/sounds/fx/ebl/`).
- v99 sin probar en el juego: mejora visual/sonora de Chaos Prison (`dke:fx/cp/*`, solo vanilla; Prime irá por partes con sonidos custom). Respaldo v98 en `~/Desktop/DKE_respaldo_v98`.
- v97 sin probar en el juego: t31 CRISTAL LASER.
- v91 sin probar en el juego: RAIN AMETHYST.
- v89 sin probar en el juego: METEOR BURST, flechas de t20, explosión de calaveras, nombre en Set of Fools y música al saltar el diálogo.
