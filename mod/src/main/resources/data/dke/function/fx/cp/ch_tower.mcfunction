# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "ch_tower": carga de la torre al empezar su ataque (destello en el cristal). Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: cristal. Forzar: /function dke:fx/cp/ch_tower
dpbvfx shape spark 1 0 FFFFFF 0,1,0,0.3,0.6,0.3,0.08,10
dpbvfx shape portal 1 0 C060FF 0,1,0,1,1.5,1,0.12,18
dpbvfx shape glow 1.4 0 [0.18,1.0,0.608] 0,1,0,0.8,0.8,0.8,0,8
playsound minecraft:block.amethyst_block.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1.4
playsound minecraft:block.respawn_anchor.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.4
playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.5 1.8
