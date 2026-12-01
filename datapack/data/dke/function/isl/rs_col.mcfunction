# Ultimate v169: ISLA JARDIN: reinicio: en una columna quita troncos y hojas, plantas, y vuelve el suelo a end stone (antes del pasto nuevo) / ejecutor: servidor, en la columna (y 0) / forzar: function dke:isl/reset (v169: tambien raices colgantes, postes y bancos)
# Ultimate v172: tambien quita el agua del rio y de los estanques (fuente -> end stone, agua que corre -> aire) / ejecutor: servidor, en la columna (y 0) / forzar: function dke:isl/reset
fill ~ 0 ~ ~ 120 ~ minecraft:air replace #minecraft:logs
fill ~ 0 ~ ~ 120 ~ minecraft:air replace minecraft:hanging_roots
fill ~ 45 ~ ~ 120 ~ minecraft:air replace #dke:isl_deco
fill ~ 45 ~ ~ 120 ~ minecraft:air replace #minecraft:leaves
fill ~ 45 ~ ~ 120 ~ minecraft:end_stone replace minecraft:water[level=0]
fill ~ -64 ~ ~ 120 ~ minecraft:air replace minecraft:water
execute positioned over motion_blocking_no_leaves run function dke:isl/b_top
