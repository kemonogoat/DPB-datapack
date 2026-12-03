# Ultimate v190: efectos del ojo durante la intro: absorbe particulas, anillo cada 20 ticks y chispas al final (desde el tick 190) / ejecutor: ojo dke.p1star / forzar: automatico (s3)
particle minecraft:reverse_portal ~ ~ ~ 0.8 0.8 0.8 0.04 5 force @a[distance=..200]
particle minecraft:portal ~ ~ ~ 1.5 1.5 1.5 1.2 6 force @a[distance=..200]
scoreboard players operation #m dke.p1s = $p1i dke.p1s
scoreboard players operation #m dke.p1s %= $20 dke.p1s
execute if score #m dke.p1s matches 0 run function dke:p1s/eye_ring
execute if score $p1i dke.p1s matches 190.. run particle minecraft:electric_spark ~ ~ ~ 1.5 1.5 1.5 0.1 6 force @a[distance=..200]
execute if score $p1i dke.p1s matches 190.. run particle minecraft:end_rod ~ ~ ~ 1.5 1.5 1.5 0.02 3 force @a[distance=..200]
