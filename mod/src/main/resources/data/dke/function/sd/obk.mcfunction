# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v132: bloque de grieta (lanza fuego al aire): obsidiana o llorosa + marcador dke.sd.fb (vuelve a end stone al acabar). Ejecutor: centro del bloque. Forzar: /function dke:force/soul_drill
execute if predicate dke:chance40 run setblock ~ ~ ~ minecraft:crying_obsidian
execute unless block ~ ~ ~ minecraft:crying_obsidian run setblock ~ ~ ~ minecraft:obsidian
summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.fb","dke.sd.ck"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.sd.fb,distance=..0.1] dke.sd 0
scoreboard players set @e[type=minecraft:marker,tag=dke.sd.ck,distance=..0.1] dke.sdi 0
scoreboard players set $ok dke.sd 1
