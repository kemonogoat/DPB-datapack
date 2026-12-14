# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFFD9, blanco -> FF2E4D; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v111: un fotograma de una onda. Ejecutor: marcador dke.dvsw. Forzar: /function dke:force/dive_combo
# DPB mod 1.0.2h: la onda la dibuja el mod (/dpbvfx divewave: pixel art por el suelo con cola de colores + anillo vertical que sube); el marcador solo cuenta los fotogramas (el dano y empuje van aparte)
execute if score @s dke.dva matches 0 if entity @s[tag=!dke.dvsw_s] run dpbvfx divewave ~ ~ ~ 2effd9 16 30
execute if score @s dke.dva matches 0 if entity @s[tag=dke.dvsw_s] run dpbvfx divewave ~ ~ ~ 2effd9 9 22
scoreboard players add @s dke.dva 1
# Ultimate v114: onda pequena (dke.dvsw_s, aterrizaje de GRAVITY-SHOCK): solo 8 fotogramas
execute if entity @s[tag=dke.dvsw_s] if score @s dke.dva matches 8.. run kill @s
execute if score @s dke.dva matches 16.. run kill @s
