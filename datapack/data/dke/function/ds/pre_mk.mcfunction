# Ejecutor: dragon. El marcador del kanji queda 7 bloques sobre el dragon (el glifo ocupa 14 de alto) y mirando al jugador mas cercano.
tag @s add trueEnding_inattack
summon minecraft:marker ~ ~7 ~ {Tags:["dke.ds.kj"]}
execute as @n[type=minecraft:marker,tag=dke.ds.kj] at @s if entity @p[predicate=dke:dragon_lair,gamemode=!spectator] run tp @s ~ ~ ~ facing entity @p[predicate=dke:dragon_lair,gamemode=!spectator] feet
execute as @n[type=minecraft:marker,tag=dke.ds.kj] run data modify entity @s Rotation[1] set value 0.0f
playsound minecraft:entity.wither.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4.2 0.6
