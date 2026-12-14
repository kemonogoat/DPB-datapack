# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
scoreboard players add $k dke.ev 1
execute at @s run tp @s ^ ^ ^0.25
execute at @s unless block ~ ~ ~ #dke:omt_pass run function dke:ev/land
execute if entity @s[tag=dke.ev.f] if score $k dke.ev matches ..7 run function dke:ev/fly_step
