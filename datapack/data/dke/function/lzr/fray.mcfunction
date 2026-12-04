# Ultimate v100: estela del laser que se desvanece (un punto cada 2 bloques, color de la ronda, tamano $(fs)). Ejecutor: marcador dke.lzr.org, mirando a la zona. Forzar: /function dke:force/blast
scoreboard players add $n dke.lzr 1
$particle minecraft:dust{color:$(fc),scale:$(fs)} ~ ~ ~ 0.15 0.15 0.15 0 1 force @a[distance=..96]
execute if entity @e[type=minecraft:marker,tag=dke.lzr.zone,distance=..2,limit=1] run return 0
execute unless score $n dke.lzr matches 110.. positioned ^ ^ ^2 run function dke:lzr/fray with storage dke:lzr fx
