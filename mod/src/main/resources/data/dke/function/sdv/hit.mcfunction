# DPB mod 1.0.69: parte de SUPER DIVE (Prime)
# Llamado desde true_ending:boss/dive/hit (ejecutor: dragon, posicion del impacto). La onda vertical ya la lanza dive/hit en la fase 3; aqui los 3 beacons.
tag @s remove dke.sdv
# (la onda horizontal ahora la lanza dive/hit para todos los dives)
kill @e[type=minecraft:marker,tag=dke.sdv.o]
summon minecraft:marker ~ ~ ~ {Tags:["dke.sdv.o"]}
scoreboard players set $sd dke.sq 1
