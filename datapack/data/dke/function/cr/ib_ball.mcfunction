# Ultimate v221: esfera de hielo = orbe y chispas del mod cada 4 ticks; ejecutor: proyectil de hielo detenido / forzar: Crystal Raid o Chimera
# esfera pequena de las particulas del proyectil durante 20 ticks (1 s); se puede tocar. Al acabar vuelve a salir hacia el jugador
scoreboard players add @s dke.lst 1
scoreboard players operation $ibk dke.cr = @s dke.lst
scoreboard players operation $ibk dke.cr %= $4 dke.cr
execute if score $ibk dke.cr matches 1 run function dke:dv/c {c:"flash ~ ~ ~ 8fd8ff 1.8 6"}
execute if score $ibk dke.cr matches 1 run function dke:dv/c {c:"sparks ~ ~ ~ dff4ff 3 0.12 10"}
execute positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..0.8,limit=1] run return run function dke:cr/ib_hit
execute if score @s dke.lst matches 1..16 run function dke:cr/ib_aim
execute if score @s dke.lst matches 20.. run function dke:cr/ib_refire
