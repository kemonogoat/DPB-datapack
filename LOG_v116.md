# LOG de cambios: DragonPrimeBattle Resources (resourcepack unificado) + datapack v116

Este archivo explica **cómo cambiaron todas las rutas, archivos y variables** al unificar los 3 resourcepacks DKE v359 en uno solo y optimizar el datapack. Sirve para juntar esta versión con otra (más vieja o más nueva) sin que falten archivos.

## 0. Regla de oro (lo más importante)

- **Las IDs de sonido NO cambiaron.** `dke:music.p1_pre`, `dke:cr.warning`, `dke:fx.rpr.beam`, etc. siguen igual. Cualquier datapack (viejo o nuevo) que haga `playsound dke:...` o `stopsound ... dke:...` funciona sin tocarlo.
- Lo que cambió son las **rutas de los archivos** `.ogg`, `.png` y `.json` dentro del pack, y el `sounds.json` que apunta a ellas.
- **Los `custom_model_data` NO cambiaron** (4210019, 4210060, 4220001...). Solo se movieron los modelos/texturas a los que apuntan.
- Las rutas fijas de vanilla/OptiFine (`assets/minecraft/...`) **no se movieron** (el juego las busca en ese sitio exacto).

## 1. Cómo reaplicar esto a otra versión

1. Si la otra versión trae resourcepacks DKE con la estructura VIEJA (3 packs `DKE_resourcepack_*`): ejecuta el script, que aplica las mismas reglas y avisa de lo que no reconoce:
   ```
   cd ~/alined-ender-dragon
   python3 -I tools/build_resourcepack.py resourcepack resourcepack_path_map.json pack1.zip pack2.zip pack3.zip
   python3 -I tools/make_log.py resourcepack_path_map.json ~/Downloads/LOG.md
   ```
   Lo que no encaje en ninguna regla se copia a su ruta original y sale en `sin_regla` del mapa JSON (nunca se pierde).
2. Si la otra versión trae un **`sounds.json` nuevo** (eventos añadidos): copia sus entradas al `assets/dke/sounds.json` de este pack y cambia cada `"name"` usando las tablas de abajo (regla general: `dke:music/<viejo>` → la ruta de la sección 3; `dke:attacks/...`, `dke:fx/...`, `dke:omt/...`, `dke:soul/...` → anteponer `sfx/`).
3. Si la otra versión trae **modelos/texturas** en `dke_ebl`, `dke_rayo`, `dke_wings` o `ender_attacks`: van a `assets/dke/.../item/<grupo>/` según la sección 5, y hay que cambiar las rutas dentro de sus `.json` (`textures`, `parent`) y en los `overrides` de `assets/minecraft/models/item/*.json`.
4. Si la otra versión trae un **datapack**: mira la sección 7 (cambios del datapack v116) para reaplicar los arreglos encima.

El mapa completo en formato máquina está en `resourcepack_path_map.json` (junto a este log y en el repo).

## 2. Packs

- Pack nuevo: **DragonPrimeBattle Resources** (`pack_format` 34, 1.21-1.21.1). Zip: `resourcepacks/DragonPrimeBattle Resources.zip`.
- Sustituye y elimina a:
  - `DKE_resourcepack_efectos_modelos_v359.zip`
  - `DKE_resourcepack_musica_SetOfFools_ChaosPrison_v359.zip`
  - `DKE_resourcepack_musica_EnderDragonPrime_v359.zip`
- Total de archivos en el pack nuevo: 488. Eventos de sonido: 367.
- Copia de seguridad de los 3 originales: `~/alined-ender-dragon/backup/resourcepacks_v359_originales/`.

## 3. Música: rutas agrupadas por fase

Regla: todo lo de `assets/dke/sounds/music/` se reparte en carpetas numeradas por el orden de la pelea. Los clips de fade-out (`pf_N`, `rf_N`, `ff_N`) son tramos de 2 s del tema con fade de 3 s: van en `fade_out/` con el número con ceros (`_07`, `_007`).

### Antes de la pelea (ambiente del End)  (`assets/dke/sounds/music/00_antes_de_la_pelea/`)

| Evento (NO cambia) | Archivo viejo | Archivo nuevo | Qué es |
|---|---|---|---|
| `dke:music.ascent` | `music/ascent.ogg` | `music/00_antes_de_la_pelea/ascent_loop.ogg` | Ambiente del End antes de la pelea (bucle 909 t) |
| `dke:music.ascent_in` | `music/ascent_in.ogg` | `music/00_antes_de_la_pelea/ascent_fade_in.ogg` | Ambiente con fade-in (vuelve tras el final) |

### Fase 0 - Set of Fools: RAID  (`assets/dke/sounds/music/01_set_of_fools/raid/`)

| Evento (NO cambia) | Archivo viejo | Archivo nuevo | Qué es |
|---|---|---|---|
| `dke:music.raid_end` | `music/raid_end.ogg` | `music/01_set_of_fools/raid/raid_outro.ogg` | Raid: final (280 t) |
| `dke:music.raid_intro` | `music/raid_intro.ogg` | `music/01_set_of_fools/raid/raid_intro.ogg` | Raid: intro de oleadas 4 y 6 (160 t) |
| `dke:music.raid_theme_45` | `music/raid_theme_45.ogg` | `music/01_set_of_fools/raid/raid_theme_waves_4_5.ogg` | Raid: tema oleadas 4-5 (4480 t) |
| `dke:music.raid_theme_final` | `music/raid_theme_final.ogg` | `music/01_set_of_fools/raid/raid_theme_waves_6_7.ogg` | Raid: tema final oleadas 6-7 (5120 t) |

**Fade-out (112 clips, N = 0..111)**: `dke:music.rf_N` · `music/rf_N.ogg` → `music/01_set_of_fools/raid/fade_out/raid_theme_fade_NN.ogg` (N con ceros a la izquierda).

<details><summary>Lista completa de clips</summary>

