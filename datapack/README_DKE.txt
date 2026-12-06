Dragon Prime Battle - Ultimate v224 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v224]
- ARREGLO: sin dragon (por ejemplo tras dke:force/end_reset) el datapack entraba en modo reposo a los 60 s y los blazes/breezes de Crystal Raid y Chimera iban a 1 tick por segundo (parecian lagueados, la esfera de hielo duraba 20 s). Ahora cuentan como pelea.
- ICE BREEZE: alcance maximo 70 bloques; cada tramo del disparo se dibuja con un solo rayo hasta donde impacta o se detiene en la esfera (menos carga).
  Probar: /function dke:force/crystal_raid_mob_v {v:1}

[Ultimate v223]
- CRYSTAL RAID ICE BREEZE: si el disparo no impacta se ve claramente la esfera donde se detiene (destello grande + anillo azul al pararse, orbe azul con nucleo blanco continuo durante 1 s) y de ahi se vuelve a disparar; el rayo dura menos para que se note donde acaba.
  Probar: /function dke:force/crystal_raid_mob_v {v:1}

[Ultimate v222]
- NUEVO comando para reiniciar el End: borra Chimera Blaze (tambien si se quedo quieta e inmortal), todos los blazes/breezes de Crystal Raid y sus restos, y reinicia la isla (pilares, pincho, isla jardin; quita el dragon).
  Probar: /function dke:force/end_reset

[Ultimate v221]
- CRYSTAL RAID (todos los blazes/breezes): sin particulas vanilla; efectos del mod DPB AI: rayos de fuego/hielo de un trazo, estelas en las cargas de BLAST, fragmentos SONIC y tridente SPARK, jaula de cables con rayos finos, laser blanco del guardian, orbe rojo del robo de vida, explosiones (aparicion, muerte, BLAST, minas, necro) con destello, anillo, humo y chispas. Dano y cadencia igual.
- CHIMERA: la linea de aviso del disparo es un rayo fino del mod.
- Mod DPB AI 2.1.0 (todos lo instalan; quitar el 2.0.0): /dpbvfx beamto <desde> <entidad> ... y /dpbvfx sprite <pos> <textura> <color> <fotogramas> <tam_ini> <tam_fin> <vida> <face|flat|face_alpha|flat_alpha> (imagen propia animada en assets/dpb_ai/textures/vfx/<textura>.png, fotogramas en tira vertical; vale desde el resourcepack). Los rayos ya no ponen destellos solos.
  Probar: Crystal Raid en Set of Fools o /function dke:force/chimera_blaze

[Ultimate v220]
- CHIMERA BLAZE: NUEVO ataque FIRE (sustituye la rafaga de fuego): se entierra a medio cuerpo con 10 varas de blaze enterradas alrededor y se hunde del todo en 4 s; viaja bajo tierra a un punto al azar de la isla soltando fireshots verticales en su rastro (anillo de aviso + bola de fuego que sube); sale a medio cuerpo lanzando 8 bloques de magma que dejan fuego al caer y dispara 4 fireshots (cadencia y dano del blaze de fuego); x3. Al final sale con explosion de creeper cargado, orbita lento el centro con una vara gigante girando delante y dispara 4 varas (cada 2 s, dano doble) que se clavan 15 s y explotan (creeper) si se tocan. Ninguna explosion rompe bloques.
- Mod DPB AI 2.0.0 (servidor y TODOS los clientes; quitar el 1.1.0): modo orbit, sin asfixia bajo tierra y efectos propios estilo Fancy VFX sin particulas (/dpbvfx trail|untrail|beam|flash|ring|smoke|sparks|burst).
  Probar: /function dke:force/chimera_blaze y luego /function dke:force/chimera_fire
