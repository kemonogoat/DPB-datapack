# Ultimate v99: efecto CHAOS PRISON "portal": teletransporte de portal. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: jugador o cristal. Forzar: /function dke:fx/cp/portal
particle minecraft:reverse_portal ~ ~1 ~ 0.6 1 0.6 0.3 25 force @a[distance=..96]
particle minecraft:portal ~ ~1 ~ 0.6 1 0.6 0.8 20 force @a[distance=..96]
particle minecraft:dragon_breath ~ ~1 ~ 0.5 0.5 0.5 0.02 6 force @a[distance=..96]
playsound minecraft:entity.enderman.teleport hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.6
playsound minecraft:block.end_portal_frame.fill hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.3
playsound minecraft:entity.enderman.scream hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 0.8 1.6
