# Ultimate v190: dibuja la figura vertical (x2) cada 3 ticks; las partes aparecen de una en una (p0 en el tick 20, p9 en el 38) / ejecutor: marcador dke.cpc (rotado hacia el jugador) / forzar: automatico (s3 20-232)
scoreboard players operation #m dke.p1s = $p1i dke.p1s
scoreboard players set #c dke.p1s 3
scoreboard players operation #m dke.p1s %= #c dke.p1s
execute unless score #m dke.p1s matches 2 run return 0
execute if score $p1i dke.p1s matches 20.. run function dke:p1s/cf/p0
execute if score $p1i dke.p1s matches 22.. run function dke:p1s/cf/p1
execute if score $p1i dke.p1s matches 24.. run function dke:p1s/cf/p2
execute if score $p1i dke.p1s matches 26.. run function dke:p1s/cf/p3
execute if score $p1i dke.p1s matches 28.. run function dke:p1s/cf/p4
execute if score $p1i dke.p1s matches 30.. run function dke:p1s/cf/p5
execute if score $p1i dke.p1s matches 32.. run function dke:p1s/cf/p6
execute if score $p1i dke.p1s matches 34.. run function dke:p1s/cf/p7
execute if score $p1i dke.p1s matches 36.. run function dke:p1s/cf/p8
execute if score $p1i dke.p1s matches 38.. run function dke:p1s/cf/p9
execute if score $p1i dke.p1s matches 20..40 run playsound minecraft:block.amethyst_block.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.2 0.3
