# Ultimate v119: LIBRERIA: un paso de vfx/sight. Ejecutor: punto de la mira.
scoreboard players add $sn dke.sq 1
$particle minecraft:dust{color:$(c),scale:0.7} ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
execute unless block ~ ~ ~ #true_ending:air run return 0
$execute if score $sn dke.sq matches ..24 positioned ^ ^ ^2 run function dke:vfx/sight_s {c:"$(c)"}
