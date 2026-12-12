# Ultimate v99: efecto CHAOS PRISON "obsid": anillo de obsidiana: bloques que brotan. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: centro del anillo. Forzar: /function dke:fx/cp/obsid
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~1 ~ 2 1 2 0 25 force @a[distance=..96]
particle minecraft:portal ~ ~1 ~ 2 1 2 0.5 20 force @a[distance=..96]
playsound minecraft:block.respawn_anchor.set_spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.7
playsound minecraft:block.anvil.land hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.2 0.5
playsound minecraft:block.deepslate.place hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.6
