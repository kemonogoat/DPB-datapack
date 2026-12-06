# Ultimate v220: saliendo a medio cuerpo (llega o 2 s) / ejecutor: global / forzar: /function dke:force/chimera_fire
execute if score $t dke.cbf matches 40.. run return run function dke:cbf/to_shoot
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s if entity @e[type=minecraft:marker,tag=dke.cbf.pt,distance=..1.5] run function dke:cbf/to_shoot
