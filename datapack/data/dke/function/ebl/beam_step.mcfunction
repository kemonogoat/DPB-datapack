# ejecutor/posicion: punto del rayo, orientado hacia la espada. Avanza 1 bloque hasta llegar a ~1 de ella (maximo 100 pasos).
particle minecraft:dust{color:[1.000,1.000,1.000],scale:2.5} ~ ~ ~ 0.15 0.15 0.15 0 2 force @a[distance=..128]
particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
scoreboard players remove $bl dke.ebl 1
execute if score $bl dke.ebl matches 1.. unless entity @e[type=minecraft:marker,tag=dke.ebl.c,distance=..1.2,limit=1] positioned ^ ^ ^1 run function dke:ebl/beam_step
