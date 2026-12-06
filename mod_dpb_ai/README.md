# DPB AI (mod NeoForge 1.21.1)

Mod propio de Dragon Prime Battle: IA de vuelo de los jefes (`/dpbai`) y efectos visuales sin particulas vanilla (`/dpbvfx`). Lo instalan el servidor y todos los clientes.

- Codigo: `src/main/java/dpb/ai/` (`DpbAiCommand`, `BlazeFlight` = IA; `VfxCommand`, `VfxPayload`, `client/ClientVfx` = efectos; `mixin/BlazeNoSmokeMixin` = blazes sin humo).
- Texturas: `src/main/resources/assets/dpb_ai/textures/vfx/`, generadas por `tools/gen_fx.py` y `tools/gen_fx_hit.py` (`python3 tools/gen_fx.py`).
- Compilar: `JAVA_HOME=/ruta/a/java-21 ./gradlew build` -> `build/libs/dpb_ai-1.21.1-<version>.jar` (version en `gradle.properties`).
- Lista de comandos: comentario al inicio de `VfxCommand.java`.
