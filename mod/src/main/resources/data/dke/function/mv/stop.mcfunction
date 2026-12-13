# sin dragon de Prime (o reinicio): limpia. Solo quita trueEnding_inattack si el dash lo habia puesto
execute if score $mvs dke.mv matches 1.. run tag @e[type=minecraft:ender_dragon,tag=dke.mvd] remove trueEnding_inattack
scoreboard players set $mvs dke.mv 0
scoreboard players set $mvt dke.mv 0
tag @a remove dke.mvh
kill @e[type=minecraft:marker,tag=dke.mvg]
kill @e[type=minecraft:marker,tag=dke.mvp]
tag @e[type=minecraft:ender_dragon,tag=dke.mvd] remove dke.mvd
