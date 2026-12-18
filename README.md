# Dragon Prime Battle

Mod para **NeoForge 1.21.1** que transforma el combate contra el Ender Dragon en una batalla de jefe completa, con múltiples fases, nuevos ataques e inteligencia artificial propia, una isla del End regenerada y efectos visuales y sonoros dedicados.

## Características

- **Combate por fases** con ataques, invocaciones y mecánicas exclusivas de cada fase.
- **IA del dragón** propia: patrones de vuelo, embestidas, picados con onda expansiva y comportamiento agresivo según el estado del combate.
- **Isla del End generada por el mod:** pilares, torres, jardín y portal de salida propios, que evolucionan durante la batalla.
- **Efectos visuales** integrados: estelas, láseres, agujeros negros, niebla y atmósfera dinámica, compatibles con shaders (Iris).
- **Secuencia final cinemática** al derrotar al dragón.
- **Banda sonora por fases** y recursos gráficos dedicados mediante un resourcepack propio.
- Compatibilidad con BetterEnd y Explosive Enhancement.

## Instalación

1. Descarga el `.jar` desde [Releases](../../releases) y colócalo en la carpeta `mods/`.
2. Instala el resourcepack (`resourcepack/` de este repositorio) para la música y los recursos visuales.

No es necesario instalar el datapack por separado: va incluido dentro del mod. Tampoco se debe usar junto a YUNG's Better End Island, ya que el mod genera su propia isla.

## Estructura del repositorio

- `mod/`: código fuente del mod (NeoForge 1.21.1, ModDevGradle). La tarea `syncDatapack` incluye el datapack dentro del `.jar`.
- `datapack/`: lógica del combate en funciones de Minecraft.
- `resourcepack/`: música, sonidos, modelos y texturas.
- `tools/`: scripts de generación y mantenimiento de recursos.
- `build.sh`: compila el mod y lo instala en la instancia de pruebas.

## Créditos

Estructuras de los pilares del End por YUNGNICKYOUNG, de [YUNG's Better End Island](https://github.com/YUNG-GANG/YUNGs-Better-End-Island) (LGPLv3, ver `mod/src/main/resources/LICENSE-YUNGs-Better-End-Island.txt`).

## Licencia

Distribuido bajo la [Apache License 2.0](LICENSE). El software se proporciona «tal cual», sin garantías de ningún tipo. Los recursos de terceros indicados en Créditos conservan sus licencias originales.
