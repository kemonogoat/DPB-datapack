# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ejecutor: lanza en espera, en su posicion. 20 ticks (1 s) flotando y cae
scoreboard players add @s dke.gsp 1
# Ultimate v122: marca dorada en el suelo donde caera. Forzar: /function dke:force/golden_spear
execute if score $m2 dke.gsp matches 1 positioned over motion_blocking run function dke:vfx/gr_2 {c:"[1.0,0.82,0.2]",s:1.3}
execute if score $m2 dke.gsp matches 1 run dpbvfx shape glow 1.4 1 [1.0,1.0,0.7] 0,0.2,0
execute if score @s dke.gsp matches 20.. run return run function dke:gsp/fall
execute if score $m2 dke.gsp matches 0 run function dke:gsp/full
