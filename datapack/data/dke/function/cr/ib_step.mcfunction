# Ultimate v222: tramo del disparo de hielo dibujado con rayos del mod cada 2 bloques (vida 5 para que se note donde acaba); ejecutor: proyectil de hielo (marcador) / forzar: Crystal Raid o Chimera
execute at @s run tp @s ^ ^ ^0.5
scoreboard players remove @s dke.lsn 1
scoreboard players operation $ibk dke.cr = @s dke.lsn
scoreboard players operation $ibk dke.cr %= $4 dke.cr
execute if score $ibk dke.cr matches 0 at @s run function dke:dv/c {c:"beam ~ ~ ~ ^ ^ ^-2.05 8fd8ff 0.45 5"}
execute at @s positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..0.5,limit=1] run return run function dke:cr/ib_hit
execute if score @s dke.lsn matches ..0 run return run function dke:cr/ib_stop
function dke:cr/ib_step