| Viejo | Nuevo |
|---|---|
| `music/rf_0.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_000.ogg` |
| `music/rf_1.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_001.ogg` |
| `music/rf_2.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_002.ogg` |
| `music/rf_3.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_003.ogg` |
| `music/rf_4.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_004.ogg` |
| `music/rf_5.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_005.ogg` |
| `music/rf_6.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_006.ogg` |
| `music/rf_7.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_007.ogg` |
| `music/rf_8.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_008.ogg` |
| `music/rf_9.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_009.ogg` |
| `music/rf_10.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_010.ogg` |
| `music/rf_11.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_011.ogg` |
| `music/rf_12.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_012.ogg` |
| `music/rf_13.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_013.ogg` |
| `music/rf_14.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_014.ogg` |
| `music/rf_15.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_015.ogg` |
| `music/rf_16.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_016.ogg` |
| `music/rf_17.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_017.ogg` |
| `music/rf_18.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_018.ogg` |
| `music/rf_19.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_019.ogg` |
| `music/rf_20.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_020.ogg` |
| `music/rf_21.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_021.ogg` |
| `music/rf_22.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_022.ogg` |
| `music/rf_23.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_023.ogg` |
| `music/rf_24.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_024.ogg` |
| `music/rf_25.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_025.ogg` |
| `music/rf_26.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_026.ogg` |
| `music/rf_27.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_027.ogg` |
| `music/rf_28.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_028.ogg` |
| `music/rf_29.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_029.ogg` |
| `music/rf_30.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_030.ogg` |
| `music/rf_31.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_031.ogg` |
| `music/rf_32.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_032.ogg` |
| `music/rf_33.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_033.ogg` |
| `music/rf_34.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_034.ogg` |
| `music/rf_35.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_035.ogg` |
| `music/rf_36.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_036.ogg` |
| `music/rf_37.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_037.ogg` |
| `music/rf_38.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_038.ogg` |
| `music/rf_39.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_039.ogg` |
| `music/rf_40.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_040.ogg` |
| `music/rf_41.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_041.ogg` |
| `music/rf_42.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_042.ogg` |
| `music/rf_43.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_043.ogg` |
| `music/rf_44.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_044.ogg` |
| `music/rf_45.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_045.ogg` |
| `music/rf_46.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_046.ogg` |
| `music/rf_47.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_047.ogg` |
| `music/rf_48.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_048.ogg` |
| `music/rf_49.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_049.ogg` |
| `music/rf_50.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_050.ogg` |
| `music/rf_51.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_051.ogg` |
| `music/rf_52.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_052.ogg` |
| `music/rf_53.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_053.ogg` |
| `music/rf_54.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_054.ogg` |
| `music/rf_55.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_055.ogg` |
| `music/rf_56.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_056.ogg` |
| `music/rf_57.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_057.ogg` |
| `music/rf_58.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_058.ogg` |
| `music/rf_59.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_059.ogg` |
| `music/rf_60.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_060.ogg` |
| `music/rf_61.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_061.ogg` |
| `music/rf_62.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_062.ogg` |
| `music/rf_63.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_063.ogg` |
| `music/rf_64.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_064.ogg` |
| `music/rf_65.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_065.ogg` |
| `music/rf_66.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_066.ogg` |
| `music/rf_67.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_067.ogg` |
| `music/rf_68.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_068.ogg` |
| `music/rf_69.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_069.ogg` |
| `music/rf_70.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_070.ogg` |
| `music/rf_71.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_071.ogg` |
| `music/rf_72.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_072.ogg` |
| `music/rf_73.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_073.ogg` |
| `music/rf_74.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_074.ogg` |
| `music/rf_75.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_075.ogg` |
| `music/rf_76.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_076.ogg` |
| `music/rf_77.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_077.ogg` |
| `music/rf_78.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_078.ogg` |
| `music/rf_79.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_079.ogg` |
| `music/rf_80.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_080.ogg` |
| `music/rf_81.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_081.ogg` |
| `music/rf_82.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_082.ogg` |
| `music/rf_83.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_083.ogg` |
| `music/rf_84.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_084.ogg` |
| `music/rf_85.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_085.ogg` |
| `music/rf_86.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_086.ogg` |
| `music/rf_87.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_087.ogg` |
| `music/rf_88.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_088.ogg` |
| `music/rf_89.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_089.ogg` |
| `music/rf_90.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_090.ogg` |
| `music/rf_91.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_091.ogg` |
| `music/rf_92.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_092.ogg` |
| `music/rf_93.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_093.ogg` |
| `music/rf_94.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_094.ogg` |
| `music/rf_95.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_095.ogg` |
| `music/rf_96.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_096.ogg` |
| `music/rf_97.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_097.ogg` |
| `music/rf_98.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_098.ogg` |
| `music/rf_99.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_099.ogg` |
| `music/rf_100.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_100.ogg` |
| `music/rf_101.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_101.ogg` |
| `music/rf_102.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_102.ogg` |
| `music/rf_103.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_103.ogg` |
| `music/rf_104.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_104.ogg` |
| `music/rf_105.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_105.ogg` |
| `music/rf_106.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_106.ogg` |
| `music/rf_107.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_107.ogg` |
| `music/rf_108.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_108.ogg` |
| `music/rf_109.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_109.ogg` |
| `music/rf_110.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_110.ogg` |
| `music/rf_111.ogg` | `music/01_set_of_fools/raid/fade_out/raid_theme_fade_111.ogg` |

</details>

### Fase 0 - Set of Fools  (`assets/dke/sounds/music/01_set_of_fools/`)

| Evento (NO cambia) | Archivo viejo | Archivo nuevo | Qué es |
|---|---|---|---|
| `dke:music.p1_pre` | `music/p1_pre.ogg` | `music/01_set_of_fools/sof_theme_loop.ogg` | Fase 0 Set of Fools: tema en bucle (2585 t) |

**Fade-out (65 clips, N = 0..64)**: `dke:music.pf_N` · `music/pf_N.ogg` → `music/01_set_of_fools/fade_out/sof_theme_fade_NN.ogg` (N con ceros a la izquierda).

<details><summary>Lista completa de clips</summary>

| Viejo | Nuevo |
|---|---|
| `music/pf_0.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_00.ogg` |
| `music/pf_1.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_01.ogg` |
| `music/pf_2.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_02.ogg` |
| `music/pf_3.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_03.ogg` |
| `music/pf_4.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_04.ogg` |
| `music/pf_5.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_05.ogg` |
| `music/pf_6.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_06.ogg` |
| `music/pf_7.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_07.ogg` |
| `music/pf_8.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_08.ogg` |
| `music/pf_9.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_09.ogg` |
| `music/pf_10.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_10.ogg` |
| `music/pf_11.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_11.ogg` |
| `music/pf_12.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_12.ogg` |
| `music/pf_13.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_13.ogg` |
| `music/pf_14.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_14.ogg` |
| `music/pf_15.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_15.ogg` |
| `music/pf_16.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_16.ogg` |
| `music/pf_17.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_17.ogg` |
| `music/pf_18.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_18.ogg` |
| `music/pf_19.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_19.ogg` |
| `music/pf_20.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_20.ogg` |
| `music/pf_21.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_21.ogg` |
| `music/pf_22.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_22.ogg` |
| `music/pf_23.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_23.ogg` |
| `music/pf_24.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_24.ogg` |
| `music/pf_25.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_25.ogg` |
| `music/pf_26.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_26.ogg` |
| `music/pf_27.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_27.ogg` |
| `music/pf_28.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_28.ogg` |
| `music/pf_29.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_29.ogg` |
| `music/pf_30.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_30.ogg` |
| `music/pf_31.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_31.ogg` |
| `music/pf_32.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_32.ogg` |
| `music/pf_33.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_33.ogg` |
| `music/pf_34.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_34.ogg` |
| `music/pf_35.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_35.ogg` |
| `music/pf_36.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_36.ogg` |
| `music/pf_37.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_37.ogg` |
| `music/pf_38.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_38.ogg` |
| `music/pf_39.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_39.ogg` |
| `music/pf_40.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_40.ogg` |
| `music/pf_41.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_41.ogg` |
| `music/pf_42.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_42.ogg` |
| `music/pf_43.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_43.ogg` |
| `music/pf_44.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_44.ogg` |
| `music/pf_45.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_45.ogg` |
| `music/pf_46.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_46.ogg` |
| `music/pf_47.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_47.ogg` |
| `music/pf_48.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_48.ogg` |
| `music/pf_49.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_49.ogg` |
| `music/pf_50.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_50.ogg` |
| `music/pf_51.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_51.ogg` |
| `music/pf_52.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_52.ogg` |
| `music/pf_53.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_53.ogg` |
| `music/pf_54.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_54.ogg` |
| `music/pf_55.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_55.ogg` |
| `music/pf_56.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_56.ogg` |
| `music/pf_57.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_57.ogg` |
| `music/pf_58.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_58.ogg` |
| `music/pf_59.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_59.ogg` |
| `music/pf_60.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_60.ogg` |
| `music/pf_61.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_61.ogg` |
| `music/pf_62.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_62.ogg` |
| `music/pf_63.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_63.ogg` |
| `music/pf_64.ogg` | `music/01_set_of_fools/fade_out/sof_theme_fade_64.ogg` |

