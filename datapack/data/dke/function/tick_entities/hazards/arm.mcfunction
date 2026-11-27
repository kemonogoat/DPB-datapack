# Brazo (marker en el centro): mueve SU rayo en orbita circular. Angulo guardado en centesimas de grado (dke.hzang); velocidad/sentido desde f1/hz_speed ($hi1..3).
# Radios: r1 13, r2 30, r3 49 (si se cambian, cambiarlos tambien en thunder_dragon/summon_hazards).
execute unless entity @s[tag=dke.hz_i] store result score @s dke.hzang run data get entity @s Rotation[0] 100
tag @s add dke.hz_i
execute if entity @s[tag=dke.hz_r1] positioned ^ ^ ^13 run tag @e[type=minecraft:item_display,tag=dke.hazard,distance=..4,limit=1,sort=nearest] add dke.hzcur
execute if entity @s[tag=dke.hz_r2] positioned ^ ^ ^30 run tag @e[type=minecraft:item_display,tag=dke.hazard,distance=..4,limit=1,sort=nearest] add dke.hzcur
execute if entity @s[tag=dke.hz_r3] positioned ^ ^ ^49 run tag @e[type=minecraft:item_display,tag=dke.hazard,distance=..4,limit=1,sort=nearest] add dke.hzcur
execute if entity @s[tag=dke.hz_r1] run scoreboard players operation @s dke.hzang += $hi1 dke.f1
execute if entity @s[tag=dke.hz_r2] run scoreboard players operation @s dke.hzang += $hi2 dke.f1
execute if entity @s[tag=dke.hz_r3] run scoreboard players operation @s dke.hzang += $hi3 dke.f1
scoreboard players operation @s dke.hzang %= $36000 dke.f1
execute store result entity @s Rotation[0] float 0.01 run scoreboard players get @s dke.hzang
execute if entity @s[tag=dke.hz_r1] positioned ^ ^ ^13 run tp @e[type=minecraft:item_display,tag=dke.hzcur] ~ ~ ~
execute if entity @s[tag=dke.hz_r2] positioned ^ ^ ^30 run tp @e[type=minecraft:item_display,tag=dke.hzcur] ~ ~ ~
execute if entity @s[tag=dke.hz_r3] positioned ^ ^ ^49 run tp @e[type=minecraft:item_display,tag=dke.hzcur] ~ ~ ~
tag @e[type=minecraft:item_display,tag=dke.hzcur] remove dke.hzcur
