# Ultimate v173: RIO: un corte del rio pasa de agua a lana azul claro (Set of Fools, como los estanques) / ejecutor: cursor, en el aire sobre el agua / forzar: function dke:isl/rv_start {m:3}
execute positioned ^-1 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:light_blue_wool
execute positioned ^-0.5 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:light_blue_wool
execute if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:light_blue_wool
execute positioned ^0.5 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:light_blue_wool
execute positioned ^1 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:light_blue_wool
execute if predicate dke:chance40 run particle minecraft:block{block_state:"minecraft:light_blue_wool"} ~ ~0.2 ~ 1 0.2 1 0 6 force
