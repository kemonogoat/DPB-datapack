# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v206: OBSIDIAN DISK 25 % mas grande (8.75 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v203: crea el disco: 2 cuadrados de 7x7, obsidiana y obsidiana llorosa girada 45 grados (estrella de 8 puntas); nacen con escala 0 (osl/grow los abre) / ejecutor: centro del disco / forzar: /function dke:force/obsidian_disk
summon minecraft:block_display ~ ~ ~ {Tags:["dke.osl.d","dke.osl.s0"],Rotation:[0f,0f],block_state:{Name:"minecraft:obsidian"},teleport_duration:1,view_range:8f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["dke.osl.d","dke.osl.s1"],Rotation:[45f,0f],block_state:{Name:"minecraft:crying_obsidian"},teleport_duration:1,view_range:8f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
particle minecraft:reverse_portal ~ ~ ~ 4 0.5 4 0.3 200 force @a[distance=..128]
particle minecraft:explosion ~ ~ ~ 1 0.2 1 0 4 force @a[distance=..128]
