# Dragon: 5 sonic booms directos a 5 puntos aleatorios cerca del jugador mas lejano. 3 s marcando + 1 s de espera (v38: antes 2 s), dispara en tick 81
execute if score $t dke.f1 matches 1 run function dke:f1/a10_init
execute if score $t dke.f1 matches 1..80 run function dke:f1/drm_part
execute if score $t dke.f1 matches 1..80 run function dke:f1/d5_line
execute if score $t dke.f1 matches 81 run function dke:f1/a10_fire
execute if score $t dke.f1 matches 83.. run function dke:f1/atk_end
