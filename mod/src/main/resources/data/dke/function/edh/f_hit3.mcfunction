# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.37: arreglada (no cargaba: "fire" no es un comando; ahora dpbhook ignite 120 = 6 s ardiendo). DPB mod 1.0.34: tercer choque de la rueda FURIOSA: erupcion de fuego (VFX lines flare, sin volcan de bloques) que quema y empuja, y
# la rueda se rompe / ejecutor: rueda dke.edh.f / forzar: /dpbhook chest feye y dejarse golpear 3 veces
tag @s add dke.edh.h3
execute positioned ~ ~-2.6 ~ run dpbvfx lines flare ~ ~ ~ 12 2.2 FF5A00 22
execute positioned ~ ~-2.6 ~ run dpbvfx lines blast ~ ~1 ~ 0.6 0 FF6A1A 20
execute positioned ~ ~-2.6 ~ run playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 3 0.6
execute positioned ~ ~-2.6 ~ run playsound minecraft:item.firecharge.use hostile @a[distance=..64] ~ ~ ~ 3 0.5
execute positioned ~ ~-2.6 ~ as @a[gamemode=!spectator,distance=..4.5] run function dke:edh/hit {d:16}
execute positioned ~ ~-2.6 ~ as @a[gamemode=!spectator,distance=..4.5] run dpbhook ignite 120
tag @a remove dke.edh.ph
function dke:edh/split_fx
tag @s add dke.edh.x
