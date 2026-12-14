# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v200: vuelo del salto: posicion = inicio + recorrido*t/24, mas un arco de 8 bloques de alto (3200*t*(24-t)/576 centesimas); a los 24 ticks cae (sd/to_fall) / ejecutor: global / forzar: /function dke:force/furious_drill
scoreboard players add $t dke.sd 1
scoreboard players operation $jv dke.sd = $jx1 dke.sd
scoreboard players operation $jv dke.sd *= $t dke.sd
scoreboard players operation $jv dke.sd /= $24 dke.sd
scoreboard players operation $jv dke.sd += $jx0 dke.sd
execute store result entity @e[type=minecraft:marker,tag=dke.sd.c,limit=1] Pos[0] double 0.01 run scoreboard players get $jv dke.sd
scoreboard players operation $jv dke.sd = $jz1 dke.sd
scoreboard players operation $jv dke.sd *= $t dke.sd
scoreboard players operation $jv dke.sd /= $24 dke.sd
scoreboard players operation $jv dke.sd += $jz0 dke.sd
execute store result entity @e[type=minecraft:marker,tag=dke.sd.c,limit=1] Pos[2] double 0.01 run scoreboard players get $jv dke.sd
scoreboard players set $ja dke.sd 24
scoreboard players operation $ja dke.sd -= $t dke.sd
scoreboard players operation $ja dke.sd *= $t dke.sd
scoreboard players operation $ja dke.sd *= $3200 dke.sd
scoreboard players operation $ja dke.sd /= $576 dke.sd
scoreboard players operation $jv dke.sd = $jy1 dke.sd
scoreboard players operation $jv dke.sd *= $t dke.sd
scoreboard players operation $jv dke.sd /= $24 dke.sd
scoreboard players operation $jv dke.sd += $jy0 dke.sd
scoreboard players operation $jv dke.sd += $ja dke.sd
execute store result entity @e[type=minecraft:marker,tag=dke.sd.c,limit=1] Pos[1] double 0.01 run scoreboard players get $jv dke.sd
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run dpbvfx puff glow ~ ~ ~ 1.5 1.5 1.5 0 6 2.0 [1.0,0.15,0.3]
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] positioned ^ ^ ^12.9 run dpbvfx puff soul ~ ~ ~ 0.3 0.3 0.3 0.02 3 1 3FD0FF
execute if score $t dke.sd matches 24.. run function dke:sd/to_fall
