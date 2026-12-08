# Ultimate v202: chispas, trozos de obsidiana y sonido de sierra donde el disco corta la torre / ejecutor: punto de contacto / forzar: /function dke:force/obsidian_disk
particle minecraft:electric_spark ~ ~ ~ 0.2 0.3 0.2 0.5 6 force @a[distance=..96]
particle minecraft:crit ~ ~ ~ 0.2 0.2 0.2 0.6 4 force @a[distance=..96]
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~ ~ 0.3 0.3 0.3 0.3 4 force @a[distance=..96]
execute if predicate dke:chance40 run particle minecraft:lava ~ ~ ~ 0.2 0.2 0.2 0 1 force @a[distance=..96]
execute if predicate dke:chance40 run particle minecraft:small_flame ~ ~ ~ 0.2 0.2 0.2 0.05 3 force @a[distance=..96]
scoreboard players operation $m dke.osl = $t dke.osl
scoreboard players operation $m dke.osl %= $5 dke.osl
execute if score $m dke.osl matches 0 run playsound minecraft:item.trident.riptide_1 hostile @a[distance=..48] ~ ~ ~ 1.5 0.7
execute if score $m dke.osl matches 2 run playsound minecraft:block.amethyst_block.resonate hostile @a[distance=..48] ~ ~ ~ 0.6 1.6