</details>

### Fase 1 - Chaos Prison  (`assets/dke/sounds/music/02_chaos_prison/`)

| Evento (NO cambia) | Archivo viejo | Archivo nuevo | Qué es |
|---|---|---|---|
| `dke:music.chaos_prison` | `music/chaos_prison.ogg` | `music/02_chaos_prison/cp_theme_loop.ogg` | Fase 1: tema en bucle (2742 t) |
| `dke:music.cp_break` | `music/cp_break.ogg` | `music/02_chaos_prison/cp_break_loop.ogg` | Fase 1: dragon libre, bucle (3481 t) |
| `dke:music.cp_break_intro` | `music/cp_break_intro.ogg` | `music/02_chaos_prison/cp_break_intro.ogg` | Fase 1: intro al liberarse el dragon (71 t) |
| `dke:music.cp_intro` | `music/cp_intro.ogg` | `music/02_chaos_prison/cp_sting.ogg` | Fase 1 Chaos Prison: golpe de entrada (1,09 s) |

### Interludio (dialogo entre fase 1 y Prime)  (`assets/dke/sounds/music/03_interludio/`)

| Evento (NO cambia) | Archivo viejo | Archivo nuevo | Qué es |
|---|---|---|---|
| `dke:music.inter` | `music/inter.ogg` | `music/03_interludio/intermission.ogg` | Interludio tras la fase 1 (1727 t) |

### Fase 2/3 - Ender Dragon Prime / The Final Roar  (`assets/dke/sounds/music/04_ender_dragon_prime/`)

| Evento (NO cambia) | Archivo viejo | Archivo nuevo | Qué es |
|---|---|---|---|
| `dke:music.trial_intro` | `music/final_intro.ogg` | `music/04_ender_dragon_prime/prime_intro.ogg` | Fase 2/3 Prime: intro del dialogo (427 t) |
| `dke:music.trial_fase` | `music/final_loop.ogg` | `music/04_ender_dragon_prime/prime_theme_loop.ogg` | Prime / The Final Roar: tema en bucle (4053 t) |

**Fade-out (102 clips, N = 0..101)**: `dke:music.ff_N` · `music/ff_N.ogg` → `music/04_ender_dragon_prime/fade_out/prime_theme_fade_NN.ogg` (N con ceros a la izquierda).

<details><summary>Lista completa de clips</summary>

| Viejo | Nuevo |
|---|---|
| `music/ff_0.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_000.ogg` |
| `music/ff_1.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_001.ogg` |
| `music/ff_2.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_002.ogg` |
| `music/ff_3.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_003.ogg` |
| `music/ff_4.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_004.ogg` |
| `music/ff_5.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_005.ogg` |
| `music/ff_6.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_006.ogg` |
| `music/ff_7.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_007.ogg` |
| `music/ff_8.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_008.ogg` |
| `music/ff_9.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_009.ogg` |
| `music/ff_10.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_010.ogg` |
| `music/ff_11.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_011.ogg` |
| `music/ff_12.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_012.ogg` |
| `music/ff_13.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_013.ogg` |
| `music/ff_14.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_014.ogg` |
| `music/ff_15.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_015.ogg` |
| `music/ff_16.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_016.ogg` |
| `music/ff_17.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_017.ogg` |
| `music/ff_18.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_018.ogg` |
| `music/ff_19.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_019.ogg` |
| `music/ff_20.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_020.ogg` |
| `music/ff_21.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_021.ogg` |
| `music/ff_22.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_022.ogg` |
| `music/ff_23.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_023.ogg` |
| `music/ff_24.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_024.ogg` |
| `music/ff_25.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_025.ogg` |
| `music/ff_26.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_026.ogg` |
| `music/ff_27.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_027.ogg` |
| `music/ff_28.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_028.ogg` |
| `music/ff_29.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_029.ogg` |
| `music/ff_30.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_030.ogg` |
| `music/ff_31.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_031.ogg` |
| `music/ff_32.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_032.ogg` |
| `music/ff_33.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_033.ogg` |
| `music/ff_34.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_034.ogg` |
| `music/ff_35.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_035.ogg` |
| `music/ff_36.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_036.ogg` |
| `music/ff_37.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_037.ogg` |
| `music/ff_38.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_038.ogg` |
| `music/ff_39.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_039.ogg` |
| `music/ff_40.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_040.ogg` |
| `music/ff_41.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_041.ogg` |
| `music/ff_42.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_042.ogg` |
| `music/ff_43.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_043.ogg` |
| `music/ff_44.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_044.ogg` |
| `music/ff_45.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_045.ogg` |
| `music/ff_46.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_046.ogg` |
| `music/ff_47.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_047.ogg` |
| `music/ff_48.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_048.ogg` |
| `music/ff_49.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_049.ogg` |
| `music/ff_50.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_050.ogg` |
| `music/ff_51.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_051.ogg` |
| `music/ff_52.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_052.ogg` |
| `music/ff_53.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_053.ogg` |
| `music/ff_54.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_054.ogg` |
| `music/ff_55.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_055.ogg` |
| `music/ff_56.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_056.ogg` |
| `music/ff_57.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_057.ogg` |
| `music/ff_58.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_058.ogg` |
| `music/ff_59.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_059.ogg` |
| `music/ff_60.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_060.ogg` |
| `music/ff_61.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_061.ogg` |
| `music/ff_62.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_062.ogg` |
| `music/ff_63.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_063.ogg` |
| `music/ff_64.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_064.ogg` |
| `music/ff_65.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_065.ogg` |
| `music/ff_66.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_066.ogg` |
| `music/ff_67.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_067.ogg` |
| `music/ff_68.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_068.ogg` |
| `music/ff_69.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_069.ogg` |
| `music/ff_70.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_070.ogg` |
| `music/ff_71.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_071.ogg` |
| `music/ff_72.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_072.ogg` |
| `music/ff_73.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_073.ogg` |
| `music/ff_74.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_074.ogg` |
| `music/ff_75.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_075.ogg` |
| `music/ff_76.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_076.ogg` |
| `music/ff_77.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_077.ogg` |
| `music/ff_78.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_078.ogg` |
| `music/ff_79.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_079.ogg` |
| `music/ff_80.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_080.ogg` |
| `music/ff_81.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_081.ogg` |
| `music/ff_82.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_082.ogg` |
| `music/ff_83.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_083.ogg` |
| `music/ff_84.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_084.ogg` |
| `music/ff_85.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_085.ogg` |
| `music/ff_86.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_086.ogg` |
| `music/ff_87.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_087.ogg` |
| `music/ff_88.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_088.ogg` |
| `music/ff_89.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_089.ogg` |
| `music/ff_90.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_090.ogg` |
| `music/ff_91.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_091.ogg` |
| `music/ff_92.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_092.ogg` |
| `music/ff_93.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_093.ogg` |
| `music/ff_94.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_094.ogg` |
| `music/ff_95.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_095.ogg` |
| `music/ff_96.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_096.ogg` |
| `music/ff_97.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_097.ogg` |
| `music/ff_98.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_098.ogg` |
| `music/ff_99.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_099.ogg` |
| `music/ff_100.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_100.ogg` |
| `music/ff_101.ogg` | `music/04_ender_dragon_prime/fade_out/prime_theme_fade_101.ogg` |

