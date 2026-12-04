# Ultimate v129: devuelve el bloque a end stone y borra su marcador. Ejecutor: marcador dke.fbl.b. Forzar: /function dke:force/furious_blast
execute if block ~ ~ ~ minecraft:obsidian run setblock ~ ~ ~ minecraft:end_stone
execute if block ~ ~ ~ minecraft:crying_obsidian run setblock ~ ~ ~ minecraft:end_stone
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~0.6 ~ 0.3 0.05 0.3 0 4 force @a[distance=..96]
particle minecraft:reverse_portal ~ ~0.6 ~ 0.2 0.1 0.2 0.02 3 force @a[distance=..96]
# Ultimate v131: apaga el magic fire de la grieta. Forzar: /function dke:force/furious_blast
execute if entity @s[tag=dke.fbl.f] if block ~ ~1 ~ illagerinvasion:magic_fire run setblock ~ ~1 ~ minecraft:air
kill @s
