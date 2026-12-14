# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# DPB mod 1.0.17: DEATHSTRIKE: rutas simetricas al azar que hace el mod (dpb.ai.dragon.DeathRoutes), nunca cerca de las torres (antes 8 recorridos fijos de torre a torre y una espiral sin marcar)
# DEATHSTRIKE. Ejecutor: dragon real de fase 2. Forzar: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:ds/start
execute if score $act dke.ds matches 1 run return 0
kill @e[type=minecraft:marker,tag=dke.ds]
function dke:gsp/clear
# altura del suelo de la isla = la mayor de 4 muestras
execute in minecraft:the_end positioned 20 0 0 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.s"]}
execute in minecraft:the_end positioned -20 0 0 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.s"]}
execute in minecraft:the_end positioned 0 0 20 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.s"]}
execute in minecraft:the_end positioned 0 0 -20 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.s"]}
scoreboard players set $y0 dke.ds -64
execute as @e[type=minecraft:marker,tag=dke.ds.s] store result score @s dke.ds run dpbhook dget y
execute as @e[type=minecraft:marker,tag=dke.ds.s] run scoreboard players operation $y0 dke.ds > @s dke.ds
execute as @e[type=minecraft:marker,tag=dke.ds.s] if score @s dke.ds = $y0 dke.ds run tag @s add dke.ds.hi
execute unless entity @e[type=minecraft:marker,tag=dke.ds.hi,limit=1] run return run kill @e[type=minecraft:marker,tag=dke.ds]
function dke:gsp/clear
# marcador fijo del dragon (centro, 12 sobre el suelo)
execute at @n[type=minecraft:marker,tag=dke.ds.hi] run summon minecraft:marker 0 ~22 0 {Tags:["dke.ds","dke.ds.top"]}
kill @e[type=minecraft:marker,tag=dke.ds.s]
tag @s add dke.ds.mark
tag @s add trueEnding_inattack
scoreboard players set $act dke.ds 1
scoreboard players set $t dke.ds 0
scoreboard players set $ph dke.ds 1
scoreboard players set $rd dke.ds 0
scoreboard players set $sp dke.ds 0
scoreboard players set $vn dke.ds 0
scoreboard players set $sg dke.ds 0
scoreboard players set $mt dke.ds 0
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 0.6