</details>

### Chimera Blaze (dentro de Prime)  (`assets/dke/sounds/music/05_chimera_blaze/`)

| Evento (NO cambia) | Archivo viejo | Archivo nuevo | Qué es |
|---|---|---|---|
| `dke:music.cb_intro` | `music/cb_intro.ogg` | `music/05_chimera_blaze/cb_intro.ogg` | Chimera Blaze: intro (21,3 s) |
| `dke:music.cb_theme` | `music/cb_theme.ogg` | `music/05_chimera_blaze/cb_theme_loop.ogg` | Chimera Blaze: tema (2482 t) |

## 4. Efectos de sonido

Regla única: se antepone `sfx/`. Ej: `dke:attacks/crystal_raid/warning` → `dke:sfx/attacks/crystal_raid/warning`. Nombres de archivo sin cambios.

| Evento(s) | Archivo viejo | Archivo nuevo |
|---|---|---|
| `dke:blast.charge` | `attacks/blast/charge_5s.ogg` | `sfx/attacks/blast/charge_5s.ogg` |
| `dke:blast.explosion` | `attacks/blast/explosion_3_2s.ogg` | `sfx/attacks/blast/explosion_3_2s.ogg` |
| `dke:cr.blast_charging` | `attacks/crystal_raid/blast_charging.ogg` | `sfx/attacks/crystal_raid/blast_charging.ogg` |
| `dke:cr.blast_shot_1` | `attacks/crystal_raid/blast_shot_1.ogg` | `sfx/attacks/crystal_raid/blast_shot_1.ogg` |
| `dke:cr.blast_shot_2` | `attacks/crystal_raid/blast_shot_2.ogg` | `sfx/attacks/crystal_raid/blast_shot_2.ogg` |
| `dke:cr.blast_shot_3` | `attacks/crystal_raid/blast_shot_3.ogg` | `sfx/attacks/crystal_raid/blast_shot_3.ogg` |
| `dke:cr.blast_shot_4` | `attacks/crystal_raid/blast_shot_4.ogg` | `sfx/attacks/crystal_raid/blast_shot_4.ogg` |
| `dke:cr.fire_crystal_charging` | `attacks/crystal_raid/fire_crystal_charging.ogg` | `sfx/attacks/crystal_raid/fire_crystal_charging.ogg` |
| `dke:cr.fire_crystal_last_shot` | `attacks/crystal_raid/fire_crystal_last_shot.ogg` | `sfx/attacks/crystal_raid/fire_crystal_last_shot.ogg` |
| `dke:cr.fire_crystal_shot` | `attacks/crystal_raid/fire_crystal_shot.ogg` | `sfx/attacks/crystal_raid/fire_crystal_shot.ogg` |
| `dke:cr.ice_crystal_charging` | `attacks/crystal_raid/ice_crystal_charging.ogg` | `sfx/attacks/crystal_raid/ice_crystal_charging.ogg` |
| `dke:cr.ice_crystal_shot` | `attacks/crystal_raid/ice_crystal_shot.ogg` | `sfx/attacks/crystal_raid/ice_crystal_shot.ogg` |
| `dke:cr.sonic_charging` | `attacks/crystal_raid/sonic_charging.ogg` | `sfx/attacks/crystal_raid/sonic_charging.ogg` |
| `dke:cr.sonic_impact_1` | `attacks/crystal_raid/sonic_impact_1.ogg` | `sfx/attacks/crystal_raid/sonic_impact_1.ogg` |
| `dke:cr.sonic_impact_2` | `attacks/crystal_raid/sonic_impact_2.ogg` | `sfx/attacks/crystal_raid/sonic_impact_2.ogg` |
| `dke:cr.sonic_impact_3` | `attacks/crystal_raid/sonic_impact_3.ogg` | `sfx/attacks/crystal_raid/sonic_impact_3.ogg` |
| `dke:cr.sonic_shot_1` | `attacks/crystal_raid/sonic_shot_1.ogg` | `sfx/attacks/crystal_raid/sonic_shot_1.ogg` |
| `dke:cr.sonic_shot_2` | `attacks/crystal_raid/sonic_shot_2.ogg` | `sfx/attacks/crystal_raid/sonic_shot_2.ogg` |
| `dke:cr.sonic_shot_final` | `attacks/crystal_raid/sonic_shot_final.ogg` | `sfx/attacks/crystal_raid/sonic_shot_final.ogg` |
| `dke:deathstrike.charge` | `attacks/deathstrike/charge_1s.ogg` | `sfx/attacks/deathstrike/charge_1s.ogg` |
| `dke:deathstrike.laser` | `attacks/deathstrike/laser_7s_fadeout.ogg` | `sfx/attacks/deathstrike/laser_7s_fadeout.ogg` |
| `dke:dodge` | `attacks/dodge/dodge.ogg` | `sfx/attacks/dodge/dodge.ogg` |
| `dke:ebl.axe_impact` | `attacks/ender_blade/axe_impact.ogg` | `sfx/attacks/ender_blade/axe_impact.ogg` |
| `dke:ebl.sword1` | `attacks/ender_blade/sword1.ogg` | `sfx/attacks/ender_blade/sword1.ogg` |
| `dke:ebl.sword2` | `attacks/ender_blade/sword2.ogg` | `sfx/attacks/ender_blade/sword2.ogg` |
| `dke:ebl.sword3` | `attacks/ender_blade/sword3.ogg` | `sfx/attacks/ender_blade/sword3.ogg` |
| `dke:ender_fission.charge` | `attacks/ender_fission/charge.ogg` | `sfx/attacks/ender_fission/charge.ogg` |
| `dke:ender_fission.charge_rev` | `attacks/ender_fission/charge_rev.ogg` | `sfx/attacks/ender_fission/charge_rev.ogg` |
| `dke:ender_fission.explosion` | `attacks/ender_fission/explosion.ogg` | `sfx/attacks/ender_fission/explosion.ogg` |
| `dke:evolved_vortex.curse_reversed` | `attacks/evolved_vortex/curse_reversed_3s.ogg` | `sfx/attacks/evolved_vortex/curse_reversed_3s.ogg` |
| `dke:ghastmine.charge_1` | `attacks/ghastmine/charge_1.ogg` | `sfx/attacks/ghastmine/charge_1.ogg` |
| `dke:ghastmine.charge_2` | `attacks/ghastmine/charge_2.ogg` | `sfx/attacks/ghastmine/charge_2.ogg` |
| `dke:ghastmine.charge_3` | `attacks/ghastmine/charge_3.ogg` | `sfx/attacks/ghastmine/charge_3.ogg` |
| `dke:ghastmine.explosion_1` | `attacks/ghastmine/explosion_1.ogg` | `sfx/attacks/ghastmine/explosion_1.ogg` |
| `dke:ghastmine.explosion_2` | `attacks/ghastmine/explosion_2.ogg` | `sfx/attacks/ghastmine/explosion_2.ogg` |
| `dke:ghastmine.explosion_3` | `attacks/ghastmine/explosion_3.ogg` | `sfx/attacks/ghastmine/explosion_3.ogg` |
| `dke:tower_laser.charge` | `attacks/tower_laser/charge_4_6s.ogg` | `sfx/attacks/tower_laser/charge_4_6s.ogg` |
| `dke:tower_laser.explosion` | `attacks/tower_laser/explosion_1s.ogg` | `sfx/attacks/tower_laser/explosion_1s.ogg` |
| `dke:ui.impact` | `attacks/ugly_impact/impact.ogg` | `sfx/attacks/ugly_impact/impact.ogg` |
| `dke:cr.warning` | `attacks/warning/warning.ogg` | `sfx/attacks/warning/warning.ogg` |
| `dke:fx.blast.hum` | `fx/blast/hum_1.ogg` | `sfx/fx/blast/hum_1.ogg` |
| `dke:fx.blast.hum` | `fx/blast/hum_2.ogg` | `sfx/fx/blast/hum_2.ogg` |
| `dke:fx.blast.hum` | `fx/blast/hum_3.ogg` | `sfx/fx/blast/hum_3.ogg` |
| `dke:fx.blast.impact` | `fx/blast/impact_1.ogg` | `sfx/fx/blast/impact_1.ogg` |
| `dke:fx.blast.impact` | `fx/blast/impact_2.ogg` | `sfx/fx/blast/impact_2.ogg` |
| `dke:fx.blast.impact` | `fx/blast/impact_3.ogg` | `sfx/fx/blast/impact_3.ogg` |
| `dke:fx.blast.seal` | `fx/blast/seal_1.ogg` | `sfx/fx/blast/seal_1.ogg` |
| `dke:fx.blast.seal` | `fx/blast/seal_2.ogg` | `sfx/fx/blast/seal_2.ogg` |
| `dke:fx.blast.seal` | `fx/blast/seal_3.ogg` | `sfx/fx/blast/seal_3.ogg` |
| `dke:fx.blast.shot` | `fx/blast/shot_1.ogg` | `sfx/fx/blast/shot_1.ogg` |
| `dke:fx.blast.shot` | `fx/blast/shot_2.ogg` | `sfx/fx/blast/shot_2.ogg` |
| `dke:fx.blast.shot` | `fx/blast/shot_3.ogg` | `sfx/fx/blast/shot_3.ogg` |
| `dke:fx.dive.beam` | `fx/dive/beam_1.ogg` | `sfx/fx/dive/beam_1.ogg` |
| `dke:fx.dive.beam` | `fx/dive/beam_2.ogg` | `sfx/fx/dive/beam_2.ogg` |
| `dke:fx.dive.beam` | `fx/dive/beam_3.ogg` | `sfx/fx/dive/beam_3.ogg` |
| `dke:fx.dive.charge` | `fx/dive/charge_1.ogg` | `sfx/fx/dive/charge_1.ogg` |
| `dke:fx.dive.charge` | `fx/dive/charge_2.ogg` | `sfx/fx/dive/charge_2.ogg` |
| `dke:fx.dive.charge` | `fx/dive/charge_3.ogg` | `sfx/fx/dive/charge_3.ogg` |
| `dke:fx.dive.fall` | `fx/dive/fall_1.ogg` | `sfx/fx/dive/fall_1.ogg` |
| `dke:fx.dive.fall` | `fx/dive/fall_2.ogg` | `sfx/fx/dive/fall_2.ogg` |
| `dke:fx.dive.fall` | `fx/dive/fall_3.ogg` | `sfx/fx/dive/fall_3.ogg` |
| `dke:fx.dive.ignite` | `fx/dive/ignite_1.ogg` | `sfx/fx/dive/ignite_1.ogg` |
| `dke:fx.dive.ignite` | `fx/dive/ignite_2.ogg` | `sfx/fx/dive/ignite_2.ogg` |
| `dke:fx.dive.ignite` | `fx/dive/ignite_3.ogg` | `sfx/fx/dive/ignite_3.ogg` |
| `dke:fx.dive.roar` | `fx/dive/roar_1.ogg` | `sfx/fx/dive/roar_1.ogg` |
| `dke:fx.dive.roar` | `fx/dive/roar_2.ogg` | `sfx/fx/dive/roar_2.ogg` |
| `dke:fx.dive.roar` | `fx/dive/roar_3.ogg` | `sfx/fx/dive/roar_3.ogg` |
| `dke:fx.dive.slam` | `fx/dive/slam_1.ogg` | `sfx/fx/dive/slam_1.ogg` |
| `dke:fx.dive.slam` | `fx/dive/slam_2.ogg` | `sfx/fx/dive/slam_2.ogg` |
| `dke:fx.dive.slam` | `fx/dive/slam_3.ogg` | `sfx/fx/dive/slam_3.ogg` |
| `dke:fx.dive.warn` | `fx/dive/warn_1.ogg` | `sfx/fx/dive/warn_1.ogg` |
| `dke:fx.dive.warn` | `fx/dive/warn_2.ogg` | `sfx/fx/dive/warn_2.ogg` |
| `dke:fx.dive.warn` | `fx/dive/warn_3.ogg` | `sfx/fx/dive/warn_3.ogg` |
| `dke:fx.ebl.charge` | `fx/ebl/charge_1.ogg` | `sfx/fx/ebl/charge_1.ogg` |
| `dke:fx.ebl.charge` | `fx/ebl/charge_2.ogg` | `sfx/fx/ebl/charge_2.ogg` |
| `dke:fx.ebl.charge` | `fx/ebl/charge_3.ogg` | `sfx/fx/ebl/charge_3.ogg` |
| `dke:fx.ebl.slam` | `fx/ebl/slam_1.ogg` | `sfx/fx/ebl/slam_1.ogg` |
| `dke:fx.ebl.slam` | `fx/ebl/slam_2.ogg` | `sfx/fx/ebl/slam_2.ogg` |
| `dke:fx.ebl.slam` | `fx/ebl/slam_3.ogg` | `sfx/fx/ebl/slam_3.ogg` |
| `dke:fx.ebl.swing` | `fx/ebl/swing_1.ogg` | `sfx/fx/ebl/swing_1.ogg` |
| `dke:fx.ebl.swing` | `fx/ebl/swing_2.ogg` | `sfx/fx/ebl/swing_2.ogg` |
| `dke:fx.ebl.swing` | `fx/ebl/swing_3.ogg` | `sfx/fx/ebl/swing_3.ogg` |
| `dke:fx.ebl.warn` | `fx/ebl/warn_1.ogg` | `sfx/fx/ebl/warn_1.ogg` |
| `dke:fx.ebl.warn` | `fx/ebl/warn_2.ogg` | `sfx/fx/ebl/warn_2.ogg` |
| `dke:fx.ebl.warn` | `fx/ebl/warn_3.ogg` | `sfx/fx/ebl/warn_3.ogg` |
| `dke:fx.gs.eye` | `fx/gs/eye_1.ogg` | `sfx/fx/gs/eye_1.ogg` |
| `dke:fx.gs.eye` | `fx/gs/eye_2.ogg` | `sfx/fx/gs/eye_2.ogg` |
| `dke:fx.gs.eye` | `fx/gs/eye_3.ogg` | `sfx/fx/gs/eye_3.ogg` |
| `dke:fx.gs.land` | `fx/gs/land_1.ogg` | `sfx/fx/gs/land_1.ogg` |
| `dke:fx.gs.land` | `fx/gs/land_2.ogg` | `sfx/fx/gs/land_2.ogg` |
| `dke:fx.gs.land` | `fx/gs/land_3.ogg` | `sfx/fx/gs/land_3.ogg` |
| `dke:fx.gs.lift` | `fx/gs/lift_1.ogg` | `sfx/fx/gs/lift_1.ogg` |
| `dke:fx.gs.lift` | `fx/gs/lift_2.ogg` | `sfx/fx/gs/lift_2.ogg` |
| `dke:fx.gs.lift` | `fx/gs/lift_3.ogg` | `sfx/fx/gs/lift_3.ogg` |
| `dke:fx.gs.shock` | `fx/gs/shock_1.ogg` | `sfx/fx/gs/shock_1.ogg` |
| `dke:fx.gs.shock` | `fx/gs/shock_2.ogg` | `sfx/fx/gs/shock_2.ogg` |
| `dke:fx.gs.shock` | `fx/gs/shock_3.ogg` | `sfx/fx/gs/shock_3.ogg` |
| `dke:fx.rpr.beam` | `fx/rpr/beam_1.ogg` | `sfx/fx/rpr/beam_1.ogg` |
| `dke:fx.rpr.beam` | `fx/rpr/beam_2.ogg` | `sfx/fx/rpr/beam_2.ogg` |
| `dke:fx.rpr.beam` | `fx/rpr/beam_3.ogg` | `sfx/fx/rpr/beam_3.ogg` |
| `dke:fx.rpr.charge` | `fx/rpr/charge_1.ogg` | `sfx/fx/rpr/charge_1.ogg` |
| `dke:fx.rpr.charge` | `fx/rpr/charge_2.ogg` | `sfx/fx/rpr/charge_2.ogg` |
| `dke:fx.rpr.charge` | `fx/rpr/charge_3.ogg` | `sfx/fx/rpr/charge_3.ogg` |
| `dke:fx.rpr.mark` | `fx/rpr/mark_1.ogg` | `sfx/fx/rpr/mark_1.ogg` |
| `dke:fx.rpr.mark` | `fx/rpr/mark_2.ogg` | `sfx/fx/rpr/mark_2.ogg` |
| `dke:fx.rpr.mark` | `fx/rpr/mark_3.ogg` | `sfx/fx/rpr/mark_3.ogg` |
| `dke:fx.rpr.reap` | `fx/rpr/reap_1.ogg` | `sfx/fx/rpr/reap_1.ogg` |
| `dke:fx.rpr.reap` | `fx/rpr/reap_2.ogg` | `sfx/fx/rpr/reap_2.ogg` |
| `dke:fx.rpr.reap` | `fx/rpr/reap_3.ogg` | `sfx/fx/rpr/reap_3.ogg` |
| `dke:fx.rpr.slash` | `fx/rpr/slash_1.ogg` | `sfx/fx/rpr/slash_1.ogg` |
| `dke:fx.rpr.slash` | `fx/rpr/slash_2.ogg` | `sfx/fx/rpr/slash_2.ogg` |
| `dke:fx.rpr.slash` | `fx/rpr/slash_3.ogg` | `sfx/fx/rpr/slash_3.ogg` |
| `dke:omt.electric`, `dke:omt.electric1` | `omt/electric1.ogg` | `sfx/omt/electric1.ogg` |
| `dke:omt.electric`, `dke:omt.electric2` | `omt/electric2.ogg` | `sfx/omt/electric2.ogg` |
| `dke:soul.broken_soul` | `soul/broken_soul.ogg` | `sfx/soul/broken_soul.ogg` |
| `dke:soul.final_broken_soul` | `soul/final_broken_soul.ogg` | `sfx/soul/final_broken_soul.ogg` |
| `dke:soul.glow_soul` | `soul/glow_soul.ogg` | `sfx/soul/glow_soul.ogg` |

