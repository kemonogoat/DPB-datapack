execute as @e[type=minecraft:marker,tag=dke.bq,distance=..0.3] run scoreboard players set @s dke.bq 400
execute unless entity @e[type=minecraft:marker,tag=dke.bq,distance=..0.3,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.bq","dke.bq.new"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.bq.new,distance=..0.3] dke.bq 400
tag @e[type=minecraft:marker,tag=dke.bq.new,distance=..0.3] remove dke.bq.new
