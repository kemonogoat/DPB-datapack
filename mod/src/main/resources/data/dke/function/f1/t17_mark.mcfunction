# DPB mod 1.0.69: parte de SCULK VERTICAL x5 (torres)
# DPB mod 1.0.5: punteria del sonic boom vertical: ya no sigue al jugador: cada 10 ticks la marca salta a un punto al azar
# (hasta 6 bloques) junto a un jugador al azar; el ultimo salto es en el tick 40 del ciclo y se queda quieta 20 ticks hasta
# el disparo (tick 60) / ejecutor: cristal torre (f1/t17) / forzar: /function dke:force/cp/t17
scoreboard players operation $r17 dke.f1 = $tt dke.f1
scoreboard players remove $r17 dke.f1 1
scoreboard players set $60 dke.f1 60
scoreboard players operation $r17 dke.f1 %= $60 dke.f1
execute if score $r17 dke.f1 matches 0 run function dke:f1/t17_pick
execute if score $r17 dke.f1 matches 10 run function dke:f1/t17_pick
execute if score $r17 dke.f1 matches 20 run function dke:f1/t17_pick
execute if score $r17 dke.f1 matches 30 run function dke:f1/t17_pick
execute if score $r17 dke.f1 matches 39 run function dke:f1/t17_pick
function dke:f1/tline
