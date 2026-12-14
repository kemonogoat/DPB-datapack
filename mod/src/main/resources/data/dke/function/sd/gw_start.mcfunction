# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v133: rayo de gateway propio de SOUL DRILL: guarda el bloque en el hueco $(i) (x 0..47, y 2, z 1) y pone el end_gateway 2 bloques bajo el suelo. Ejecutor: punta de la grieta (en el suelo). Forzar: /function dke:force/soul_drill
# DPB mod 1.0.6: nunca un end_gateway sobre la fuente/portal de salida (radio 11 del centro)
execute if predicate dke:near_fountain run return 0
scoreboard players add $gwi dke.sd 1
scoreboard players operation $gwi dke.sd %= $48 dke.sd
execute store result storage dke:sd g.i int 1 run scoreboard players get $gwi dke.sd
execute positioned ~ ~-2 ~ align xyz run function dke:sd/gw_place with storage dke:sd g
