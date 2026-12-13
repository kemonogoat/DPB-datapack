# proyectiles quietos (sin gravedad ni velocidad) mientras dura la pausa
execute as @e[type=#minecraft:arrows,predicate=dke:dragon_lair] unless data entity @s {NoGravity:1b} run tag @s add dke.pz_g
execute as @e[type=minecraft:trident,predicate=dke:dragon_lair] unless data entity @s {NoGravity:1b} run tag @s add dke.pz_g
execute as @e[type=#minecraft:impact_projectiles,predicate=dke:dragon_lair] unless data entity @s {NoGravity:1b} run tag @s add dke.pz_g
execute as @e[tag=dke.pz_g] run data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
