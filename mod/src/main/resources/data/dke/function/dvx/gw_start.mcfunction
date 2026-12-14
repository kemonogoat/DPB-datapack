# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# Ultimate v112: rayo del impacto: pone un end_gateway "recien nacido" (Age 100 = rayo en su punto mas alto que va bajando, como los atajos del End) enterrado 2 bloques bajo el impacto, guardando antes el bloque original en un hueco del vacio (x 0..15, y 2, z 0). Ejecutor: impacto, posicion: primer aire sobre el suelo. Forzar: /function dke:force/dive_combo
# DPB mod 1.0.6: nunca un end_gateway sobre la fuente/portal de salida (radio 11 del centro)
execute if predicate dke:near_fountain run return 0
scoreboard players add $gwi dke.sq 1
scoreboard players set $16 dke.sq 16
scoreboard players operation $gwi dke.sq %= $16 dke.sq
execute store result storage dke:dvx g.i int 1 run scoreboard players get $gwi dke.sq
execute positioned ~ ~-2 ~ align xyz run function dke:dvx/gw_place with storage dke:dvx g
