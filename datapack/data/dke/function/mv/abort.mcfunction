scoreboard players set $mvs dke.mv 0
scoreboard players set $mvt dke.mv 0
execute store result score $mvcd dke.mv run random value 160..300
tag @a remove dke.mvh
kill @e[type=minecraft:marker,tag=dke.mvg]
kill @e[type=minecraft:marker,tag=dke.mvp]
tag @e[type=minecraft:ender_dragon,tag=dke.mvd] remove dke.mvd
