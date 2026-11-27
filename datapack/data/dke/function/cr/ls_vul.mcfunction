execute store result score @s dke.crh run data get entity @s Health 1
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_die
scoreboard players add @s dke.crw 1
execute if score @s dke.crw matches 1..199 run particle minecraft:dust{color:[0.95,0.05,0.05],scale:1.2} ~ ~1 ~ 0.4 0.6 0.4 0 3 force
execute if score @s dke.crw matches 200.. run function dke:cr/ls_heal
