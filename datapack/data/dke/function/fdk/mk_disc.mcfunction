# Ultimate v207: crea el disco $(i): 2 cuadrados (obsidiana dke.fdk.s0 y llorosa dke.fdk.s1 girada 45) a escala 0 / ejecutor: global (posicion del centro) / forzar: /function dke:force/furious_disk
$summon minecraft:block_display ~ ~ ~ {Tags:["dke.fdk.d","dke.fdk.d$(i)","dke.fdk.s0"],Rotation:[0f,0f],block_state:{Name:"minecraft:obsidian"},brightness:{sky:15,block:15},teleport_duration:1,view_range:8f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
$summon minecraft:block_display ~ ~ ~ {Tags:["dke.fdk.d","dke.fdk.d$(i)","dke.fdk.s1"],Rotation:[45f,0f],block_state:{Name:"minecraft:crying_obsidian"},brightness:{sky:15,block:15},teleport_duration:1,view_range:8f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
particle minecraft:reverse_portal ~ ~ ~ 4 0.5 4 0.3 150 force @a[distance=..128]
particle minecraft:flame ~ ~ ~ 3 0.3 3 0.05 60 force @a[distance=..128]
particle minecraft:explosion ~ ~ ~ 1 0.2 1 0 3 force @a[distance=..128]
