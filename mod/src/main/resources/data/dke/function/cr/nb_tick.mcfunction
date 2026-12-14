# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# v49 NECROBREEZE (breeze, crv 8, glow morado). 0-79 (4 s): cargando, invulnerable, siseo de creeper. 80: explosion de creeper cargado + aparece la magic charge grande encima. Desde ahi es vulnerable (2 golpes, al morir se va la carga). Esqueleto wither cada 7 s (crw 220,360,500,640,780 = 35 s tras la carga); a los 782 el breeze muere.
# v58: sube lentamente
tp @s ~ ~0.015 ~
# v59: la magic charge sube con el breeze
execute as @e[type=minecraft:item_display,tag=dke.cr.nc,distance=..8] at @s run tp @s ~ ~0.015 ~
execute if score @s dke.crw matches 0..82 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 0 run function dke:cr/nb_init
execute if score @s dke.crw matches 40 run playsound minecraft:entity.creeper.primed hostile @a[distance=..80] ~ ~ ~ 2 0.8
execute if score @s dke.crw matches 80 run function dke:cr/nb_boom
execute if score @s dke.crw matches 83 run dpbhook dset invul 0
execute if score @s dke.crw matches 81.. run function dke:cr/nb_cyc
scoreboard players add @s dke.crw 1
execute store result score @s dke.crh run dpbhook dget health 1
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_hit
execute if score @s dke.crw matches 782.. run function dke:cr/nb_end
