# v233: al romperse los cristales aparecen un FRAGMENTO DE ECO (azul) y una ESTRELLA DEL NETHER (blanca) a ambos lados del punto donde estara la galaxia oscura, 2 bloques por debajo de la marca. Ejecutor: en el marcador dke.p1tgt (se llama en s2, p1q=1).
scoreboard players set $oang dke.p1s 0
scoreboard players set $oy dke.p1s -200
scoreboard players set $k10 dke.p1s 10
scoreboard players set $k300 dke.p1s 300
scoreboard players set $k2600 dke.p1s 2600
scoreboard players set $or dke.p1s 3000
kill @e[type=minecraft:item_display,tag=dke.p1orb]
summon minecraft:item_display ~ ~-2 ~ {Tags:["dke.p1s","dke.p1orb","dke.p1sh"],item:{id:"minecraft:echo_shard",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:1,view_range:3f,glow_color_override:4235519,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:item_display ~ ~-2 ~ {Tags:["dke.p1s","dke.p1orb","dke.p1ns"],item:{id:"minecraft:nether_star",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:1,view_range:3f,glow_color_override:16777215,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[4f,4f,4f],right_rotation:[0f,0f,0f,1f]}}
function dke:p1s/orb_move
