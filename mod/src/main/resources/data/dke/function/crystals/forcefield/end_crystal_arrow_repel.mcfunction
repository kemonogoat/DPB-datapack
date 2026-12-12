# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
particle poof ~ ~ ~ 0 0 0 0.05 2 force @a[distance=..96]
playsound item.trident.hit_ground block @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
kill @s[type=!trident]
execute as @e[type=minecraft:trident] at @s run function dke:crystals/forcefield/end_crystal_arrow_repel/trident_bounce