# Dragon Prime Battle (DPB)

Mod de **NeoForge 1.21.1**: pelea "better bossfight" del Ender Dragon (Set of Fools, Chaos Prison, Ender Dragon Prime y The Final Roar).
Todo va en **un solo `.jar`**: código Java (IA del dragón, VFX, isla jardín), funciones de la pelea, música, sonidos, modelos y texturas.
No hace falta ningún pack aparte.

- `mod/src/main/java/dpb/` — código Java.
- `mod/src/main/resources/data/` — funciones de la pelea (`dke`, `true_ending`, `tornado`) y estructuras.
- `mod/src/main/resources/assets/` — música, sonidos, modelos y texturas (`dke`, `dpb_ai`, `minecraft`, `explosiveenhancement`).
- `build.sh` — compila y deja `dist/DragonPrimeBattle-1.21.1-X.Y.Z.jar` (`INSTALL=0` para no instalarlo).
- `CAMBIOS.txt` — últimos 5 cambios. `CREDITOS.txt` — créditos de música y efectos.
- `docs/` — documentación: `DOCS.md` (cómo está hecho el mod), `ATAQUES.md` (todos los ataques), `FUNCIONES.md` (cada función), `JAVA.md` (cada clase). `tools/gen_attacks.py` y `tools/gen_docs.py` la regeneran.
- El `.jar` listo para usar se publica en **Releases** con cada versión.

**Necesarios:** Illager Invasion, Mutant Monsters. **Incompatibles:** YUNG's Better End Island.