Eventos que no usan archivo propio (apuntan a sonidos vanilla, `type: event`): `dke:cb.tp`, `dke:cb.laugh`.

## 5. Modelos y texturas

Regla: los 4 namespaces sueltos (`dke_ebl`, `dke_rayo`, `dke_wings`, `ender_attacks`) se juntan en `dke`, agrupados por ataque/uso:

| Grupo nuevo | Antes |
|---|---|
| `dke:item/ender_blade/` | `dke_ebl:item/ebl_axe, ebl_sword, galaxy` |
| `dke:item/omt/` | `dke_ebl:item/omt_trident` |
| `dke:item/rayos/` | `dke_rayo:item/*` |
| `dke:item/chimera_blaze/` | `dke_wings:item/*` (alas de Chimera Blaze) |
| `dke:item/ender_attacks/` | `ender_attacks:item/*` |

| ID viejo | ID nuevo | Archivo viejo | Archivo nuevo |
|---|---|---|---|
| `dke_wings:item/wing_a` | `dke:item/chimera_blaze/wing_a` | `assets/dke_wings/models/item/wing_a.json` | `assets/dke/models/item/chimera_blaze/wing_a.json` |
| `dke_wings:item/wing_b` | `dke:item/chimera_blaze/wing_b` | `assets/dke_wings/models/item/wing_b.json` | `assets/dke/models/item/chimera_blaze/wing_b.json` |
| `ender_attacks:item/trilinear_ceiling` | `dke:item/ender_attacks/trilinear_ceiling` | `assets/ender_attacks/models/item/trilinear_ceiling.json` | `assets/dke/models/item/ender_attacks/trilinear_ceiling.json` |
| `ender_attacks:item/trilinear_wall` | `dke:item/ender_attacks/trilinear_wall` | `assets/ender_attacks/models/item/trilinear_wall.json` | `assets/dke/models/item/ender_attacks/trilinear_wall.json` |
| `dke_ebl:item/ebl_axe` | `dke:item/ender_blade/ebl_axe` | `assets/dke_ebl/models/item/ebl_axe.json` | `assets/dke/models/item/ender_blade/ebl_axe.json` |
| `dke_ebl:item/ebl_sword` | `dke:item/ender_blade/ebl_sword` | `assets/dke_ebl/models/item/ebl_sword.json` | `assets/dke/models/item/ender_blade/ebl_sword.json` |
| `dke_ebl:item/galaxy` | `dke:item/ender_blade/galaxy` | `assets/dke_ebl/models/item/galaxy.json` | `assets/dke/models/item/ender_blade/galaxy.json` |
| `dke_ebl:item/omt_trident` | `dke:item/omt/omt_trident` | `assets/dke_ebl/models/item/omt_trident.json` | `assets/dke/models/item/omt/omt_trident.json` |
| `dke_rayo:item/beacon_black` | `dke:item/rayos/beacon_black` | `assets/dke_rayo/models/item/beacon_black.json` | `assets/dke/models/item/rayos/beacon_black.json` |
| `dke_rayo:item/beacon_ray` | `dke:item/rayos/beacon_ray` | `assets/dke_rayo/models/item/beacon_ray.json` | `assets/dke/models/item/rayos/beacon_ray.json` |
| `dke_rayo:item/beacon_ray_2` | `dke:item/rayos/beacon_ray_2` | `assets/dke_rayo/models/item/beacon_ray_2.json` | `assets/dke/models/item/rayos/beacon_ray_2.json` |
| `dke_rayo:item/beacon_ray_3` | `dke:item/rayos/beacon_ray_3` | `assets/dke_rayo/models/item/beacon_ray_3.json` | `assets/dke/models/item/rayos/beacon_ray_3.json` |
| `dke_rayo:item/beacon_white` | `dke:item/rayos/beacon_white` | `assets/dke_rayo/models/item/beacon_white.json` | `assets/dke/models/item/rayos/beacon_white.json` |
| `dke_wings:item/wing` | `dke:item/chimera_blaze/wing` | `assets/dke_wings/textures/item/wing.png` | `assets/dke/textures/item/chimera_blaze/wing.png` |
| `ender_attacks:item/trilinear_ceiling` | `dke:item/ender_attacks/trilinear_ceiling` | `assets/ender_attacks/textures/item/trilinear_ceiling.png` | `assets/dke/textures/item/ender_attacks/trilinear_ceiling.png` |
| `ender_attacks:item/trilinear_wall` | `dke:item/ender_attacks/trilinear_wall` | `assets/ender_attacks/textures/item/trilinear_wall.png` | `assets/dke/textures/item/ender_attacks/trilinear_wall.png` |
| `dke_ebl:item/ebl_axe` | `dke:item/ender_blade/ebl_axe` | `assets/dke_ebl/textures/item/ebl_axe.png` | `assets/dke/textures/item/ender_blade/ebl_axe.png` |
| `dke_ebl:item/ebl_sword` | `dke:item/ender_blade/ebl_sword` | `assets/dke_ebl/textures/item/ebl_sword.png` | `assets/dke/textures/item/ender_blade/ebl_sword.png` |
| `dke_ebl:item/galaxy` | `dke:item/ender_blade/galaxy` | `assets/dke_ebl/textures/item/galaxy.png` | `assets/dke/textures/item/ender_blade/galaxy.png` |
| `dke_ebl:item/omt_trident` | `dke:item/omt/omt_trident` | `assets/dke_ebl/textures/item/omt_trident.png` | `assets/dke/textures/item/omt/omt_trident.png` |
| `dke_rayo:item/beacon_black` | `dke:item/rayos/beacon_black` | `assets/dke_rayo/textures/item/beacon_black.png` | `assets/dke/textures/item/rayos/beacon_black.png` |
| `dke_rayo:item/beacon_black_halo` | `dke:item/rayos/beacon_black_halo` | `assets/dke_rayo/textures/item/beacon_black_halo.png` | `assets/dke/textures/item/rayos/beacon_black_halo.png` |
| `dke_rayo:item/beacon_ray` | `dke:item/rayos/beacon_ray` | `assets/dke_rayo/textures/item/beacon_ray.png` | `assets/dke/textures/item/rayos/beacon_ray.png` |
| `dke_rayo:item/beacon_ray_2` | `dke:item/rayos/beacon_ray_2` | `assets/dke_rayo/textures/item/beacon_ray_2.png` | `assets/dke/textures/item/rayos/beacon_ray_2.png` |
| `dke_rayo:item/beacon_ray_3` | `dke:item/rayos/beacon_ray_3` | `assets/dke_rayo/textures/item/beacon_ray_3.png` | `assets/dke/textures/item/rayos/beacon_ray_3.png` |
| `dke_rayo:item/beacon_ray_halo` | `dke:item/rayos/beacon_ray_halo` | `assets/dke_rayo/textures/item/beacon_ray_halo.png` | `assets/dke/textures/item/rayos/beacon_ray_halo.png` |
| `dke_rayo:item/beacon_ray_halo_2` | `dke:item/rayos/beacon_ray_halo_2` | `assets/dke_rayo/textures/item/beacon_ray_halo_2.png` | `assets/dke/textures/item/rayos/beacon_ray_halo_2.png` |
| `dke_rayo:item/beacon_ray_halo_3` | `dke:item/rayos/beacon_ray_halo_3` | `assets/dke_rayo/textures/item/beacon_ray_halo_3.png` | `assets/dke/textures/item/rayos/beacon_ray_halo_3.png` |
| `dke_rayo:item/beacon_white` | `dke:item/rayos/beacon_white` | `assets/dke_rayo/textures/item/beacon_white.png` | `assets/dke/textures/item/rayos/beacon_white.png` |
| `dke_rayo:item/beacon_white_halo` | `dke:item/rayos/beacon_white_halo` | `assets/dke_rayo/textures/item/beacon_white_halo.png` | `assets/dke/textures/item/rayos/beacon_white_halo.png` |

