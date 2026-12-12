# Ultimate v195: el rayo nace en el centro y se abre hasta su orbita en ~3 s (radio dke.hzr en decimas: r1 +2/tick hasta 130, r2 +5 hasta 300, r3 +8 hasta 490, DPB mod 1.0.35: r4 +11 hasta 690), girando ya a la velocidad de su fila; al llegar quita dke.hzg y sigue el arm normal / ejecutor: brazo dke.hz_arm (en el centro) / forzar: function dke:dragons/thunder_dragon/reset_hazards en Chaos Prison
execute if entity @s[tag=dke.hz_r1] run scoreboard players add @s dke.hzr 2
execute if entity @s[tag=dke.hz_r2] run scoreboard players add @s dke.hzr 5
execute if entity @s[tag=dke.hz_r3] run scoreboard players add @s dke.hzr 8
execute if entity @s[tag=dke.hz_r4] run scoreboard players add @s dke.hzr 11
execute if entity @s[tag=dke.hz_r1] if score @s dke.hzr matches 130.. run tag @s add dke.hzok
execute if entity @s[tag=dke.hz_r2] if score @s dke.hzr matches 300.. run tag @s add dke.hzok
execute if entity @s[tag=dke.hz_r3] if score @s dke.hzr matches 490.. run tag @s add dke.hzok
execute if entity @s[tag=dke.hz_r4] if score @s dke.hzr matches 690.. run tag @s add dke.hzok
execute if entity @s[tag=dke.hz_r1] run scoreboard players operation @s dke.hzang += $hi1 dke.f1
execute if entity @s[tag=dke.hz_r2] run scoreboard players operation @s dke.hzang += $hi2 dke.f1
execute if entity @s[tag=dke.hz_r3] run scoreboard players operation @s dke.hzang += $hi3 dke.f1
execute if entity @s[tag=dke.hz_r4] run scoreboard players operation @s dke.hzang += $hi4 dke.f1
scoreboard players operation @s dke.hzang %= $36000 dke.f1
execute store result entity @s Rotation[0] float 0.01 run scoreboard players get @s dke.hzang
scoreboard players operation #id dke.hzid = @s dke.hzid
execute as @e[type=minecraft:item_display,tag=dke.hazard] if score @s dke.hzid = #id dke.hzid run tag @s add dke.hzcur
execute store result storage dke:hz r double 0.1 run scoreboard players get @s dke.hzr
execute at @s run function dke:tick_entities/hazards/arm_tp with storage dke:hz
# chispa de fuego en el rayo mientras se abre
execute at @e[type=minecraft:item_display,tag=dke.hzcur,limit=1] positioned over motion_blocking run particle minecraft:flame ~ ~0.3 ~ 0.3 0.3 0.3 0.04 4 force
execute if entity @s[tag=dke.hzok] run tag @e[type=minecraft:item_display,tag=dke.hzcur] remove dke.hzg
tag @e[type=minecraft:item_display,tag=dke.hzcur] remove dke.hzcur
execute if entity @s[tag=dke.hzok] run tag @s remove dke.hzg
tag @s remove dke.hzok
