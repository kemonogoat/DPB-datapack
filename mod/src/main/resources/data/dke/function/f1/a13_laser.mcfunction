# DPB mod 1.0.69: parte de HYPERCHARGE (CP) (Chaos Prison)
scoreboard players add $hl dke.f1 1
function dke:f1/hc_skull
function dke:f1/hc_sonic
# v40: laseres 1 y 2: al acabar el disparo (bosstime 2570+) el siguiente empieza ya en 2251 (salta subida y carga/recarga)
execute if score $hl dke.f1 matches 10.. if score $k dke.f1 matches 1..2 if score @s trueEnding_bosstime matches 2570..2574 run function dke:f1/a13_next
execute if score $hl dke.f1 matches 10.. if score $k dke.f1 matches 3 if score @s trueEnding_bosstime matches 219 run function dke:f1/a13_finish
execute if score $hl dke.f1 matches 2400.. run function dke:f1/a13_finish
