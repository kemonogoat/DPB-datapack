# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v211: EYE DASH: ojo en el aire: avanza con su velocidad, gravedad 0.06/tick (maximo 1.5), gira; al tocar un bloque rebota (e_bounce); en el vacio se acaba el ataque / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
scoreboard players add @s dke.edht 1
dpbvfx puff glow ~ ~ ~ 0.1 0.1 0.1 0 2 1.2 [0.2,0.9,0.6]
dpbvfx puff portal ~ ~ ~ 0.1 0.1 0.1 0.02 2 1 C060FF
scoreboard players operation @s dke.fmx += @s dke.fmvx
scoreboard players operation @s dke.fmy += @s dke.fmvy
scoreboard players operation @s dke.fmz += @s dke.fmvz
scoreboard players remove @s dke.fmvy 6
execute if score @s dke.fmvy matches ..-151 run scoreboard players set @s dke.fmvy -150
execute store result entity @s Pos[0] double 0.01 run scoreboard players get @s dke.fmx
execute store result entity @s Pos[1] double 0.01 run scoreboard players get @s dke.fmy
execute store result entity @s Pos[2] double 0.01 run scoreboard players get @s dke.fmz
execute at @s run tp @s ~ ~ ~ ~25 0
execute at @s unless block ~ ~ ~ #dke:osl_soft run function dke:edh/e_bounce
execute if score @s dke.edht matches 200.. at @s run function dke:edh/e_stop
execute if entity @s[y=-200,dy=200] run kill @s
