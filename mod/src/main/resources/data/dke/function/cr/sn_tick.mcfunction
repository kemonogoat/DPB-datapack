# v30 SONIC (breeze, crv 4): 840 ticks, 4 ciclos de recarga 118 + rafaga 92 (7 disparos de escopeta de 8 fragmentos). Ejecutor: el breeze.
function dke:cr/sh_track
execute if score @s dke.crw matches 0..117 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 210..327 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 420..537 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 630..747 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 0 run data modify entity @s Glowing set value 1b
execute if score @s dke.crw matches 0 run data modify entity @s Invulnerable set value 1b
execute if score @s dke.crw matches 0 run playsound dke:cr.sonic_charging hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 118 run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 118 run data modify entity @s Invulnerable set value 0b
execute if score @s dke.crw matches 0 run function dke:cr/sh_new
execute if score @s dke.crw matches 118 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1.00
execute if score @s dke.crw matches 122 run function dke:cr/sn_f1
execute if score @s dke.crw matches 128 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.10
execute if score @s dke.crw matches 130 run function dke:cr/sn_f2
execute if score @s dke.crw matches 138 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 0.90
execute if score @s dke.crw matches 142 run function dke:cr/sn_f1
execute if score @s dke.crw matches 148 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.20
execute if score @s dke.crw matches 150 run function dke:cr/sn_f2
execute if score @s dke.crw matches 158 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1.05
execute if score @s dke.crw matches 162 run function dke:cr/sn_f1
execute if score @s dke.crw matches 168 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 0.95
execute if score @s dke.crw matches 170 run function dke:cr/sn_f2
execute if score @s dke.crw matches 178 run playsound dke:cr.sonic_shot_final hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 182 run function dke:cr/sn_f3
execute if score @s dke.crw matches 210 run data modify entity @s Glowing set value 1b
execute if score @s dke.crw matches 210 run data modify entity @s Invulnerable set value 1b
execute if score @s dke.crw matches 210 run playsound dke:cr.sonic_charging hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 328 run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 328 run data modify entity @s Invulnerable set value 0b
execute if score @s dke.crw matches 328 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 0.95
execute if score @s dke.crw matches 332 run function dke:cr/sn_f1
execute if score @s dke.crw matches 338 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.15
execute if score @s dke.crw matches 340 run function dke:cr/sn_f2
execute if score @s dke.crw matches 348 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1.00
execute if score @s dke.crw matches 352 run function dke:cr/sn_f1
execute if score @s dke.crw matches 358 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.05
execute if score @s dke.crw matches 360 run function dke:cr/sn_f2
execute if score @s dke.crw matches 368 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1.10
execute if score @s dke.crw matches 372 run function dke:cr/sn_f1
execute if score @s dke.crw matches 378 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 0.90
execute if score @s dke.crw matches 380 run function dke:cr/sn_f2
execute if score @s dke.crw matches 388 run playsound dke:cr.sonic_shot_final hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 392 run function dke:cr/sn_f3
execute if score @s dke.crw matches 420 run data modify entity @s Glowing set value 1b
execute if score @s dke.crw matches 420 run data modify entity @s Invulnerable set value 1b
execute if score @s dke.crw matches 420 run playsound dke:cr.sonic_charging hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 538 run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 538 run data modify entity @s Invulnerable set value 0b
execute if score @s dke.crw matches 538 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 0.90
execute if score @s dke.crw matches 542 run function dke:cr/sn_f1
execute if score @s dke.crw matches 548 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.20
execute if score @s dke.crw matches 550 run function dke:cr/sn_f2
execute if score @s dke.crw matches 558 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 0.95
execute if score @s dke.crw matches 562 run function dke:cr/sn_f1
execute if score @s dke.crw matches 568 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.10
execute if score @s dke.crw matches 570 run function dke:cr/sn_f2
execute if score @s dke.crw matches 578 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1.00
execute if score @s dke.crw matches 582 run function dke:cr/sn_f1
execute if score @s dke.crw matches 588 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.15
execute if score @s dke.crw matches 590 run function dke:cr/sn_f2
execute if score @s dke.crw matches 598 run playsound dke:cr.sonic_shot_final hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 602 run function dke:cr/sn_f3
execute if score @s dke.crw matches 630 run data modify entity @s Glowing set value 1b
execute if score @s dke.crw matches 630 run data modify entity @s Invulnerable set value 1b
execute if score @s dke.crw matches 630 run playsound dke:cr.sonic_charging hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 748 run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 748 run data modify entity @s Invulnerable set value 0b
execute if score @s dke.crw matches 748 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1.05
execute if score @s dke.crw matches 752 run function dke:cr/sn_f1
execute if score @s dke.crw matches 758 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 0.95
execute if score @s dke.crw matches 760 run function dke:cr/sn_f2
execute if score @s dke.crw matches 768 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1.15
execute if score @s dke.crw matches 772 run function dke:cr/sn_f1
execute if score @s dke.crw matches 778 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.00
execute if score @s dke.crw matches 780 run function dke:cr/sn_f2
execute if score @s dke.crw matches 788 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 0.90
execute if score @s dke.crw matches 792 run function dke:cr/sn_f1
execute if score @s dke.crw matches 798 run playsound dke:cr.sonic_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1.20
execute if score @s dke.crw matches 800 run function dke:cr/sn_f2
execute if score @s dke.crw matches 808 run playsound dke:cr.sonic_shot_final hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 812 run function dke:cr/sn_f3
scoreboard players add @s dke.crw 1
execute store result score @s dke.crh run data get entity @s Health 1
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_hit
execute if score @s dke.crw matches 841.. run function dke:cr/bl_end
# v59: explosion de creeper cargado al acabar la primera recarga
execute if score @s dke.crw matches 117 run function dke:cr/boom
