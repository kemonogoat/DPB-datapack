# DPB mod 1.0.69: parte de SONIC BOOM x5 (Chaos Prison)
tag @a remove dke.f1ds
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1ds
kill @e[type=minecraft:marker,tag=dke.f1drm]
execute as @a[tag=dke.f1ds] at @s run function dke:f1/drm_spawn
execute as @a[tag=dke.f1ds] at @s run playsound minecraft:entity.warden.sonic_charge hostile @s ~ ~ ~ 2.8 1
