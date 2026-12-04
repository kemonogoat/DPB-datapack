# Ultimate v174: el agua pasa a cristal tintado azul (antes lana azul claro) / ejecutor: servidor o cursor / forzar: function dke:isl/sof
# Ultimate v173: RIO: un corte del rio pasa de agua a cristal azul (v174; antes lana azul claro) (Set of Fools, como los estanques) / ejecutor: cursor, en el aire sobre el agua / forzar: function dke:isl/rv_start {m:3}
execute positioned ^-1 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:blue_stained_glass
execute positioned ^-0.5 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:blue_stained_glass
execute if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:blue_stained_glass
execute positioned ^0.5 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:blue_stained_glass
execute positioned ^1 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:blue_stained_glass
execute if predicate dke:chance40 run particle minecraft:block{block_state:"minecraft:blue_stained_glass"} ~ ~0.2 ~ 1 0.2 1 0 6 force
