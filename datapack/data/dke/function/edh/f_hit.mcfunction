# DPB mod 1.0.16: tras el tercer golpe (volcan, edh/f_hit3) la rueda sigue corriendo / ejecutor: rueda dke.edh.f / forzar: /function dke:force/furious_eye_dash
# Ultimate v216: FURIOUS EYE DASH: choque de la rueda furiosa: 1o explosion de creeper, 2o de creeper cargado (frena, salta 10 bloques, rebota y vuelve a cargar: edh/f_air); 3o mini volcan con 3 cargas magicas (edh/v_new) y se rompe / ejecutor: rueda dke.edh.w (dke.edh.f) / forzar: /function dke:force/furious_eye_dash
execute if entity @s[tag=dke.edh.h3] run return 0
execute if entity @s[tag=dke.edh.h2] run return run function dke:edh/f_hit3
execute if entity @s[tag=dke.edh.h1] run summon minecraft:creeper ~ ~-2.6 ~ {Fuse:0s,ignited:1b,powered:1b,NoAI:1b,Silent:1b,Invulnerable:1b,Tags:["dke.edh.cr"]}
execute unless entity @s[tag=dke.edh.h1] run summon minecraft:creeper ~ ~-2.6 ~ {Fuse:0s,ignited:1b,NoAI:1b,Silent:1b,Invulnerable:1b,Tags:["dke.edh.cr"]}
execute if entity @s[tag=dke.edh.h1] run tag @s add dke.edh.h2
tag @s add dke.edh.h1
scoreboard players set @s dke.edh 6
scoreboard players set @s dke.edht 0
scoreboard players set @s dke.fmx 0
scoreboard players set @s dke.fmz 0
scoreboard players set @s dke.fmvy 127
execute store result score @s dke.fmy run data get entity @s Pos[1] 100
playsound minecraft:item.mace.smash_ground_heavy hostile @a[distance=..64] ~ ~ ~ 1.5 0.7
particle minecraft:block{block_state:"minecraft:crying_obsidian"} ~ ~ ~ 1.5 1.5 1.5 0.3 60 force @a[distance=..96]
