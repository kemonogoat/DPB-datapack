execute if score @s dke.cbw matches 0 run playsound minecraft:item.trident.return hostile @a[distance=..80] ~ ~ ~ 2.8 1
execute if score @s dke.cbw matches 30 run function dke:cr/sp_shot
execute if score @s dke.cbw matches 70 run function dke:cr/sp_shot
execute if score @s dke.cbw matches 110 run function dke:cr/sp_shot
scoreboard players add @s dke.cbw 1
execute if score @s dke.cbw matches 150.. run scoreboard players set @s dke.cba 0
