# Ultimate v139: clic derecho sobre la espada clavada: si el jugador no esta en QTE ni en espera, empieza el QTE. Ejecutor: interaccion dke.qs.i. Forzar: /function dke:qte/test_sword
execute if entity @e[type=minecraft:item_display,tag=dke.qs.l,limit=1] on target unless entity @s[tag=dke.qs.p] unless score @s dke.qscd matches 1.. at @s run function dke:qte/sword_start
data remove entity @s interaction
