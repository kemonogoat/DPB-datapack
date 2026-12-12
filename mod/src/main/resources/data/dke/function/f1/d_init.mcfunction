tag @a remove dke.f1ds
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1ds
kill @e[type=minecraft:marker,tag=dke.f1dmark]
execute at @a[tag=dke.f1ds,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1dmark"]}
execute as @a[tag=dke.f1ds] at @s run playsound minecraft:entity.warden.sonic_charge hostile @s ~ ~ ~ 2.8 1
playsound minecraft:entity.warden.heartbeat hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1
