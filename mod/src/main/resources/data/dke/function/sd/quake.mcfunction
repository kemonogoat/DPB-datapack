# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v135: un trozo de end stone del suelo salta y vuelve a caer (temblor). Ejecutor: marcador dke.sd.g. Forzar: /function dke:force/soul_drill
summon minecraft:block_display ~ ~ ~ {Tags:["dke.sd.q","dke.sd.qn"],block_state:{Name:"minecraft:end_stone"},teleport_duration:1,view_range:4f,transformation:{translation:[-0.4f,-0.4f,-0.4f],left_rotation:[0f,0f,0f,1f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:block_display,tag=dke.sd.qn] store result entity @s Rotation[0] float 1 run random value 0..359
execute store result score $r dke.sd run random value 3..7
execute if score $r dke.sd matches 3 as @e[type=minecraft:block_display,tag=dke.sd.qn] at @s run tp @s ^ ^ ^3
execute if score $r dke.sd matches 4 as @e[type=minecraft:block_display,tag=dke.sd.qn] at @s run tp @s ^ ^ ^4
execute if score $r dke.sd matches 5 as @e[type=minecraft:block_display,tag=dke.sd.qn] at @s run tp @s ^ ^ ^5
execute if score $r dke.sd matches 6 as @e[type=minecraft:block_display,tag=dke.sd.qn] at @s run tp @s ^ ^ ^6
execute if score $r dke.sd matches 7 as @e[type=minecraft:block_display,tag=dke.sd.qn] at @s run tp @s ^ ^ ^7
execute as @e[type=minecraft:block_display,tag=dke.sd.qn] at @s positioned over motion_blocking run tp @s ~ ~-0.3 ~
scoreboard players set @e[type=minecraft:block_display,tag=dke.sd.qn] dke.sdi 0
tag @e[type=minecraft:block_display,tag=dke.sd.qn] remove dke.sd.qn
