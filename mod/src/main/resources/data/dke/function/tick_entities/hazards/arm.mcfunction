# Brazo (marker en el centro): mueve SU rayo en orbita circular. Angulo guardado en centesimas de grado (dke.hzang); velocidad/sentido desde f1/hz_speed ($hi1..3).
# Radios: r1 13, r2 30, r3 49, r4 69 (DPB mod 1.0.35: r4 nuevo / ejecutor: brazo dke.hz_arm / forzar: reset_hazards en Chaos Prison) (si se cambian, cambiarlos tambien en thunder_dragon/summon_hazards).
execute unless entity @s[tag=dke.hz_i] store result score @s dke.hzang run data get entity @s Rotation[0] 100
tag @s add dke.hz_i
# Ultimate v195: mientras el rayo se abre desde el centro va por arm_grow (busca su rayo por dke.hzid) / ejecutor: brazo dke.hz_arm / forzar: function dke:dragons/thunder_dragon/reset_hazards en Chaos Prison
execute if entity @s[tag=dke.hzg] run return run function dke:tick_entities/hazards/arm_grow
# DPB mod 1.0: con el dragon liberado los rayos los mueve el mod (dpb.ai.dragon.ChaosRays: arcos al azar por la isla) / ejecutor: brazo dke.hz_arm / forzar: function dke:force/free_dragon en Chaos Prison
execute if entity @e[type=minecraft:ender_dragon,tag=dke.freed,limit=1] run return 0
execute if entity @s[tag=dke.hz_r1] positioned ^ ^ ^13 run tag @e[type=minecraft:item_display,tag=dke.hazard,tag=!dke.hzg,distance=..4,limit=1,sort=nearest] add dke.hzcur
execute if entity @s[tag=dke.hz_r2] positioned ^ ^ ^30 run tag @e[type=minecraft:item_display,tag=dke.hazard,tag=!dke.hzg,distance=..4,limit=1,sort=nearest] add dke.hzcur
execute if entity @s[tag=dke.hz_r4] positioned ^ ^ ^69 run tag @e[type=minecraft:item_display,tag=dke.hazard,tag=!dke.hzg,distance=..4,limit=1,sort=nearest] add dke.hzcur
execute if entity @s[tag=dke.hz_r3] positioned ^ ^ ^49 run tag @e[type=minecraft:item_display,tag=dke.hazard,tag=!dke.hzg,distance=..4,limit=1,sort=nearest] add dke.hzcur
execute if entity @s[tag=dke.hz_r1] run scoreboard players operation @s dke.hzang += $hi1 dke.f1
execute if entity @s[tag=dke.hz_r2] run scoreboard players operation @s dke.hzang += $hi2 dke.f1
execute if entity @s[tag=dke.hz_r3] run scoreboard players operation @s dke.hzang += $hi3 dke.f1
execute if entity @s[tag=dke.hz_r4] run scoreboard players operation @s dke.hzang += $hi4 dke.f1
scoreboard players operation @s dke.hzang %= $36000 dke.f1
execute store result entity @s Rotation[0] float 0.01 run scoreboard players get @s dke.hzang
execute if entity @s[tag=dke.hz_r1] positioned ^ ^ ^13 run tp @e[type=minecraft:item_display,tag=dke.hzcur] ~ ~ ~
execute if entity @s[tag=dke.hz_r2] positioned ^ ^ ^30 run tp @e[type=minecraft:item_display,tag=dke.hzcur] ~ ~ ~
execute if entity @s[tag=dke.hz_r4] positioned ^ ^ ^69 run tp @e[type=minecraft:item_display,tag=dke.hzcur] ~ ~ ~
execute if entity @s[tag=dke.hz_r3] positioned ^ ^ ^49 run tp @e[type=minecraft:item_display,tag=dke.hzcur] ~ ~ ~
tag @e[type=minecraft:item_display,tag=dke.hzcur] remove dke.hzcur
