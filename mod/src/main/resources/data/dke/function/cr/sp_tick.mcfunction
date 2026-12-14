# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# v51 SPARK BREEZE (breeze, crv 9, glow negro, sonidos de electricidad de omnitrident). 0-79 (4 s) invulnerable; desde 80 un tridente cada 2 s durante 30 s (15 tridentes, el ultimo a los 640); muere a los 700. Un jugador impactado 3 veces queda en una jaula electrica (cr/sp_cage).
execute if score @s dke.crw matches 0..79 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 0 run function dke:cr/sp_init
execute if score @s dke.crw matches 80 run dpbhook dset invul 0
execute if score @s dke.crw matches 80 run function dke:cr/sp_shot
execute if score @s dke.crw matches 120 run function dke:cr/sp_shot
execute if score @s dke.crw matches 160 run function dke:cr/sp_shot
execute if score @s dke.crw matches 200 run function dke:cr/sp_shot
execute if score @s dke.crw matches 240 run function dke:cr/sp_shot
execute if score @s dke.crw matches 280 run function dke:cr/sp_shot
execute if score @s dke.crw matches 320 run function dke:cr/sp_shot
execute if score @s dke.crw matches 360 run function dke:cr/sp_shot
execute if score @s dke.crw matches 400 run function dke:cr/sp_shot
execute if score @s dke.crw matches 440 run function dke:cr/sp_shot
execute if score @s dke.crw matches 480 run function dke:cr/sp_shot
execute if score @s dke.crw matches 520 run function dke:cr/sp_shot
execute if score @s dke.crw matches 560 run function dke:cr/sp_shot
execute if score @s dke.crw matches 600 run function dke:cr/sp_shot
execute if score @s dke.crw matches 640 run function dke:cr/sp_shot
execute if score @s dke.crw matches 0 run playsound dke:omt.electric1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 84 run playsound dke:omt.electric1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 168 run playsound dke:omt.electric1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 252 run playsound dke:omt.electric1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 336 run playsound dke:omt.electric1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 420 run playsound dke:omt.electric1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 504 run playsound dke:omt.electric1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 588 run playsound dke:omt.electric1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 672 run playsound dke:omt.electric1 hostile @a[distance=..80] ~ ~ ~ 2 1
scoreboard players add @s dke.crw 1
execute store result score @s dke.crh run dpbhook dget health 1
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_hit
execute if score @s dke.crw matches 700.. run function dke:cr/sp_end
# v59: explosion de creeper cargado al acabar la primera recarga
execute if score @s dke.crw matches 79 run function dke:cr/boom
