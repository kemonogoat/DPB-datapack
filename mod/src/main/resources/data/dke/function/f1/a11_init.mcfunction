# DPB mod 1.0.69: parte de TOWER BEACONS (Chaos Prison)
scoreboard players set $big dke.f1 1
kill @e[type=minecraft:marker,tag=dke.f1bpos]
execute as @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair] at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1bpos"]}
