# Ultimate v183: segundo 2,10: aparece el ojo de ender (display dke.si.e) y su interaccion dke.si.ei (cuerpo a cuerpo) 4 bloques sobre el pincho / ejecutor: servidor (si/run) / forzar: automatico
execute as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s positioned ~ ~4 ~ run summon minecraft:item_display ~ ~ ~ {Tags:["dke.si","dke.si.e"],item:{id:"minecraft:ender_eye",count:1},billboard:"center",teleport_duration:1,Glowing:1b,glow_color_override:11550975,brightness:{sky:15,block:15},view_range:4f,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.2f,3.2f,3.2f]}}
execute as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s positioned ~ ~2.55 ~ run summon minecraft:interaction ~ ~ ~ {Tags:["dke.si","dke.si.ei"],width:3f,height:2.9f,response:1b}
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run particle minecraft:reverse_portal ~ ~ ~ 0.6 0.6 0.6 1 120 force
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run playsound minecraft:block.end_portal_frame.fill neutral @a ~ ~ ~ 4 0.6 0.4
