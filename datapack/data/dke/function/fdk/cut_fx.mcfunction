# Ultimate v207: chispas, lava y sonido de sierra donde el disco corta la torre / ejecutor: global (posicion del corte) / forzar: /function dke:force/furious_disk
particle minecraft:electric_spark ~ ~ ~ 0.2 0.3 0.2 0.5 4 force @a[distance=..96]
particle minecraft:flame ~ ~ ~ 0.2 0.2 0.2 0.1 3 force @a[distance=..96]
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~ ~ 0.3 0.3 0.3 0.3 3 force @a[distance=..96]
execute if predicate dke:chance40 run particle minecraft:lava ~ ~ ~ 0.2 0.2 0.2 0 1 force @a[distance=..96]
execute if score $m4 dke.fdk matches 0 if predicate dke:chance40 run playsound minecraft:item.trident.riptide_1 hostile @a[distance=..48] ~ ~ ~ 1.5 0.7
execute if score $m4 dke.fdk matches 2 if predicate dke:chance40 run playsound minecraft:block.amethyst_block.resonate hostile @a[distance=..48] ~ ~ ~ 0.6 1.6
