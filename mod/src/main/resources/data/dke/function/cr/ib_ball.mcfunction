# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v222: esfera de hielo = orbe azul con nucleo blanco cada 2 ticks (continuo) + chispas cada 4; ejecutor: proyectil de hielo detenido / forzar: Crystal Raid o Chimera
# esfera pequena de las particulas del proyectil durante 20 ticks (1 s); se puede tocar. Al acabar vuelve a salir hacia el jugador
scoreboard players add @s dke.lst 1
# DPB mod 1.0.5: esfera de hielo = proyectil pixelado BLUE SWIFT (estilo 1; el marcador se refresca cada tick) / forzar: /function dke:force/crystal_raid_mob_v {v:1}
function dke:dv/c {c:"pshot @s 1 0.9"}
scoreboard players operation $ibk dke.cr = @s dke.lst
scoreboard players operation $ibk dke.cr %= $4 dke.cr
execute if score $ibk dke.cr matches 1 run function dke:dv/c {c:"flash ~ ~ ~ 8fd8ff 2.4 4"}
execute if score $ibk dke.cr matches 1 run function dke:dv/c {c:"flash ~ ~ ~ ffffff 1.0 4"}
execute if score $ibk dke.cr matches 3 run function dke:dv/c {c:"flash ~ ~ ~ 8fd8ff 2.4 4"}
execute if score $ibk dke.cr matches 3 run function dke:dv/c {c:"flash ~ ~ ~ ffffff 1.0 4"}
execute if score $ibk dke.cr matches 1 run function dke:dv/c {c:"sparks ~ ~ ~ dff4ff 3 0.12 10"}
execute positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..0.8,limit=1] run return run function dke:cr/ib_hit
execute if score @s dke.lst matches 1..16 run function dke:cr/ib_aim
execute if score @s dke.lst matches 20.. run function dke:cr/ib_refire
