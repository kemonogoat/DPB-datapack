# v332: ghasts y blazes de la raid: 30 bloques por encima del suelo (una sola vez). Ejecutor: el mob
tag @s add dke.highd
# Ultimate v175: ghasts y blazes de la raid con 200 de vida / ejecutor: el mob / forzar: automatico
attribute @s minecraft:generic.max_health base set 200
data modify entity @s Health set value 200.0f
scoreboard players set @s dke.rfs 0
tp @s ~ ~30 ~
