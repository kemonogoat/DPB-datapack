# DPB mod 1.0.69: parte de GOLDEN SPEAR (Prime)
# Ejecutor: lanza en espera, en su posicion. 20 ticks (1 s) flotando y cae
scoreboard players add @s dke.gsp 1
# Ultimate v122: marca dorada en el suelo donde caera. Forzar: /function dke:force/golden_spear
# DPB mod 1.0.28: la marca del suelo es de lineas del mod (circulo, cruz que gira y flechas). Ejecutor: lanza en espera. Forzar: /dpb attack golden_spear
execute if score $m2 dke.gsp matches 1 run dpbvfx lines mark ~ ~ ~ 2 0 FFB43D 3
execute if score @s dke.gsp matches 20.. run return run function dke:gsp/fall
execute if score $m2 dke.gsp matches 0 run function dke:gsp/full
