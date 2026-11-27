# ESPIRAL (la del laser TE): los 2 lasers salen del centro, uno en cada sentido, y acaban en torres opuestas. Sin aviso ni marcas
scoreboard players set $kind dke.ds 1
scoreboard players set $ph dke.ds 4
scoreboard players set $f dke.ds 1000
scoreboard players set $r dke.ds 0
execute store result score $sk dke.ds run random value 0..7
scoreboard players operation $angA dke.ds = $sk dke.ds
scoreboard players operation $angA dke.ds *= $450 dke.ds
scoreboard players operation $angB dke.ds = $angA dke.ds
scoreboard players add $angA dke.ds 1600
scoreboard players add $angB dke.ds 3800
scoreboard players operation $angA dke.ds %= $3600 dke.ds
scoreboard players operation $angB dke.ds %= $3600 dke.ds
execute at @n[type=minecraft:marker,tag=dke.ds.top] positioned ~ ~-22 ~ run function dke:ds/spiral_mk
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.5
scoreboard players set $pf dke.ds 0
# v202: sonido del laser (7 s con fade out)
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound dke:deathstrike.laser hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1 1
