# Ultimate v95: onda expansiva (radio $(o)) a la altura del dragon y en el suelo, y helice de 2 brazos (altura $(h), angulo $(a)). Ejecutor: dragon. Forzar: liberar al dragon (Chaos Prison a 512 HP)
scoreboard players set $fri dke.p1s 90
$execute rotated 0 0 run function dke:p1s/free_fx_arc {r:$(o),s:4,y:0}
scoreboard players set $fri dke.p1s 90
$execute rotated 2 0 run function dke:p1s/free_fx_arc {r:$(o),s:4,y:-11.5}
$execute rotated $(a) 0 positioned ^ ^$(h) ^6 run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 3 force @a[distance=..110]
$execute rotated $(a) 0 rotated ~180 0 positioned ^ ^$(h) ^6 run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 3 force @a[distance=..110]
$execute rotated $(a) 0 positioned ^ ^$(h) ^6 run particle minecraft:dust{color:[0.9,0.4,1.0],scale:2.5} ~ ~ ~ 0.2 0.2 0.2 0 4 force @a[distance=..110]
$execute rotated $(a) 0 rotated ~180 0 positioned ^ ^$(h) ^6 run particle minecraft:dust{color:[0.9,0.4,1.0],scale:2.5} ~ ~ ~ 0.2 0.2 0.2 0 4 force @a[distance=..110]
