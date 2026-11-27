# Ultimate v133: se hunde a lo largo del eje inclinado; grieta cada tick. Antes v132: taladrado (400 ticks): se hunde 3 bloques, sonido de taladro y bloques rotos, chispas; grieta hacia el jugador cada 4 ticks; lanza bloques cada 8 ticks. Al acabar o con sd/stop (futuro QTE) termina. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s run tp @s ^ ^ ^0.008
function dke:sd/crack
scoreboard players operation $m dke.sd = $t dke.sd
scoreboard players operation $m dke.sd %= $4 dke.sd
execute if score $m dke.sd matches 1 run function dke:sd/snd
execute if score $m dke.sd matches 3 run function dke:sd/snd
scoreboard players operation $m dke.sd = $t dke.sd
scoreboard players operation $m dke.sd %= $8 dke.sd
execute if score $m dke.sd matches 2 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run function dke:sd/throw
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~0.3 ~ 0.6 0.1 0.6 0.25 6 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run particle minecraft:soul ~ ~0.6 ~ 1 0.3 1 0.02 1 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run particle minecraft:crit ~ ~0.4 ~ 0.6 0.1 0.6 0.4 3 force @a[distance=..96]
execute if score $t dke.sd matches 400.. run function dke:sd/stop
