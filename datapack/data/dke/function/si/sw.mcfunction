# Ultimate v182: onda expansiva en el aire tras la explosion: fotograma $t-341 de 32 (si/sw/w0..w31, radio hasta 108) / ejecutor: servidor (si/run, t 341-372) / forzar: automatico
scoreboard players operation #w dke.si = $t dke.si
scoreboard players remove #w dke.si 341
execute store result storage dke:si w int 1 run scoreboard players get #w dke.si
execute if score #w dke.si matches 0 as @e[type=minecraft:marker,tag=dke.si.x] at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @a ~ ~ ~ 20 0.6 1
execute if score #w dke.si matches 0 as @e[type=minecraft:marker,tag=dke.si.x] at @s run playsound minecraft:entity.warden.sonic_boom hostile @a ~ ~ ~ 20 0.5 1
execute if score #w dke.si matches 4 as @a[predicate=dke:music_zone] at @s run playsound minecraft:entity.generic.explode hostile @s ~ ~ ~ 1 0.5 1
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run function dke:si/sw_go with storage dke:si
