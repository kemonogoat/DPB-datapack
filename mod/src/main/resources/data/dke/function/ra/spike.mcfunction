# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF3DCF, blanco -> 3DFF6E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v93 RAIN AMETHYST (Prime, id 29): amatista que brota del suelo (la animan ra/tick y se borra a los 2 s). Ejecutor: marker del centro, posicion = suelo. Forzar: /function dke:force/rain_amethyst
summon minecraft:block_display ~ ~ ~ {Tags:["dke.ra.s","dke.ra.sp"],block_state:{Name:"minecraft:amethyst_cluster"},brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1f,-2.5f,-1f],scale:[2f,2.5f,2f]}}
dpbvfx shape shard 1 0 E036B6 0,0.3,0,0.4,0.2,0.4,0,8
