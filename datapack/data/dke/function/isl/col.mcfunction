# Ultimate v163: ISLA JARDIN: una columna de la isla ($md 1 pasto, 2 end stone) / ejecutor: servidor o marcador, en la columna / forzar: execute positioned X 0 Z run function dke:isl/col
execute unless loaded ~ ~ ~ run return 0
execute if score $md dke.isl matches 1 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:end_stone run return run function dke:isl/g_top
execute if score $md dke.isl matches 2 positioned over motion_blocking_no_leaves run function dke:isl/b_top