### custom_model_data → modelo (los números NO cambian)

| Item | Predicado | Modelo viejo | Modelo nuevo |
|---|---|---|---|
| `minecraft:diamond` | `{"custom_model_data": 4210019}` | `dke_rayo:item/beacon_ray` | `dke:item/rayos/beacon_ray` |
| `minecraft:diamond` | `{"custom_model_data": 4210020}` | `dke_rayo:item/beacon_ray_2` | `dke:item/rayos/beacon_ray_2` |
| `minecraft:diamond` | `{"custom_model_data": 4210021}` | `dke_rayo:item/beacon_ray_3` | `dke:item/rayos/beacon_ray_3` |
| `minecraft:amethyst_shard` | `{"custom_model_data": 4210022}` | `dke_rayo:item/beacon_white` | `dke:item/rayos/beacon_white` |
| `minecraft:diamond` | `{"custom_model_data": 4210050}` | `dke_rayo:item/beacon_black` | `dke:item/rayos/beacon_black` |
| `minecraft:netherite_sword` | `{"custom_model_data": 4210060}` | `dke_ebl:item/ebl_sword` | `dke:item/ender_blade/ebl_sword` |
| `minecraft:netherite_axe` | `{"custom_model_data": 4210061}` | `dke_ebl:item/ebl_axe` | `dke:item/ender_blade/ebl_axe` |
| `minecraft:nether_star` | `{"custom_model_data": 4210070}` | `dke_ebl:item/galaxy` | `dke:item/ender_blade/galaxy` |
| `minecraft:prismarine_shard` | `{"custom_model_data": 4210072}` | `dke_ebl:item/omt_trident` | `dke:item/omt/omt_trident` |
| `minecraft:paper` | `{"custom_model_data": 4210101}` | `ender_attacks:item/trilinear_wall` | `dke:item/ender_attacks/trilinear_wall` |
| `minecraft:paper` | `{"custom_model_data": 4210102}` | `ender_attacks:item/trilinear_ceiling` | `dke:item/ender_attacks/trilinear_ceiling` |
| `minecraft:feather` | `{"custom_model_data": 4220001}` | `dke_wings:item/wing_a` | `dke:item/chimera_blaze/wing_a` |
| `minecraft:feather` | `{"custom_model_data": 4220002}` | `dke_wings:item/wing_b` | `dke:item/chimera_blaze/wing_b` |

