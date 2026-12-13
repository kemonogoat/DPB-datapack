# Ultimate v220: baja hasta medio cuerpo bajo el suelo (llega o 5 s) / ejecutor: global / forzar: /function dke:force/chimera_fire
execute if score $t dke.cbf matches 100.. run return run function dke:cbf/to_bury
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s if entity @e[type=minecraft:marker,tag=dke.cbf.pt,distance=..1.5] run function dke:cbf/to_bury
