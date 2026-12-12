# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "portal": teletransporte de portal. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: jugador o cristal. Forzar: /function dke:fx/cp/portal
dpbvfx shape portal 1 0 C060FF 0,1,0,0.6,1,0.6,0.3,25
dpbvfx shape portal 1 0 B040FF 0,1,0,0.6,1,0.6,0.8,20
dpbvfx shape portal 1.2 0 E060FF 0,1,0,0.5,0.5,0.5,0.02,6
playsound minecraft:entity.enderman.teleport hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.6
playsound minecraft:block.end_portal_frame.fill hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.3
playsound minecraft:entity.enderman.scream hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 0.8 1.6
