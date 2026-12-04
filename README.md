# Dragon Prime Battle (DPB)

Datapack "better bossfight" del Ender Dragon para **NeoForge 1.21.1** (datapack `pack_format` 48, resourcepack 34), exprimiendo al máximo lo vanilla.

- `datapack/` — **DPB-datapack**: código fuente del datapack Ultimate v138 (DKE + True Ending; Ender Attacks ya va dentro de `dke` desde v138).
- `resourcepack/` — **DPB-resources**: el resourcepack único (antes "DragonPrimeBattle Resources") (música agrupada por fase, efectos, modelos y texturas).
- `build.sh [version]` — genera `dist/DPB-datapack.zip` y `dist/DPB-resources.zip` y los instala en la instancia `testing`.
- `tools/build_resourcepack.py` — reconstruye el resourcepack unificado a partir de los 3 packs DKE antiguos (reglas de rutas) y escribe `resourcepack_path_map.json`.
- `tools/make_log.py` — genera el LOG legible (`LOG_v116.md`) de cómo cambiaron rutas, archivos y variables.
- Los `.zip` listos para usar se publican en **Releases** en cada cambio grande.
