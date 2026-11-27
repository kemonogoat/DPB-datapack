# v112: ejecutor = un jugador (en su posicion). Crea su marcador C y los enlaza con el mismo id.
scoreboard players add $n dke.ebl 1
scoreboard players operation @s dke.ebl = $n dke.ebl
tag @s add dke.ebl.t
summon minecraft:marker ~ ~ ~ {Tags:["dke.ebl.c","dke.ebl.new"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.ebl.new] dke.ebl = $n dke.ebl
tag @e[type=minecraft:marker,tag=dke.ebl.new] remove dke.ebl.new
