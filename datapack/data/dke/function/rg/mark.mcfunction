# Ultimate v210: REGENERACION DEL TERRENO: crea una zona a regenerar (marcador dke.rgr, radio $r, 400 ticks = 20 s) en la posicion actual / ejecutor: cualquiera (con posicion) / forzar: scoreboard players set $r dke.rg 6 y luego /function dke:rg/mark
summon minecraft:marker ~ ~ ~ {Tags:["dke.rgr","dke.rgn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.rgn] dke.rg 400
scoreboard players operation @e[type=minecraft:marker,tag=dke.rgn] dke.rgid = $r dke.rg
tag @e[type=minecraft:marker,tag=dke.rgn] remove dke.rgn
