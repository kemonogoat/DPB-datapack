# DPB mod 1.0.69: parte de SCULK VERTICAL x5 (torres)
# DPB mod 1.0.5: la marca del sonic boom vertical salta a un punto al azar (radio 6, sobre el suelo) junto a un jugador al azar / ejecutor: cristal torre (f1/t17_mark) / forzar: /function dke:force/cp/t17
tag @a remove dke.f1ts
tag @r[gamemode=!spectator,predicate=dke:dragon_lair] add dke.f1ts
execute unless entity @e[type=minecraft:marker,tag=dke.f1mark,limit=1] at @a[tag=dke.f1ts,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1mark"]}
execute at @a[tag=dke.f1ts,limit=1] run spreadplayers ~ ~ 0 6 false @e[type=minecraft:marker,tag=dke.f1mark]
execute as @e[type=minecraft:marker,tag=dke.f1mark] at @s positioned over motion_blocking run tp @s ~ ~ ~
execute as @a[tag=dke.f1ts] at @s run playsound minecraft:block.sculk_sensor.clicking hostile @s ~ ~ ~ 1.2 1.4
