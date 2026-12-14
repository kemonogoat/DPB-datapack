# DPB mod 1.0.69: ATAQUE VIRTUE-H | Prime (fase 3) | id 5
# DPB mod 1.0.69: ATAQUE que hace: rayo horizontal (estilo Virtues de ULTRAKILL) que barre la isla hacia el jugador / ejecutor: dragon / forzar: /dpb attack virtue_h
# Ataque VIRTUE (inspirado en las Virtues de ULTRAKILL). Ejecutor: dragon real de fase 2, en su posicion. Forzar: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:vrt/start
execute if score $act dke.vrt matches 1 run return 0
tag @a remove dke.vrt.t
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.vrt.t
execute unless entity @a[tag=dke.vrt.t,limit=1] run return 0
kill @e[type=minecraft:marker,tag=dke.vrt.fig]
tag @e[type=minecraft:ender_dragon,tag=dke.vrt.d] remove dke.vrt.d
tag @s add dke.vrt.d
tag @s add trueEnding_inattack
scoreboard players set $act dke.vrt 1
scoreboard players set $t dke.vrt 0
scoreboard players set $ai dke.vrt 0
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 0.8
scoreboard players set $v dke.vrt 0
scoreboard players set $fv dke.vrt 0
scoreboard players set $fvv dke.vrt 0
