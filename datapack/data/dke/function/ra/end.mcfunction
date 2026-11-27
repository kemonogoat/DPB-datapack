# Ultimate v93: el cluster de los 3 centros desaparece. Ejecutor: cualquiera. Forzar: /function dke:force/rain_amethyst
# Ultimate v91 RAIN AMETHYST (Prime, id 29): fin: el cluster desaparece y el dragon queda libre (tambien desde p2/sq_reset). Ejecutor: cualquiera. Forzar: /function dke:force/rain_amethyst
execute at @e[type=minecraft:marker,tag=dke.ra.c] run particle minecraft:block{block_state:"minecraft:amethyst_block"} ~ ~1 ~ 1.5 1.5 1.5 0 60 force @a[distance=..160]
execute at @e[type=minecraft:marker,tag=dke.ra.c] run playsound minecraft:block.amethyst_block.break hostile @a[distance=..96] ~ ~ ~ 2 0.5
function dke:ra/clean
execute as @e[type=minecraft:ender_dragon,tag=dke.ra.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.ra.mark] remove dke.ra.mark
scoreboard players set $raa dke.ra 0
scoreboard players set $rat dke.ra 0
