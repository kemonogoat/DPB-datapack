Dragon Prime Battle - Ultimate v221 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v221]
- CRYSTAL RAID (todos los blazes/breezes): sin particulas vanilla; efectos del mod DPB AI: rayos de fuego/hielo de un trazo, estelas en las cargas de BLAST, fragmentos SONIC y tridente SPARK, jaula de cables con rayos finos, laser blanco del guardian, orbe rojo del robo de vida, explosiones (aparicion, muerte, BLAST, minas, necro) con destello, anillo, humo y chispas. Dano y cadencia igual.
- CHIMERA: la linea de aviso del disparo es un rayo fino del mod.
- Mod DPB AI 2.1.0 (todos lo instalan; quitar el 2.0.0): /dpbvfx beamto <desde> <entidad> ... y /dpbvfx sprite <pos> <textura> <color> <fotogramas> <tam_ini> <tam_fin> <vida> <face|flat|face_alpha|flat_alpha> (imagen propia animada en assets/dpb_ai/textures/vfx/<textura>.png, fotogramas en tira vertical; vale desde el resourcepack). Los rayos ya no ponen destellos solos.
  Probar: Crystal Raid en Set of Fools o /function dke:force/chimera_blaze

[Ultimate v220]
- CHIMERA BLAZE: NUEVO ataque FIRE (sustituye la rafaga de fuego): se entierra a medio cuerpo con 10 varas de blaze enterradas alrededor y se hunde del todo en 4 s; viaja bajo tierra a un punto al azar de la isla soltando fireshots verticales en su rastro (anillo de aviso + bola de fuego que sube); sale a medio cuerpo lanzando 8 bloques de magma que dejan fuego al caer y dispara 4 fireshots (cadencia y dano del blaze de fuego); x3. Al final sale con explosion de creeper cargado, orbita lento el centro con una vara gigante girando delante y dispara 4 varas (cada 2 s, dano doble) que se clavan 15 s y explotan (creeper) si se tocan. Ninguna explosion rompe bloques.
- Mod DPB AI 2.0.0 (servidor y TODOS los clientes; quitar el 1.1.0): modo orbit, sin asfixia bajo tierra y efectos propios estilo Fancy VFX sin particulas (/dpbvfx trail|untrail|beam|flash|ring|smoke|sparks|burst).
  Probar: /function dke:force/chimera_blaze y luego /function dke:force/chimera_fire

[Ultimate v219]
- CHIMERA BLAZE: el modelo baja 2.5 bloques para que las alas y los ataques salgan del cuerpo.
  Probar: /function dke:force/chimera_blaze

[Ultimate v218]
- CHIMERA BLAZE x3: escala 6 (hitbox incluida, ~11 bloques), blaze invisible con el modelo nuevo (wildfire de kit/texturas: cuerpo + 4 escudos que giran; EPB Resources, feather 4220003/4220004). El brillo de color de los ataques pasa al modelo. Alas x3 con aleteo amplio (sube casi vertical, baja de golpe, se recoloca) y cada golpe empuja el cuerpo hacia arriba. Mod DPB AI 1.1.0 (comando impulse); quitar el jar 1.0.0.
  Probar: /function dke:force/chimera_blaze

[Ultimate v217]
- CHIMERA BLAZE con IA propia: mod nuevo DPB AI (dpb_ai-1.21.1-1.0.0.jar en mods/). El datapack ya no la mueve con tp: el mod la hace volar con inercia y giros suaves alrededor del jugador objetivo (caja +-70, Y 60-110, atraviesa bloques), mirando al jugador o al punto bloqueado. Intro: baja despacio (goto); pausa del 25 %: flota quieta (hover). Los cambios de velocidad (x0.5/x2/x3/x4) se pasan al mod. Ordenes: /function dke:cb/ai {c:"roam|hover|off|goto x y z vel|speed m"}. Sin el mod, Chimera se queda quieta.
  Probar: /function dke:force/chimera_blaze
