# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# Ultimate v200: quita un bloque del volcan (obsidiana, llorosa o magma) y su marcador / ejecutor: marcador dke.fdr.vb / forzar: /function dke:force/furious_drill
execute if block ~ ~ ~ minecraft:obsidian run setblock ~ ~ ~ minecraft:air
execute if block ~ ~ ~ minecraft:crying_obsidian run setblock ~ ~ ~ minecraft:air
execute if block ~ ~ ~ minecraft:magma_block run setblock ~ ~ ~ minecraft:air
kill @s
