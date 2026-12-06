# Ultimate v211: EYE DASH: un punto de la ruta ($rc 1 rojo = apuntando, 2 morado = fijada); se corta donde no hay suelo en 3 bloques / ejecutor: rueda (posicion = suelo de la ruta) / forzar: /function dke:force/eye_dash
scoreboard players add $n dke.edh 1
execute if block ~ ~-0.5 ~ #dke:osl_soft if block ~ ~-1.5 ~ #dke:osl_soft if block ~ ~-2.5 ~ #dke:osl_soft run return 0
execute if score $rc dke.edh matches 1 run particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.3} ~ ~0.15 ~ 0.25 0 0.25 0 2 force @a[distance=..96]
execute if score $rc dke.edh matches 2 run particle minecraft:dust{color:[0.8,0.2,1.0],scale:1.3} ~ ~0.15 ~ 0.25 0 0.25 0 2 force @a[distance=..96]
execute if score $n dke.edh matches ..80 positioned ^ ^ ^1 run function dke:edh/rt_step
