execute if score @s dke.cbw matches 0 run playsound minecraft:entity.blaze.ambient hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.cbw matches 30 run function dke:cb/s_fang
execute if score @s dke.cbw matches 50 run function dke:cb/s_fang
execute if score @s dke.cbw matches 70 run function dke:cb/s_fang
scoreboard players add @s dke.cbw 1
execute if score @s dke.cbw matches 100.. run scoreboard players set @s dke.cba 0
