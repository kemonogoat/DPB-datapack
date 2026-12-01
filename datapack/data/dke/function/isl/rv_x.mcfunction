# Ultimate v172: RIO: quita el agua del rio en un corte (vuelve a end stone; Chaos Prison) / ejecutor: cursor, en el aire sobre el agua / forzar: function dke:isl/rv_start {m:2}
execute positioned ^-1 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:end_stone
execute positioned ^-0.5 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:end_stone
execute if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:end_stone
execute positioned ^0.5 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:end_stone
execute positioned ^1 ^ ^ if block ~ ~-1 ~ minecraft:water run setblock ~ ~-1 ~ minecraft:end_stone
