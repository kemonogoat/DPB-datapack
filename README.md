# Dragon Prime Battle (DPB)

Datapack "better bossfight" del Ender Dragon para **NeoForge 1.21.1** (datapack `pack_format` 48, resourcepack 34), exprimiendo al máximo lo vanilla.

- `datapack/` — código fuente del datapack **Dragon Prime Battle** (antes DKE + True Ending + Ender Attacks Ultimate).
- `resourcepack/` — **EPB Resources** (Ender Prime Battle, antes DragonPrimeBattle Resources): el resourcepack único (música agrupada por fase, efectos, modelos y texturas).
- `build.sh [version]` — genera `dist/Dragon Prime Battle_<version>.zip` y `dist/EPB Resources.zip` y los instala en la instancia `dragontest`.
- `tools/build_resourcepack.py` — reconstruye el resourcepack unificado a partir de los 3 packs DKE antiguos (reglas de rutas) y escribe `resourcepack_path_map.json`.
- `tools/make_log.py` — genera el LOG legible (`LOG_v116.md`) de cómo cambiaron rutas, archivos y variables.
- Los `.zip` listos para usar se publican en **Releases** en cada cambio grande.
