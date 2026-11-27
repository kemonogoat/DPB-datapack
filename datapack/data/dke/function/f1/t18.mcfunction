# Torre: 3 veces, 5 puntos de warden en el suelo alrededor del jugador (sin estar encima). Siguen su movimiento 2 s y luego se quedan fijos; dispara desde el suelo en el tick 61 de cada ciclo (ciclo 61 ticks, igual que t15)
execute if score $tt dke.f1 matches 1 run function dke:f1/t18_init
execute if score $tt dke.f1 matches 2..40 run function dke:f1/t18_follow
execute if score $tt dke.f1 matches 1..60 run function dke:f1/rm_part
execute if score $tt dke.f1 matches 61 run function dke:f1/t15_fire
execute if score $tt dke.f1 matches 62 run function dke:f1/t18_init
execute if score $tt dke.f1 matches 63..101 run function dke:f1/t18_follow
execute if score $tt dke.f1 matches 62..121 run function dke:f1/rm_part
execute if score $tt dke.f1 matches 122 run function dke:f1/t15_fire
execute if score $tt dke.f1 matches 123 run function dke:f1/t18_init
execute if score $tt dke.f1 matches 124..162 run function dke:f1/t18_follow
execute if score $tt dke.f1 matches 123..182 run function dke:f1/rm_part
execute if score $tt dke.f1 matches 183 run function dke:f1/t15_fire
execute if score $tt dke.f1 matches 185.. run function dke:f1/tower_end
