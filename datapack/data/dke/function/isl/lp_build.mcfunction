# Ultimate v169: ISLA JARDIN: poste de luz de parque: base de muro de piedra negra, poste de valla de roble oscuro, brazos con 2 faroles colgando y farol arriba / ejecutor: en el suelo del poste / forzar: execute positioned X Y Z run function dke:isl/lp_build
setblock ~ ~ ~ minecraft:polished_blackstone_wall[up=true]
fill ~ ~1 ~ ~ ~3 ~ minecraft:dark_oak_fence
setblock ~ ~4 ~ minecraft:dark_oak_fence[east=true,west=true]
setblock ~1 ~4 ~ minecraft:dark_oak_fence[west=true]
setblock ~-1 ~4 ~ minecraft:dark_oak_fence[east=true]
setblock ~1 ~3 ~ minecraft:lantern[hanging=true]
setblock ~-1 ~3 ~ minecraft:lantern[hanging=true]
setblock ~ ~5 ~ minecraft:lantern
