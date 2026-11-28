# Ultimate v155: la perla gira 90 grados sobre su eje vertical (interpolado en 5 ticks; angulo en dke.rpa, de 0 a 720 para que el giro sea continuo) / ejecutor: perla / forzar: automatico (pl_tick)
scoreboard players add @s dke.rpa 90
scoreboard players operation @s dke.rpa %= $720 dke.p1s
execute store result storage dke:p1s pr.a float 0.0174533 run scoreboard players get @s dke.rpa
function dke:p1s/pl_rot with storage dke:p1s pr
