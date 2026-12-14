# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
# v296: ronda 1: marca 1 s (hasta $skm=20) + espera 1 s, disparo en $skf=40. Rondas 2-5: marca 0,1 s ($skm=2) tras el disparo anterior + espera 1 s, disparo en $skf=22.
# SHOCKTRAIN en curso ($ska >= 1), cada tick desde p2/sched. $skc = reloj de la ronda: 0 marca, 1-20 el dragon MARCA al jugador (la marca lo sigue 1 s), 21-39 espera de 1 s con la marca fija, 40 disparo. $skr = ronda 1-5 (6 = acabando)
scoreboard players add $skc dke.sk 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.sk.mark,limit=1] run return run function dke:sk/end
# en la ronda 1 el origen sigue al dragon hasta disparar
execute if score $skr dke.sk matches 1 run tp @e[type=minecraft:marker,tag=dke.sk.o,limit=1] @e[type=minecraft:ender_dragon,tag=dke.sk.mark,limit=1]
execute if score $skr dke.sk matches ..5 unless entity @e[type=minecraft:marker,tag=dke.sk.m,limit=1] run return run function dke:sk/end
execute if score $skr dke.sk matches ..5 if score $skc dke.sk matches 1.. if score $skc dke.sk <= $skm dke.sk run function dke:sk/follow
scoreboard players operation $sk2 dke.sk = $skc dke.sk
scoreboard players operation $sk2 dke.sk %= $2 dke.sk
# aviso cada 2 ticks: bordes blancos de la franja actual + circulo blanco en la marca
execute if score $skr dke.sk matches ..5 if score $skc dke.sk matches 1.. if score $skc dke.sk < $skf dke.sk if score $sk2 dke.sk matches 0 run function dke:sk/tele
# v295: la marca del disparo anterior sigue visible hasta que se dispara el siguiente
execute if entity @e[type=minecraft:marker,tag=dke.sk.po,limit=1] if score $sk2 dke.sk matches 0 run function dke:sk/pl
scoreboard players operation $sk14 dke.sk = $skf dke.sk
scoreboard players remove $sk14 dke.sk 14
# Ultimate v120: carga antes de disparar. Forzar: /function dke:force/shocktrain
execute if score $skr dke.sk matches ..5 if score $skc dke.sk >= $sk14 dke.sk if score $skc dke.sk < $skf dke.sk as @e[type=minecraft:marker,tag=dke.sk.o,limit=1] at @s run function dke:sk/charge
execute if score $skr dke.sk matches ..5 if score $skc dke.sk = $skf dke.sk run function dke:sk/fire
execute if score $skr dke.sk matches 6.. if score $skc dke.sk matches 30.. run function dke:sk/end
