# Ultimate v210: REGENERACION DEL TERRENO: enlaza un cristal del End nuevo con un marcador dke.rgc que lo sigue (para saber donde exploto) / ejecutor: cristal / forzar: automatico con copia hecha
tag @s add dke.rgk
scoreboard players add $id dke.rg 1
scoreboard players operation @s dke.rgid = $id dke.rg
summon minecraft:marker ~ ~ ~ {Tags:["dke.rgc","dke.rgn"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.rgn,limit=1] dke.rgid = $id dke.rg
tag @e[type=minecraft:marker,tag=dke.rgn] remove dke.rgn
