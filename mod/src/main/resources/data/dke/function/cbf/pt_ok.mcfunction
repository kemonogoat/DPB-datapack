# Ultimate v220: borra el marcador dke.cbf.pt si no es suelo valido (bloque #dke:fdr_bad o y < 30) / ejecutor: global / forzar: /function dke:force/chimera_fire
execute as @e[type=minecraft:marker,tag=dke.cbf.pt] at @s if block ~ ~-1 ~ #dke:fdr_bad run kill @s
execute as @e[type=minecraft:marker,tag=dke.cbf.pt] at @s if entity @s[y=-200,dy=230] run kill @s
