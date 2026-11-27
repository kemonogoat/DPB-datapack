# Ultimate v132: devuelve el bloque a end stone y borra su marcador. Ejecutor: marcador dke.sd.fb. Forzar: /function dke:force/soul_drill
execute if block ~ ~ ~ minecraft:obsidian run setblock ~ ~ ~ minecraft:end_stone
execute if block ~ ~ ~ minecraft:crying_obsidian run setblock ~ ~ ~ minecraft:end_stone
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~0.6 ~ 0.3 0.05 0.3 0 4 force @a[distance=..96]
kill @s
