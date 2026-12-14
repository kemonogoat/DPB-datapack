# DPB mod 1.0.69: parte de TOWER SONIC (torres)
tag @a remove dke.f1ts
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1ts
kill @e[type=minecraft:marker,tag=dke.f1mark]
execute at @a[tag=dke.f1ts,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1mark"]}
execute as @a[tag=dke.f1ts] at @s run playsound minecraft:entity.warden.sonic_charge hostile @s ~ ~ ~ 2.8 1
playsound minecraft:entity.warden.heartbeat hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1
