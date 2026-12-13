scoreboard players set $big dke.f1 1
kill @e[type=minecraft:marker,tag=dke.f1bpos]
execute as @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair] at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1bpos"]}
