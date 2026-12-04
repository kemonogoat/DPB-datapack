# Ultimate v166: ISLA JARDIN: construye un estanque (ejecutado en el aire sobre el suelo del centro del estanque); marcador dke.isl.pd + dke.isl.new / ejecutor: servidor / forzar: function dke:isl/pond
fill ~-5 ~ ~-4 ~5 ~4 ~4 minecraft:air
fill ~-5 ~-4 ~-4 ~5 ~-1 ~4 minecraft:dirt
fill ~-5 ~-1 ~-4 ~5 ~-1 ~4 minecraft:grass_block
fill ~-4 ~-2 ~-3 ~4 ~-1 ~3 minecraft:water
fill ~-4 ~-2 ~-3 ~-4 ~-1 ~-3 minecraft:dirt
fill ~4 ~-2 ~-3 ~4 ~-1 ~-3 minecraft:dirt
fill ~-4 ~-2 ~3 ~-4 ~-1 ~3 minecraft:dirt
fill ~4 ~-2 ~3 ~4 ~-1 ~3 minecraft:dirt
setblock ~-4 ~-1 ~-3 minecraft:grass_block
setblock ~4 ~-1 ~-3 minecraft:grass_block
setblock ~-4 ~-1 ~3 minecraft:grass_block
setblock ~4 ~-1 ~3 minecraft:grass_block
setblock ~1 ~ ~1 minecraft:lily_pad
setblock ~-2 ~ ~-1 minecraft:lily_pad
setblock ~3 ~ ~-2 minecraft:lily_pad
setblock ~-3 ~ ~2 minecraft:lily_pad
setblock ~-6 ~ ~ minecraft:short_grass
setblock ~6 ~ ~1 minecraft:short_grass
summon minecraft:marker ~ ~-1 ~ {Tags:["dke.isl.pd","dke.isl.new"]}
