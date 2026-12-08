# dke:trilinear/ball/terr_t1 (DPB mod 1.0.6, generado) rebote de la bola t1 contra bloques solidos
scoreboard players set #tf ender_tri 0
execute if score #t1dy ender_tri matches 1.. unless block ~ ~1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t1dy ender_tri matches ..-1 unless block ~ ~-1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t1dy ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t1b ender_tri 1
scoreboard players set #tf ender_tri 0
execute if score #t1dx ender_tri matches 1.. unless block ~1.8 ~ ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t1dx ender_tri matches ..-1 unless block ~-1.8 ~ ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t1dx ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t1b ender_tri 1
scoreboard players set #tf ender_tri 0
execute if score #t1dz ender_tri matches 1.. unless block ~ ~ ~1.8 #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t1dz ender_tri matches ..-1 unless block ~ ~ ~-1.8 #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t1dz ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t1b ender_tri 1
