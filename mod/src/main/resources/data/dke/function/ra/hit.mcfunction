# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF3DCF, blanco -> 3DFF6E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v93: igual, pero lo llama ra/wave una sola vez por jugador aunque este en varias zonas. Ejecutor: jugador. Forzar: /function dke:force/rain_amethyst
# Ultimate v91 RAIN AMETHYST (Prime, id 29): amatista bajo el jugador: 40 de dano tipo mob_attack del dragon (suena el golpe de jugador; armadura y proteccion lo reducen). Ejecutor: jugador golpeado, en su posicion. Forzar: /function dke:force/rain_amethyst
summon minecraft:block_display ~ ~ ~ {Tags:["dke.ra.s","dke.ra.sp"],block_state:{Name:"minecraft:amethyst_cluster"},brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1f,-2.5f,-1f],scale:[2f,2.5f,2f]}}
dpbvfx shape shard 1 0 E036B6 0,0.3,0,0.4,0.3,0.4,0,30
playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..48] ~ ~ ~ 1.5 0.7
damage @s 40 minecraft:mob_attack by @e[type=minecraft:ender_dragon,tag=dke.ra.mark,limit=1]
