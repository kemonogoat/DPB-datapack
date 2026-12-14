# DPB mod 1.0.69: parte de SONIC FAN (torres)
# Abanico de 7 sonic booms desde el cristal hacia el marcador del jugador (centro = directo al jugador; resto a +-2,5, +-5 y +-8,5 bloques en Y)
function dke:sfx/sb2
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run summon minecraft:marker ~ ~-8.5 ~ {Tags:["dke.f1off"]}
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run summon minecraft:marker ~ ~-5 ~ {Tags:["dke.f1off"]}
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run summon minecraft:marker ~ ~-2.5 ~ {Tags:["dke.f1off"]}
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run summon minecraft:marker ~ ~0 ~ {Tags:["dke.f1off"]}
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run summon minecraft:marker ~ ~2.5 ~ {Tags:["dke.f1off"]}
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run summon minecraft:marker ~ ~5 ~ {Tags:["dke.f1off"]}
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run summon minecraft:marker ~ ~8.5 ~ {Tags:["dke.f1off"]}
execute as @e[type=minecraft:marker,tag=dke.f1off] facing entity @s feet run function dke:f1/ray_go
kill @e[type=minecraft:marker,tag=dke.f1off]
kill @e[type=minecraft:marker,tag=dke.f1mark]
tag @a remove dke.f1ts
