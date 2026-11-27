# Ultimate v90: ahora son item_display (magical fire charge de Illager Invasion). Ejecutor: igual que abajo. Forzar: /function dke:force/meteor_burst
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): el bloque gira alrededor del dragon (radio 10); su Rotation[0] es su angulo. Ejecutor: bloque dke.mbfrag sin lanzar. Forzar: /function dke:force/meteor_burst
execute at @e[type=minecraft:ender_dragon,tag=dke.mb.mark,limit=1] rotated as @s rotated ~6 0 positioned ^ ^ ^10 run tp @s ~ ~ ~ ~ ~
particle minecraft:reverse_portal ~ ~ ~ 0.5 0.5 0.5 0 3 force @a[distance=..160]
# Ultimate v120: estela de la orbita. Forzar: /function dke:force/meteor_burst
particle minecraft:dust{color:[0.6,0.1,0.9],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 2 force @a[distance=..160]
particle minecraft:soul_fire_flame ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..160]
