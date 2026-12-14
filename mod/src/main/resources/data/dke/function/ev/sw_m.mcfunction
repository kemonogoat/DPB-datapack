# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFFD9, blanco -> FF2E4D; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# ejecutor: marcador de la onda negra (en su posicion). Igual que trueEnding root2 del dive, particulas negras en vez de rosas/chispas.
scoreboard players add @s dke.evt 1
execute at @s positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air positioned ~ ~.2 ~ run tp @s ~ ~ ~
execute at @s if predicate true_ending:chance/33_percent if predicate dke:chance/50 run dpbvfx puff glow ^ ^ ^ .5 .05 .5 0 1 1.2 [0.0,0.0,0.0]
execute at @s if predicate true_ending:chance/33_percent run dpbvfx puff smoke ^ ^ ^ .5 .05 .5 0 1 0.6 3A3A3A
execute if score @s dke.evt matches 1..20 at @s run tp @s ^ ^ ^1
execute if score @s dke.evt matches 20.. at @s run dpbvfx puff smoke ~ ~ ~ 0 0 0 0 1 0.6 FF778B
execute if score @s dke.evt matches 20.. run kill @s
