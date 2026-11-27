# Contexto: en la torre (marcador de cristal). $i = numero de torre.
$summon minecraft:marker ~ $(y) ~ {Tags:["dke.ds","dke.ds.gp","dke.ds.new"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.cp","dke.ds.new"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.ds.new] dke.ds = $i dke.ds
tag @e[type=minecraft:marker,tag=dke.ds.new] remove dke.ds.new
