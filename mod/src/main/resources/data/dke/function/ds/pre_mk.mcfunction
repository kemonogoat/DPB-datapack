# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# Ejecutor: dragon. El marcador del kanji queda 7 bloques sobre el dragon (el glifo ocupa 14 de alto) y mirando al jugador mas cercano.
tag @s add trueEnding_inattack
summon minecraft:marker ~ ~7 ~ {Tags:["dke.ds.kj"]}
execute as @n[type=minecraft:marker,tag=dke.ds.kj] at @s if entity @p[predicate=dke:dragon_lair,gamemode=!spectator] run tp @s ~ ~ ~ facing entity @p[predicate=dke:dragon_lair,gamemode=!spectator] feet
execute as @n[type=minecraft:marker,tag=dke.ds.kj] run data modify entity @s Rotation[1] set value 0.0f
playsound minecraft:entity.wither.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4.2 0.6
# DPB mod 1.0.6: kanji 死 dibujado con lineas del mod en el cielo (trazo a trazo) con anillos de runas, de cara al jugador; 80 ticks. Antes: particulas (ds/kanji, borrado). Forzar: /function dke:force/deathstrike
execute as @n[type=minecraft:marker,tag=dke.ds.kj] at @s positioned ~ ~9 ~ run dpbvfx dskanji ~ ~ ~ 22 80
execute as @n[type=minecraft:marker,tag=dke.ds.kj] at @s positioned ~ ~9 ~ run dpbvfx flash ~ ~ ~ ff1f5a 14 10
