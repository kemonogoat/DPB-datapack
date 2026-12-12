# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
dpbvfx shape smoke 0.6 0 E0E0E0 0,0,0,0,0,0,0.05,2
playsound item.trident.hit_ground block @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
kill @s[type=!trident]
execute as @e[type=minecraft:trident] at @s run function dke:crystals/forcefield/end_crystal_arrow_repel/trident_bounce