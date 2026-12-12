particle minecraft:dust{color:[0.55,0.85,1.0],scale:1.4} ~ ~ ~ 0.25 0.25 0.25 0 4 force @a[distance=..128]
particle minecraft:snowflake ~ ~ ~ 0.3 0.3 0.3 0.01 3 force @a[distance=..64]
execute if score @s dke.cbw matches 20.. run scoreboard players set @s dke.cba 1
