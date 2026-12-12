# dke:bilinear/ball/terr_a5 (DPB mod 1.0.6, generado) rebote de la bola a5 contra bloques solidos
scoreboard players set #tf ender_bil 0
execute if score #a5dy ender_bil matches 1.. unless block ~ ~1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #a5dy ender_bil matches ..-1 unless block ~ ~-1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #tf ender_bil matches 1 run scoreboard players operation #a5dy ender_bil *= #m1 ender_bil
execute if score #tf ender_bil matches 1 run scoreboard players set #a5b ender_bil 1
scoreboard players set #tf ender_bil 0
execute if score #a5dx ender_bil matches 1.. unless block ^1.8 ^ ^ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #a5dx ender_bil matches ..-1 unless block ^-1.8 ^ ^ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #tf ender_bil matches 1 run scoreboard players operation #a5dx ender_bil *= #m1 ender_bil
execute if score #tf ender_bil matches 1 run scoreboard players set #a5b ender_bil 1
