# DPB mod 1.0.20: particulas de obsidiana cambiadas por polvo morado (la rueda ya no es de bloques) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v216: FURIOUS EYE DASH: rebote de la rueda furiosa en el suelo; tras 3 rebotes o si va lenta se posa y vuelve a cargar / ejecutor: rueda dke.edh.w / forzar: /function dke:force/furious_eye_dash
scoreboard players set @s dke.fmx 0
scoreboard players operation @s dke.fmvy *= #m55 dke.edh
scoreboard players operation @s dke.fmvy /= #100 dke.edh
scoreboard players add @s dke.fmz 1
execute at @s run playsound minecraft:block.basalt.break hostile @a[distance=..64] ~ ~ ~ 2 0.6
execute at @s run particle minecraft:dust{color:[0.85,0.35,1.0],scale:1.2} ~ ~-3 ~ 1.2 0.2 1.2 0.2 30 force @a[distance=..96]
execute if score @s dke.fmz matches 3.. run return run function dke:edh/f_land
execute if score @s dke.fmvy matches ..25 run function dke:edh/f_land
