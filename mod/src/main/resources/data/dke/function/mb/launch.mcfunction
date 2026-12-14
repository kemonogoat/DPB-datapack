# DPB mod 1.0.69: parte de METEOR BURST (Prime)
# Ultimate v90: ahora son item_display (magical fire charge de Illager Invasion). Ejecutor: igual que abajo. Forzar: /function dke:force/meteor_burst
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): lanza un bloque al azar de los que aun orbitan. Ejecutor: global. Forzar: /function dke:force/meteor_burst
execute as @e[type=minecraft:item_display,tag=dke.mbfrag,tag=!dke.mbfl,sort=random,limit=1] at @s run function dke:mb/aim
