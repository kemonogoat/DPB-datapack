# dke:trilinear/ball/terr_t7 (DPB mod 1.0.6, generado) rebote de la bola t7 contra bloques solidos
scoreboard players set #tf ender_tri 0
execute if score #t7dy ender_tri matches 1.. unless block ~ ~1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t7dy ender_tri matches ..-1 unless block ~ ~-1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t7dy ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t7b ender_tri 1
scoreboard players set #tf ender_tri 0
execute if score #t7dx ender_tri matches 1.. unless block ~1.8 ~ ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t7dx ender_tri matches ..-1 unless block ~-1.8 ~ ~ #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t7dx ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t7b ender_tri 1
scoreboard players set #tf ender_tri 0
execute if score #t7dz ender_tri matches 1.. unless block ~ ~ ~1.8 #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #t7dz ender_tri matches ..-1 unless block ~ ~ ~-1.8 #dke:nonsolid run scoreboard players set #tf ender_tri 1
execute if score #tf ender_tri matches 1 run scoreboard players operation #t7dz ender_tri *= #m1 ender_tri
execute if score #tf ender_tri matches 1 run scoreboard players set #t7b ender_tri 1
