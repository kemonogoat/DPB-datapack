# v43 BLAZE FANG (blaze, crv 6, sonido de blaze por defecto, glow gris oscuro): 0-59 invulnerable (3 s). Rafaga de 7 lineas de illagerinvasion:invoker_fangs hacia el jugador, una por segundo (ticks 60..180); recarga de 4 s con sonidos de blaze (181-259, invulnerable); segunda rafaga de 7 lineas (260..380). Termina en 500.
function dke:cr/sh_track
execute if score @s dke.crw matches 0..59 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 181..259 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 0 run function dke:cr/sh_new
execute if score @s dke.crw matches 0 run data modify entity @s Glowing set value 1b
execute if score @s dke.crw matches 0 run data modify entity @s Invulnerable set value 1b
execute if score @s dke.crw matches 0 run playsound minecraft:entity.blaze.ambient hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 30 run playsound minecraft:entity.blaze.burn hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 60 run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 60 run data modify entity @s Invulnerable set value 0b
execute if score @s dke.crw matches 181 run data modify entity @s Glowing set value 1b
execute if score @s dke.crw matches 181 run data modify entity @s Invulnerable set value 1b
execute if score @s dke.crw matches 185 run playsound minecraft:entity.blaze.ambient hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 205 run playsound minecraft:entity.blaze.burn hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 225 run playsound minecraft:entity.blaze.ambient hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 245 run playsound minecraft:entity.blaze.burn hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 260 run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 260 run data modify entity @s Invulnerable set value 0b
execute if score @s dke.crw matches 60 run function dke:cr/fg_line
execute if score @s dke.crw matches 80 run function dke:cr/fg_line
execute if score @s dke.crw matches 100 run function dke:cr/fg_line
execute if score @s dke.crw matches 120 run function dke:cr/fg_line
execute if score @s dke.crw matches 140 run function dke:cr/fg_line
execute if score @s dke.crw matches 160 run function dke:cr/fg_line
execute if score @s dke.crw matches 180 run function dke:cr/fg_line
execute if score @s dke.crw matches 260 run function dke:cr/fg_line
execute if score @s dke.crw matches 280 run function dke:cr/fg_line
execute if score @s dke.crw matches 300 run function dke:cr/fg_line
execute if score @s dke.crw matches 320 run function dke:cr/fg_line
execute if score @s dke.crw matches 340 run function dke:cr/fg_line
execute if score @s dke.crw matches 360 run function dke:cr/fg_line
execute if score @s dke.crw matches 380 run function dke:cr/fg_line
scoreboard players add @s dke.crw 1
execute store result score @s dke.crh run data get entity @s Health 1
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_hit
execute if score @s dke.crw matches 500.. run function dke:cr/fg_end
# v59: explosion de creeper cargado al acabar la primera recarga
execute if score @s dke.crw matches 59 run function dke:cr/boom
