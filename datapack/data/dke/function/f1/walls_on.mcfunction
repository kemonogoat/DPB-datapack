# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/obsid
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1tw"]}
fill ~-2 ~ ~-2 ~2 ~3 ~-2 minecraft:obsidian replace minecraft:air
fill ~-2 ~ ~2 ~2 ~3 ~2 minecraft:obsidian replace minecraft:air
fill ~2 ~ ~-1 ~2 ~3 ~1 minecraft:obsidian replace minecraft:air
fill ~-2 ~ ~-1 ~-2 ~3 ~1 minecraft:obsidian replace minecraft:air
function dke:f1/walls_on_b
playsound minecraft:block.stone.place hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.6
