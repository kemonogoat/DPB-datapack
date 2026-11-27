tag @a remove dke.f1ts
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1ts
kill @e[type=minecraft:marker,tag=dke.f1rm]
execute as @a[tag=dke.f1ts] at @s run function dke:f1/rm_spawn
execute as @a[tag=dke.f1ts] at @s run playsound minecraft:entity.warden.sonic_charge hostile @s ~ ~ ~ 2.8 1
