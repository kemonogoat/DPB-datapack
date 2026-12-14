# DPB mod 1.0.69: parte de SCULK VERTICAL (torres)
tag @a remove dke.f1ts
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1ts
kill @e[type=minecraft:marker,tag=dke.f1rm]
execute as @a[tag=dke.f1ts] at @s run function dke:f1/rm_spawn
# DPB mod 1.0.17: el mod traza los circulos; acaban en el tick 25 / ejecutor: cristal torre / forzar: /function dke:force/cp/t15
execute at @e[type=minecraft:marker,tag=dke.f1rm] positioned over motion_blocking run dpbvfx fx sculkmark ~ ~ ~ ~ ~1 ~ 1fc8c0 2.6 30
execute as @a[tag=dke.f1ts] at @s run playsound minecraft:entity.warden.sonic_charge hostile @s ~ ~ ~ 2.8 1
