# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.42: ojo hijo de una rueda rota (vuelve el reparto de Ultimate v214): item_display vacio (lo dibuja el mod, spin eye) que sale hacia el lado a 0.7 por tick con un salto de 0.5, rebota (edh/e_bounce) y forma la rueda de nivel $l (edh/e_stop) / ejecutor: rueda que se rompe (posicion = salida, rotacion = direccion) / forzar: /dpbhook chest eye y dejarse golpear 3 veces
summon minecraft:item_display ~ ~ ~ {Tags:["dke.edh.e","dke.edh.en"],teleport_duration:1,view_range:8f,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.2f,1.2f,1.2f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:marker ^ ^ ^0.7 {Tags:["dke.edh.tmp"]}
execute as @e[type=minecraft:item_display,tag=dke.edh.en,limit=1] run function dke:edh/e_kid2
kill @e[type=minecraft:marker,tag=dke.edh.tmp]
dpbvfx spin @e[type=minecraft:item_display,tag=dke.edh.e] eye 1.4 2ce0a8 14
playsound minecraft:entity.ender_eye.launch hostile @a[distance=..64] ~ ~ ~ 2 0.8
