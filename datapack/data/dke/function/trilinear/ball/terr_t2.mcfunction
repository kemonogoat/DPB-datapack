# dke:trilinear/ball/terr_t2 (DPB mod 1.0.6, generado) rebote de la bola t2 contra bloques solidos
scoreboard players set #tf ender_tri 0
execute if score #t2dy ender_tri matches 1.. unless block ~ ~1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t2dy ender_tri matches ..-1 unless block ~ ~-1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t2dy ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t2b ender_tri 1
scoreboard players set #tf ender_tri 0
execute if score #t2dx ender_tri matches 1.. unless block ~1.8 ~ ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t2dx ender_tri matches ..-1 unless block ~-1.8 ~ ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t2dx ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t2b ender_tri 1
scoreboard players set #tf ender_tri 0
execute if score #t2dz ender_tri matches 1.. unless block ~ ~ ~1.8 #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t2dz ender_tri matches ..-1 unless block ~ ~ ~-1.8 #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t2dz ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t2b ender_tri 1
