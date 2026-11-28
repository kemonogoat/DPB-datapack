# Ultimate v90: ahora son item_display (magical fire charge de Illager Invasion). Ejecutor: igual que abajo. Forzar: /function dke:force/meteor_burst
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): vuela en linea recta segun su rotacion (1,4 b/tick) y explota al tocar un jugador, un bloque o a los 70 ticks. Ejecutor: bloque lanzado. Forzar: /function dke:force/meteor_burst
scoreboard players add @s dke.mb 1
particle minecraft:soul_fire_flame ~ ~ ~ 0.3 0.3 0.3 0.02 4 force @a[distance=..160]
particle minecraft:reverse_portal ~ ~ ~ 0.3 0.3 0.3 0.02 4 force @a[distance=..160]
# Ultimate v120: cola del meteorito. Forzar: /function dke:force/meteor_burst
particle minecraft:dust{color:[0.6,0.1,0.9],scale:2.2} ^ ^ ^-0.7 0.2 0.2 0.2 0 3 force @a[distance=..160]
particle minecraft:flame ^ ^ ^-1.2 0.15 0.15 0.15 0.01 2 force @a[distance=..160]
particle minecraft:large_smoke ^ ^ ^-1.8 0.2 0.2 0.2 0.01 1 force @a[distance=..160]
execute if entity @a[gamemode=!spectator,distance=..2.2,limit=1] run return run function dke:mb/boom
execute unless block ^ ^ ^1.4 #minecraft:air run return run function dke:mb/boom
execute if score @s dke.mb matches 70.. run return run function dke:mb/boom
tp @s ^ ^ ^1.4
