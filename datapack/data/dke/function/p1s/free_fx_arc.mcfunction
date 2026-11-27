# Ultimate v95: un punto del anillo (radio $(r), altura $(y)) y gira $(s) grados; recursivo ($fri). Ejecutor: dragon. Forzar: liberar al dragon (Chaos Prison a 512 HP)
$particle minecraft:dust{color:[0.8,0.35,1.0],scale:2.0} ^ ^$(y) ^$(r) 0 0 0 0 1 force @a[distance=..110]
$execute if score $fri dke.p1s matches 1 run particle minecraft:end_rod ^ ^$(y) ^$(r) 0 0 0 0 1 force @a[distance=..110]
scoreboard players remove $fri dke.p1s 1
$execute if score $fri dke.p1s matches 1.. rotated ~$(s) 0 run function dke:p1s/free_fx_arc {r:$(r),s:$(s),y:$(y)}
