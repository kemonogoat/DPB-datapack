# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v132: lanza un bloque de obsidiana en arco en direccion y fuerza al azar (cae a 5, 8 u 11 bloques). Ejecutor: marcador dke.sd.g. Forzar: /function dke:force/soul_drill
summon minecraft:block_display ~ ~1 ~ {Tags:["dke.sd.p","dke.sd.pn"],block_state:{Name:"minecraft:obsidian"},teleport_duration:1,view_range:4f,transformation:{translation:[-0.3f,-0.3f,-0.3f],left_rotation:[0f,0f,0f,1f],scale:[0.6f,0.6f,0.6f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:block_display,tag=dke.sd.pn] store result entity @s Rotation[0] float 1 run random value 0..359
execute store result score $r dke.sd run random value 1..3
execute if score $r dke.sd matches 1 run tag @e[type=minecraft:block_display,tag=dke.sd.pn] add dke.sd.s1
execute if score $r dke.sd matches 2 run tag @e[type=minecraft:block_display,tag=dke.sd.pn] add dke.sd.s2
execute if score $r dke.sd matches 3 run tag @e[type=minecraft:block_display,tag=dke.sd.pn] add dke.sd.s3
scoreboard players set @e[type=minecraft:block_display,tag=dke.sd.pn] dke.sd 0
tag @e[type=minecraft:block_display,tag=dke.sd.pn] remove dke.sd.pn
playsound minecraft:block.stone.break hostile @a[distance=..32] ~ ~ ~ 1 0.5