## 6. Optimizaciones, eliminados y fusionados

- **Eliminado** `assets/ender_attacks/models/item/bilinear_plane.json`: SIN USO (el bilinear ya no tiene pared; custom_model_data 4210103 de paper no lo usa el datapack)
- **Eliminado** `assets/ender_attacks/textures/item/bilinear_plane.png`: SIN USO (el bilinear ya no tiene pared; custom_model_data 4210103 de paper no lo usa el datapack)
- **Eliminado** `assets/minecraft/models/item/paper.json override {'custom_model_data': 4210103}`: SIN USO (el bilinear ya no tiene pared; custom_model_data 4210103 de paper no lo usa el datapack)
- **Reducida** `dke:item/ender_attacks/trilinear_ceiling`: 1024x1024 (42 KB) → 16x16 (es de un solo color RGBA [204, 129, 238, 127]; el modelo la estira igual, se ve idéntica y ahorra memoria de vídeo en el atlas de bloques)
- **Reducida** `dke:item/ender_attacks/trilinear_wall`: 1024x704 (29 KB) → 16x16 (es de un solo color RGBA [204, 129, 238, 127]; el modelo la estira igual, se ve idéntica y ahorra memoria de vídeo en el atlas de bloques)
- **Fusionado**: CREDITOS.txt de DKE_resourcepack_musica_EnderDragonPrime_v359.zip: duplicado exacto, se omite
- `CREDITOS.txt` + `ENDER_ATTACKS_README.txt` de los 3 packs → un único `CREDITOS.txt` en la raíz.
- `sounds.json` de los 3 packs → uno solo, ordenado: primero música (por fase) y luego efectos.
- `pack.png` nuevo (el del datapack). `pack.mcmeta` nuevo con el nombre del pack.

