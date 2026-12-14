# DPB mod 1.0.69: parte de FURIOUS BLAST (Prime)
# Ultimate v129: un bloque del suelo (anillo 1): obsidiana o llorosa y su marcador dke.fbl.b (se encoge de fuera adentro). Ejecutor: centro del bloque (fbl/impact). Forzar: /function dke:force/furious_blast
execute if predicate dke:chance40 run setblock ~ ~ ~ minecraft:crying_obsidian
execute unless block ~ ~ ~ minecraft:crying_obsidian run setblock ~ ~ ~ minecraft:obsidian
summon minecraft:marker ~ ~ ~ {Tags:["dke.fbl.b","dke.fbl.r1","dke.fbl.bn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.fbl.bn] dke.fbl 0
tag @e[type=minecraft:marker,tag=dke.fbl.bn] remove dke.fbl.bn
