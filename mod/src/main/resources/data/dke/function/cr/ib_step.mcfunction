# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v224: un paso de 0,5 del disparo de hielo (sin efectos: el rayo entero lo dibuja cr/ib_go) / ejecutor: proyectil de hielo (marcador) / forzar: /function dke:force/crystal_raid_mob_v {v:1}
execute at @s run tp @s ^ ^ ^0.5
scoreboard players remove @s dke.lsn 1
execute at @s positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..0.5,limit=1] run return run function dke:cr/ib_hit
execute if score @s dke.lsn matches ..0 run return run function dke:cr/ib_stop
function dke:cr/ib_step
