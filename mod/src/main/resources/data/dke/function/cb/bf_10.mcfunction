execute if score @s dke.cbw matches 0 run playsound minecraft:block.piston.extend hostile @a[distance=..80] ~ ~ ~ 2 0.8
execute if score @s dke.cbw matches 0 run function dke:cb/s_mine
scoreboard players add @s dke.cbw 1
execute if score @s dke.cbn matches 3.. if score @s dke.cbw matches 1.. run scoreboard players set @s dke.cba 0
execute if score @s dke.cbn matches ..2 if score @s dke.cbw matches 61.. run scoreboard players set @s dke.cba 0
