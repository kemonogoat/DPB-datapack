# Ultimate v210: REGENERACION DEL TERRENO: tick: avanza la copia/limpieza, crea la copia al empezar Chaos Prison o Prime (tras la isla yerma), sigue los cristales del End y la TNT y cuenta los 20 s de cada zona rota / ejecutor: servidor (desde compat/phase_tick, nunca se pausa) / forzar: /function dke:force/regen_tnt
execute if score $job dke.rg matches 1.. run function dke:rg/job
execute unless score $bk dke.rg matches 1 unless score $job dke.rg matches 1.. unless score $st dke.isl matches 1.. if entity @e[type=minecraft:ender_dragon,scores={dke.phase=1..4},limit=1] run function dke:rg/bk_start
execute unless score $bk dke.rg matches 1 run return 0
execute in minecraft:the_end positioned 0 64 0 as @e[type=minecraft:end_crystal,tag=!dke.rgk,distance=..160] at @s run function dke:rg/c_new
execute as @e[type=minecraft:marker,tag=dke.rgc] run function dke:rg/c_tick
execute in minecraft:the_end positioned 0 64 0 as @e[type=minecraft:tnt,distance=..160] at @s run function dke:rg/tnt
execute as @e[type=minecraft:marker,tag=dke.rgr] run function dke:rg/r_tick
