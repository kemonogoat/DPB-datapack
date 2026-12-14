# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# v112: ejecutor = un jugador (en su posicion). Crea su marcador C y los enlaza con el mismo id.
scoreboard players add $n dke.ebl 1
scoreboard players operation @s dke.ebl = $n dke.ebl
tag @s add dke.ebl.t
# Ultimate v143: bloqueos de espada a 0 y sin tags de bloqueo. Ejecutor: jugador. Forzar: /function dke:force/ender_blade
scoreboard players set @s dke.eblq 0
tag @s remove dke.ebl.b1
tag @s remove dke.ebl.b2
tag @s remove dke.ebl.b3
summon minecraft:marker ~ ~ ~ {Tags:["dke.ebl.c","dke.ebl.new"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.ebl.new] dke.ebl = $n dke.ebl
tag @e[type=minecraft:marker,tag=dke.ebl.new] remove dke.ebl.new
