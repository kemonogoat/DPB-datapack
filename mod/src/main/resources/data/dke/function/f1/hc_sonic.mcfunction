# Escopeta warden en bucle: 3 s marcando + 1 s de espera, dispara en 81, reinicia en 83
scoreboard players add $hs dke.f1 1
execute if score $hs dke.f1 matches 1 run function dke:f1/a10_init
execute if score $hs dke.f1 matches 1..80 run function dke:f1/drm_part
execute if score $hs dke.f1 matches 1..80 run function dke:f1/d5_line
execute if score $hs dke.f1 matches 81 run function dke:f1/a10_fire
execute if score $hs dke.f1 matches 83.. run scoreboard players set $hs dke.f1 0
