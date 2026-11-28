# ejecutor: cristal, en su posicion. Marcador dke.trc + caja de obsidiana (solo sobre aire: respeta jaulas de barras y bloques existentes)
execute if entity @e[type=minecraft:marker,tag=dke.trc,distance=..1.5,limit=1] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["dke.trc"]}
fill ~-2 ~ ~-2 ~2 ~3 ~-2 minecraft:obsidian replace minecraft:air
fill ~-2 ~ ~2 ~2 ~3 ~2 minecraft:obsidian replace minecraft:air
fill ~2 ~ ~-1 ~2 ~3 ~1 minecraft:obsidian replace minecraft:air
fill ~-2 ~ ~-1 ~-2 ~3 ~1 minecraft:obsidian replace minecraft:air
fill ~-2 ~4 ~-2 ~2 ~4 ~2 minecraft:obsidian replace minecraft:air
playsound minecraft:block.stone.place hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
