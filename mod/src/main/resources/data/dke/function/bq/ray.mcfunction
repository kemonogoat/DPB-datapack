# avanza 0,05 bloques hasta el primer bloque que no sea reemplazable (el recien colocado, al estar mas cerca que el bloque de apoyo)
scoreboard players add $k dke.bq 1
execute unless block ~ ~ ~ #minecraft:replaceable run return run function dke:bq/mark
execute if score $k dke.bq matches ..130 positioned ^ ^ ^0.05 run function dke:bq/ray
