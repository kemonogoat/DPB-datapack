# Como el marcador dke.f1bpos (posicion del cristal). Anillo de obsidiana de radio 3 (7x7, 4 de alto) hasta a11_end (sin temporizador de 10 s)
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1tw","dke.f1twb","dke.f1new"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.f1new,distance=..0.5,limit=1] dke.f1b -100000
tag @e[type=minecraft:marker,tag=dke.f1new] remove dke.f1new
fill ~-3 ~ ~-3 ~3 ~3 ~-3 minecraft:obsidian replace minecraft:air
fill ~-3 ~ ~3 ~3 ~3 ~3 minecraft:obsidian replace minecraft:air
fill ~3 ~ ~-2 ~3 ~3 ~2 minecraft:obsidian replace minecraft:air
fill ~-3 ~ ~-2 ~-3 ~3 ~2 minecraft:obsidian replace minecraft:air
function dke:f1/walls_on_big_b
playsound minecraft:block.stone.place hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.6
