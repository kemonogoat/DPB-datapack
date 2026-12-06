# Ultimate v210: PRUEBA de la regeneracion: hace la copia si no existe y pone una TNT real (rompe bloques) 3 bloques delante del jugador; los bloques vuelven 20 s despues de explotar / ejecutor: jugador en el End / forzar: /function dke:force/regen_tnt
execute unless score $bk dke.rg matches 1 unless score $job dke.rg matches 1.. run function dke:rg/bk_start
execute at @s rotated ~ 0 positioned ^ ^ ^3 run summon minecraft:tnt ~ ~ ~ {fuse:100}
tellraw @s {"text":"TNT real: explota en 5 s, los bloques vuelven 20 s despues","color":"light_purple"}
