# dke:bilinear/ball/terr_a10 (DPB mod 1.0.6, generado) rebote de la bola a10 contra bloques solidos
scoreboard players set #tf ender_bil 0
execute if score #a10dy ender_bil matches 1.. unless block ~ ~1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #a10dy ender_bil matches ..-1 unless block ~ ~-1.8 ~ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #tf ender_bil matches 1 run scoreboard players operation #a10dy ender_bil *= #m1 ender_bil
execute if score #tf ender_bil matches 1 run scoreboard players set #a10b ender_bil 1
scoreboard players set #tf ender_bil 0
execute if score #a10dx ender_bil matches 1.. unless block ^1.8 ^ ^ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #a10dx ender_bil matches ..-1 unless block ^-1.8 ^ ^ #dke:nonsolid run scoreboard players set #tf ender_bil 1
execute if score #tf ender_bil matches 1 run scoreboard players operation #a10dx ender_bil *= #m1 ender_bil
execute if score #tf ender_bil matches 1 run scoreboard players set #a10b ender_bil 1
