# dke:trilinear/ball/terr_t8 (DPB mod 1.0.6, generado) rebote de la bola t8 contra bloques solidos
scoreboard players set #tf ender_tri 0
execute if score #t8dy ender_tri matches 1.. unless block ~ ~1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t8dy ender_tri matches ..-1 unless block ~ ~-1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t8dy ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t8b ender_tri 1
scoreboard players set #tf ender_tri 0
execute if score #t8dx ender_tri matches 1.. unless block ~1.8 ~ ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t8dx ender_tri matches ..-1 unless block ~-1.8 ~ ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t8dx ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t8b ender_tri 1
scoreboard players set #tf ender_tri 0
execute if score #t8dz ender_tri matches 1.. unless block ~ ~ ~1.8 #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t8dz ender_tri matches ..-1 unless block ~ ~ ~-1.8 #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t8dz ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t8b ender_tri 1
