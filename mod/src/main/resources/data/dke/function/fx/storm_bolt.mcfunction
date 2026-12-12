execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb"]}
execute in minecraft:the_end run spreadplayers 0 0 6 34 false @e[type=minecraft:marker,tag=dke.stb]
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.stb] at @s unless entity @a[distance=..7,limit=1] unless entity @e[tag=dke.seqmob,distance=..9,limit=1] unless entity @e[type=minecraft:ender_dragon,tag=dke.seqd,distance=..9,limit=1] run summon minecraft:lightning_bolt ~ ~ ~
kill @e[type=minecraft:marker,tag=dke.stb]
