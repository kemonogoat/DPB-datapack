# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# v51 MINES BLAZE (blaze, crv 10, glow rosado, sonidos de piston). 0-79 invulnerable; una mina bajo el jugador cada 3 s (crw 80,140..1040 = 17 minas, 50 s); a los 1080 desaparece y las minas se quedan 30 s mas.
# v58: sube lentamente
tp @s ~ ~0.015 ~
execute if score @s dke.crw matches 0..79 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 0 run function dke:cr/mb_init
execute if score @s dke.crw matches 80 run dpbhook dset invul 0
execute if score @s dke.crw matches 0 run playsound minecraft:block.piston.extend hostile @a[distance=..80] ~ ~ ~ 2 0.8
execute if score @s dke.crw matches 10 run playsound minecraft:block.piston.contract hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 25 run playsound minecraft:block.piston.extend hostile @a[distance=..80] ~ ~ ~ 2 1.2
execute if score @s dke.crw matches 40 run playsound minecraft:block.piston.contract hostile @a[distance=..80] ~ ~ ~ 2 0.9
execute if score @s dke.crw matches 55 run playsound minecraft:block.piston.extend hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 70 run playsound minecraft:block.piston.contract hostile @a[distance=..80] ~ ~ ~ 2 1.1
execute if score @s dke.crw matches 80 run function dke:cr/mb_mine
execute if score @s dke.crw matches 140 run function dke:cr/mb_mine
execute if score @s dke.crw matches 200 run function dke:cr/mb_mine
execute if score @s dke.crw matches 260 run function dke:cr/mb_mine
execute if score @s dke.crw matches 320 run function dke:cr/mb_mine
execute if score @s dke.crw matches 380 run function dke:cr/mb_mine
execute if score @s dke.crw matches 440 run function dke:cr/mb_mine
execute if score @s dke.crw matches 500 run function dke:cr/mb_mine
execute if score @s dke.crw matches 560 run function dke:cr/mb_mine
execute if score @s dke.crw matches 620 run function dke:cr/mb_mine
execute if score @s dke.crw matches 680 run function dke:cr/mb_mine
execute if score @s dke.crw matches 740 run function dke:cr/mb_mine
execute if score @s dke.crw matches 800 run function dke:cr/mb_mine
execute if score @s dke.crw matches 860 run function dke:cr/mb_mine
execute if score @s dke.crw matches 920 run function dke:cr/mb_mine
execute if score @s dke.crw matches 980 run function dke:cr/mb_mine
execute if score @s dke.crw matches 1040 run function dke:cr/mb_mine
scoreboard players add @s dke.crw 1
execute store result score @s dke.crh run dpbhook dget health 1
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_hit
execute if score @s dke.crw matches 1080.. run function dke:cr/mb_end
