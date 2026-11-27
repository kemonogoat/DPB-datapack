scoreboard players operation $m2 dke.f1 = $t dke.f1
scoreboard players operation $m2 dke.f1 %= $2 dke.f1
# Filas de particulas: t1-40 1 fila; t41-80 2 filas; t81-100 3 filas
execute if score $m2 dke.f1 matches 0 as @e[type=minecraft:marker,tag=dke.f1bpos] at @s positioned ~ ~1 ~ facing entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] feet run function dke:f1/rod_go
execute if score $m2 dke.f1 matches 0 if score $t dke.f1 matches 41.. as @e[type=minecraft:marker,tag=dke.f1bpos] at @s positioned ~ ~1 ~ facing entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] feet positioned ^ ^0.8 ^ run function dke:f1/rod_go
execute if score $m2 dke.f1 matches 0 if score $t dke.f1 matches 81.. as @e[type=minecraft:marker,tag=dke.f1bpos] at @s positioned ~ ~1 ~ facing entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] feet positioned ^ ^1.6 ^ run function dke:f1/rod_go
# Sonido de carga como el laser TE (phase_laser): campana al inicio + prepare_blindness (2 tonos) cada 10 ticks
execute if score $t dke.f1 matches 1 run playsound minecraft:block.bell.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.2
scoreboard players operation $m3 dke.f1 = $t dke.f1
scoreboard players operation $m3 dke.f1 %= $10 dke.f1
execute if score $m3 dke.f1 matches 1 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.6
execute if score $m3 dke.f1 matches 1 run playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.1
