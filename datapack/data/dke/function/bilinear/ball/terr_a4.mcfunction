# dke:bilinear/ball/terr_a4 (DPB mod 1.0.6, generado) rebote de la bola a4 contra bloques solidos
scoreboard players set #tf ender_bil 0
execute if score #a4dy ender_bil matches 1.. unless block ~ ~1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #a4dy ender_bil matches ..-1 unless block ~ ~-1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #tf ender_bil matches 1 run scoreboard players operation #a4dy ender_bil *= #m1 ender_bil
execute if score #tf ender_bil matches 1 run scoreboard players set #a4b ender_bil 1
scoreboard players set #tf ender_bil 0
execute if score #a4dx ender_bil matches 1.. unless block ^1.8 ^ ^ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #a4dx ender_bil matches ..-1 unless block ^-1.8 ^ ^ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #tf ender_bil matches 1 run scoreboard players operation #a4dx ender_bil *= #m1 ender_bil
execute if score #tf ender_bil matches 1 run scoreboard players set #a4b ender_bil 1
