# Ejecutor: dragon de la fase 1 durante la intro. Cae 62 bloques (0,3/tick) desde encima del punto de fijacion hasta quedar inmovil en el.
scoreboard players add @s dke.intro 1
execute if score @s dke.intro matches 1 in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves positioned ~ ~74 ~ run tp @s ~ ~ ~
execute if score @s dke.intro matches 1 run function dke:compat/intro_mobs
execute if score @s dke.intro matches 190 run function dke:compat/intro_roar
execute if score @s dke.intro matches 2..205 run tp @s ~ ~-0.3 ~
execute if score @s dke.intro matches 1..205 run particle minecraft:dragon_breath ~ ~2 ~ 3 1 3 0.02 4 force
execute if score @s dke.intro matches 1..205 if predicate dke:chance/20 run playsound minecraft:entity.ender_dragon.flap hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.8
execute if score @s dke.intro matches 206 run function dke:compat/intro_bolts
execute if score @s dke.intro matches 207 run function dke:compat/intro_mobs_die
