# Ultimate v167: ISLA JARDIN: una columna de la isla ($md 1 pasto, 2 end stone; con pasto quita las plantas de 2 bloques; v167: en el reinicio $rs 1 antes la limpia con rs_col) / ejecutor: servidor, en la columna / forzar: execute positioned X 0 Z run function dke:isl/col
execute unless loaded ~ ~ ~ run return 0
execute if score $rs dke.isl matches 1 run function dke:isl/rs_col
execute if score $md dke.isl matches 1 positioned over motion_blocking_no_leaves if block ~ ~ ~ #dke:isl_tall run fill ~ ~ ~ ~ ~1 ~ minecraft:air replace #dke:isl_tall
execute if score $md dke.isl matches 1 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:end_stone run return run function dke:isl/g_top
execute if score $md dke.isl matches 2 positioned over motion_blocking_no_leaves run function dke:isl/b_top
