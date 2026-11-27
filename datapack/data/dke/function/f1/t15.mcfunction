# Torre: 5 sonic booms verticales desde el suelo. 3 s marcando 5 puntos aleatorios cerca del jugador mas lejano (sin apuntarlo), dispara en tick 61 [v39: espera -1 s]
execute if score $tt dke.f1 matches 1 run function dke:f1/t15_init
execute if score $tt dke.f1 matches 1..60 run function dke:f1/rm_part
execute if score $tt dke.f1 matches 61 run function dke:f1/t15_fire
execute if score $tt dke.f1 matches 63.. run function dke:f1/tower_end
