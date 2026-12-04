# Ultimate v200: el volcan se desmorona: quita sus bloques (fdr/vb_rv) y su marcador / ejecutor: marcador dke.fdr.v / forzar: /function dke:force/furious_drill
execute as @e[type=minecraft:marker,tag=dke.fdr.vb,distance=..5] at @s run function dke:fdr/vb_rv
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~2 ~ 1.5 1.5 1.5 0.3 120 force @a[distance=..128]
particle minecraft:large_smoke ~ ~2 ~ 1.5 1.5 1.5 0.05 40 force @a[distance=..128]
playsound minecraft:block.basalt.break hostile @a[distance=..64] ~ ~ ~ 3 0.5
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 1 0.8
kill @s
