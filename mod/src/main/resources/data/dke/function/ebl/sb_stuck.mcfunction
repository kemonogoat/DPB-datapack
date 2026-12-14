# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v146: espada clavada: tiembla 1 vez al clavarse y al final se deshace en particulas. Ejecutor: item_display dke.ebl.sbs. Forzar: /function dke:force/ender_blade y acertar el QTE
execute if score @s dke.ebx matches 2 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.88f,0.475f],right_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],translation:[0f,0f,0f]}}
execute if score @s dke.ebx matches 4 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.9239f,0.3827f],right_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],translation:[0f,0f,0f]}}
execute if score @s dke.ebx matches 40.. run dpbvfx shape portal 1 0 00E5FF 0,0,0,0.3,0.8,0.3,0.02,6
