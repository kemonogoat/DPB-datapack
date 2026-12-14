# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v132: bloque del suelo: obsidiana o llorosa + marcador dke.sd.fb (vuelve a end stone al acabar). Ejecutor: centro del bloque. Forzar: /function dke:force/soul_drill
execute if predicate dke:chance40 run setblock ~ ~ ~ minecraft:crying_obsidian
execute unless block ~ ~ ~ minecraft:crying_obsidian run setblock ~ ~ ~ minecraft:obsidian
summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.fb"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.sd.fb,distance=..0.1] dke.sd 0