### Rutas que se quedan igual (fijas del juego / OptiFine-ETF-EMF)

- `assets/dke/font/blank.json`
- `assets/minecraft/lang/en_gb.json`
- `assets/minecraft/lang/en_us.json`
- `assets/minecraft/lang/es_ar.json`
- `assets/minecraft/lang/es_cl.json`
- `assets/minecraft/lang/es_es.json`
- `assets/minecraft/lang/es_mx.json`
- `assets/minecraft/lang/es_uy.json`
- `assets/minecraft/lang/es_ve.json`
- `assets/minecraft/models/block/dragon_egg.json`
- `assets/minecraft/models/item/amethyst_shard.json (solo rutas de modelo en overrides)`
- `assets/minecraft/models/item/diamond.json (solo rutas de modelo en overrides)`
- `assets/minecraft/models/item/dragon_egg.json (solo rutas de modelo en overrides)`
- `assets/minecraft/models/item/feather.json (solo rutas de modelo en overrides)`
- `assets/minecraft/models/item/nether_star.json (solo rutas de modelo en overrides)`
- `assets/minecraft/models/item/netherite_axe.json (solo rutas de modelo en overrides)`
- `assets/minecraft/models/item/netherite_sword.json (solo rutas de modelo en overrides)`
- `assets/minecraft/models/item/paper.json (solo rutas de modelo en overrides)`
- `assets/minecraft/models/item/prismarine_shard.json (solo rutas de modelo en overrides)`
- `assets/minecraft/optifine/cem/dragon.properties`
- `assets/minecraft/optifine/cem/dragon2.jem`
- `assets/minecraft/optifine/random/entity/enderdragon/dragon.properties`
- `assets/minecraft/optifine/random/entity/enderdragon/dragon2.png`
- `assets/minecraft/optifine/random/entity/enderdragon/dragon2_e.png`
- `assets/minecraft/optifine/random/entity/enderdragon/dragon3.png`
- `assets/minecraft/optifine/random/entity/enderdragon/dragon_exploding.properties`
- `assets/minecraft/optifine/random/entity/enderdragon/dragon_exploding2.png`
- `assets/minecraft/optifine/random/entity/enderdragon/dragon_eyes.properties`
- `assets/minecraft/optifine/random/entity/enderdragon/dragon_eyes2.png`
- `assets/minecraft/optifine/random/entity/enderdragon/dragon_eyes3.png`
- `assets/minecraft/sounds.json`
- `assets/minecraft/textures/block/dragon_egg_bottom.png`
- `assets/minecraft/textures/block/dragon_egg_east.png`
- `assets/minecraft/textures/block/dragon_egg_north.png`
- `assets/minecraft/textures/block/dragon_egg_south.png`
- `assets/minecraft/textures/block/dragon_egg_top.png`
- `assets/minecraft/textures/block/dragon_egg_west.png`
- `assets/minecraft/textures/entity/enderdragon/dragon_fireball.png`
- `assets/minecraft/textures/gui/sprites/boss_bar/pink_background.png`
- `assets/minecraft/textures/gui/sprites/boss_bar/pink_progress.png`
- `assets/minecraft/textures/gui/sprites/boss_bar/yellow_background.png`
- `assets/minecraft/textures/gui/sprites/boss_bar/yellow_progress.png`
- `assets/minecraft/textures/item/dragon_egg.png`

Nota: las barras rosa y amarilla de `textures/gui/sprites/boss_bar/` siguen siendo 100 % transparentes a propósito (ocultan la barra vanilla del dragón y la extra de True Ending).

Nota: la carpeta `optifine/` solo hace efecto con Entity Model Features + Entity Texture Features (ahora mismo no están en la carpeta `mods`).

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
