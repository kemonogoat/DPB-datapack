# Ultimate v132: la grieta vuelve a salir del taladro (se ajusta al jugador mas cercano). Ejecutor: global. Forzar: /function dke:force/soul_drill
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run tp @e[type=minecraft:marker,tag=dke.sd.k,limit=1] ~ ~ ~
scoreboard players set $kl dke.sd 0
