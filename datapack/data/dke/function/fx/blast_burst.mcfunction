# Ultimate v100: particulas solo a <=96 bloques. Ejecutor: dragon (boca). Forzar: /function dke:force/blast
# destello al disparar el laser (mismo punto)
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.5 30 force @a[distance=..96]
particle minecraft:dust{color:[0.9,0.95,1.0],scale:4} ~ ~ ~ 0.5 0.5 0.5 0 12 force @a[distance=..96]
summon minecraft:marker ~ ~ ~ {Tags:["dke.fx.m"]}
execute as @e[type=minecraft:marker,tag=dke.fx.m,limit=1] at @s run function dke:fx/burst_beams
kill @e[type=minecraft:marker,tag=dke.fx.m]
