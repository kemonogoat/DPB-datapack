# Ultimate v132: el bloque lanzado se rompe. Ejecutor: block_display dke.sd.p. Forzar: /function dke:force/soul_drill
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~0.2 ~ 0.2 0.2 0.2 0 12 force @a[distance=..64]
playsound minecraft:block.stone.break hostile @a[distance=..32] ~ ~ ~ 1 0.7
kill @s
