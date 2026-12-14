# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# Ejecutor: jugador objetivo, en su posicion. Como a10 de la fase 1: 5 puntos al azar a 3-9 bloques del jugador
summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.sg"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.sg"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.sg"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.sg"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.sg"]}
spreadplayers ~ ~ 3 9 false @e[type=minecraft:marker,tag=dke.ds.sg]
execute as @e[type=minecraft:marker,tag=dke.ds.sg,distance=..2.5] run spreadplayers ~ ~ 3 9 false @s
execute as @e[type=minecraft:marker,tag=dke.ds.sg,distance=..2.5] run spreadplayers ~ ~ 3 9 false @s
execute as @e[type=minecraft:marker,tag=dke.ds.sg,distance=..2.5] run spreadplayers ~ ~ 3 9 false @s
kill @e[type=minecraft:marker,tag=dke.ds.sg,distance=..1.5]
