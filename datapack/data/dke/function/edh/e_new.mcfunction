# Ultimate v215: los ojos salen mas separados: 0.7 por tick hacia el lado (unos 14 bloques) / ejecutor: rueda que se rompe / forzar: /function dke:force/eye_dash
# Ultimate v214: ojo de ender que suelta una rueda rota: sale hacia el lado (rotacion actual) con 0.3 por tick y un salto de 0.5, rebota y forma la rueda de nivel $l / ejecutor: rueda que se rompe (posicion = salida, rotacion = direccion) / forzar: /function dke:force/eye_dash
summon minecraft:item_display ~ ~ ~ {Tags:["dke.edh.e","dke.edh.en"],item:{id:"minecraft:ender_eye",count:1},teleport_duration:1,view_range:8f,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.2f,1.2f,1.2f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:marker ^ ^ ^0.7 {Tags:["dke.edh.tmp"]}
execute as @e[type=minecraft:item_display,tag=dke.edh.en,limit=1] run function dke:edh/e_new2
kill @e[type=minecraft:marker,tag=dke.edh.tmp]
playsound minecraft:entity.ender_eye.launch hostile @a[distance=..64] ~ ~ ~ 2 0.8
