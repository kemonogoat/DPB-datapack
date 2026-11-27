# Ultimate v93 RAIN AMETHYST (Prime, id 29): amatista que brota del suelo (la animan ra/tick y se borra a los 2 s). Ejecutor: marker del centro, posicion = suelo. Forzar: /function dke:force/rain_amethyst
summon minecraft:block_display ~ ~ ~ {Tags:["dke.ra.s","dke.ra.sp"],block_state:{Name:"minecraft:amethyst_cluster"},brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1f,-2.5f,-1f],scale:[2f,2.5f,2f]}}
particle minecraft:block{block_state:"minecraft:amethyst_block"} ~ ~0.3 ~ 0.4 0.2 0.4 0 8 force @a[distance=..96]
