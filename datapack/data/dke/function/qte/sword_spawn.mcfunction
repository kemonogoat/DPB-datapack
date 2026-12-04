# Ultimate v139: en el suelo: guarda la altura ($gy x100), crea la espada 12 bloques arriba y la interaccion (clic derecho). Ejecutor: marcador dke.qs.g. Forzar: /function dke:qte/test_sword
tag @s remove dke.qs.n
execute store result score $gy dke.qs run data get entity @s Pos[1] 100
summon minecraft:item_display ~ ~12 ~ {Tags:["dke.qs","dke.qs.f","dke.qs.n"],item:{id:"minecraft:diamond_sword",count:1},item_display:"none",teleport_duration:1,transformation:{left_rotation:[0f,0f,-0.9239f,0.3827f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2f,2f,2f]}}
execute as @e[type=minecraft:item_display,tag=dke.qs.n,limit=1] run function dke:qte/sword_init
summon minecraft:interaction ~ ~ ~ {Tags:["dke.qs","dke.qs.i"],width:1.2f,height:2.2f,response:1b}
