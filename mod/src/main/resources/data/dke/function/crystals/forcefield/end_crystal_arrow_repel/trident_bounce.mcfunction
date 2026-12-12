tag @s add dke.trident.bounced
execute store result score @s dke.x run data get entity @s Motion[0] 100
execute store result score @s dke.y run data get entity @s Motion[1] 100
execute store result score @s dke.z run data get entity @s Motion[2] 100
scoreboard players set @s dke.temp -1
scoreboard players operation @s dke.x *= @s dke.temp
scoreboard players operation @s dke.y *= @s dke.temp
scoreboard players operation @s dke.z *= @s dke.temp
execute store result entity @s Motion[0] double 0.001 run scoreboard players get @s dke.x
execute store result entity @s Motion[1] double 0.001 run scoreboard players get @s dke.y
execute store result entity @s Motion[2] double 0.001 run scoreboard players get @s dke.z