# Ultimate v172: VIENTO: una rafaga avanza 0,9 bloques/tick dejando una estela fina (nube + ceniza blanca) que se curva poco a poco y al final se enrosca en un remolino pequeno; dura 26 ticks / ejecutor: marcador dke.rwg / forzar: Set of Fools ($p1s 1..3)
scoreboard players add @s dke.rpt 1
particle minecraft:cloud ~ ~ ~ 0 0 0 0 1 force @a[distance=..110]
particle minecraft:white_ash ^ ^ ^-0.45 0.05 0.05 0.05 0 2 force @a[distance=..110]
particle minecraft:white_ash ^ ^ ^0.45 0.05 0.05 0.05 0 2 force @a[distance=..110]
execute if score @s dke.rpt matches ..17 run tp @s ^ ^ ^0.9 ~2 ~
execute if score @s dke.rpt matches 18.. run tp @s ^ ^0.08 ^0.55 ~24 ~
execute if score @s dke.rpt matches 26.. run kill @s
