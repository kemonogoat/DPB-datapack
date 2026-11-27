# Ultimate v100: particulas solo a <=96 bloques. Ejecutor: dragon (boca). Forzar: /function dke:force/blast
# BLAST: version corta y rapida de la esfera de energia en la boca del dragon durante las figuras
particle minecraft:end_rod ~ ~ ~ 0.15 0.15 0.15 0.02 3 force @a[distance=..96]
execute if score $bp dke.lzr matches 1..5 run particle minecraft:dust{color:[0.25,0.5,1.0],scale:2.5} ~ ~ ~ 0.25 0.25 0.25 0 5 force @a[distance=..96]
execute if score $bp dke.lzr matches 6..10 run particle minecraft:dust{color:[0.25,0.5,1.0],scale:2.5} ~ ~ ~ 0.45 0.45 0.45 0 5 force @a[distance=..96]
execute if score $bp dke.lzr matches 11..15 run particle minecraft:dust{color:[0.25,0.5,1.0],scale:2.5} ~ ~ ~ 0.65 0.65 0.65 0 5 force @a[distance=..96]
execute if score $bp dke.lzr matches 16..20 run particle minecraft:dust{color:[0.25,0.5,1.0],scale:2.5} ~ ~ ~ 0.85 0.85 0.85 0 5 force @a[distance=..96]
summon minecraft:marker ~ ~ ~ {Tags:["dke.fx.m"]}
execute as @e[type=minecraft:marker,tag=dke.fx.m,limit=1] at @s run function dke:fx/blast_beams
kill @e[type=minecraft:marker,tag=dke.fx.m]
